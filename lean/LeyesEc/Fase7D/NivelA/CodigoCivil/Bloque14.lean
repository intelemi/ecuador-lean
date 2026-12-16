import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque14

Formalización granular integral de las 110 unidades del Bloque14 del
**Código Civil** (`codigo-civil`, `art-1434` a `art-1544`, excluyendo `art-1461`):
- Donaciones entre vivos (continuación): deudas, saneamiento, resolución, rescisión (4 años),
  revocación por ingratitud (4 años), efectos contra terceros y donaciones remuneratorias (Arts. 1434–1452)
- Definiciones de obligaciones y contratos: fuentes, clasificación contractual y elementos esenciales,
  naturales y accidentales (Arts. 1453–1460)
- Actos y declaraciones de voluntad: inconstitucionalidad del Art. 1463 (CC 10-24-IN/25),
  representación, estipulación por tercero, vicios del consentimiento (error, fuerza, dolo),
  objeto lícito e ilícito, causa real y lícita (Arts. 1462–1485)
- Obligaciones civiles y meramente naturales (Arts. 1486–1488)
- Obligaciones condicionales y modales, caducidad de 15 años y condición resolutoria tácita (Arts. 1489–1509)
- Obligaciones a plazo, alternativas, facultativas, de género, solidarias, divisibles e indivisibles (Arts. 1510–1544).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque14

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque14"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1434", "art-1435", "art-1436", "art-1437", "art-1438", "art-1439", "art-1440", "art-1441", "art-1442", "art-1443"
  , "art-1444", "art-1445", "art-1446", "art-1447", "art-1448", "art-1449", "art-1450", "art-1451", "art-1452", "art-1453"
  , "art-1454", "art-1455", "art-1456", "art-1457", "art-1458", "art-1459", "art-1460", "art-1462", "art-1463", "art-1464"
  , "art-1465", "art-1466", "art-1467", "art-1468", "art-1469", "art-1470", "art-1471", "art-1472", "art-1473", "art-1474"
  , "art-1475", "art-1476", "art-1477", "art-1478", "art-1479", "art-1480", "art-1481", "art-1482", "art-1483", "art-1484"
  , "art-1485", "art-1486", "art-1487", "art-1488", "art-1489", "art-1490", "art-1491", "art-1492", "art-1493", "art-1494"
  , "art-1495", "art-1496", "art-1497", "art-1498", "art-1499", "art-1500", "art-1501", "art-1502", "art-1503", "art-1504"
  , "art-1505", "art-1506", "art-1507", "art-1508", "art-1509", "art-1510", "art-1511", "art-1512", "art-1513", "art-1514"
  , "art-1515", "art-1516", "art-1517", "art-1518", "art-1519", "art-1520", "art-1521", "art-1522", "art-1523", "art-1524"
  , "art-1525", "art-1526", "art-1527", "art-1528", "art-1529", "art-1530", "art-1531", "art-1532", "art-1533", "art-1534"
  , "art-1535", "art-1536", "art-1537", "art-1538", "art-1539", "art-1540", "art-1541", "art-1542", "art-1543", "art-1544"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive FuenteObligacionArt1453 where
  | contratoOConvencion
  | hechoVoluntarioOCuasicontrato
  | delitoOCuasidelito
  | disposicionDeLaLey
  deriving DecidableEq, Repr, BEq

inductive PrestacionContratoArt1454 where
  | dar
  | hacer
  | noHacer
  deriving DecidableEq, Repr, BEq

inductive BilateralidadContratoArt1455 where
  | unilateral
  | bilateral
  deriving DecidableEq, Repr, BEq

inductive UtilidadContratoArt1456 where
  | gratuitoOBeneficencia
  | oneroso
  deriving DecidableEq, Repr, BEq

inductive EquivalenciaContratoOnerosoArt1457 where
  | conmutativo
  | aleatorio
  deriving DecidableEq, Repr, BEq

inductive DependenciaContratoArt1458 where
  | principal
  | accesorio
  deriving DecidableEq, Repr, BEq

inductive PerfeccionamientoContratoArt1459 where
  | real
  | solemne
  | consensual
  deriving DecidableEq, Repr, BEq

inductive ElementoContratoArt1460 where
  | esencia
  | naturaleza
  | accidental
  deriving DecidableEq, Repr, BEq

inductive VicioConsentimientoArt1467 where
  | error
  | fuerza
  | dolo
  deriving DecidableEq, Repr, BEq

inductive NaturalezaObligacionArt1486 where
  | civil
  | naturalIncapazConDiscernimiento
  | naturalPrescrita
  | naturalSinSolemnidad
  | naturalSinPruebaEnJuicio
  deriving DecidableEq, Repr, BEq

inductive TipoCondicionArt1489 where
  | acontecimientoFuturoIncierto
  | hechoPasadoOPresente
  deriving DecidableEq, Repr, BEq

inductive PolaridadCondicionArt1490 where
  | positiva
  | negativa
  deriving DecidableEq, Repr, BEq

inductive OrigenCondicionArt1493 where
  | potestativa
  | casual
  | mixta
  deriving DecidableEq, Repr, BEq

inductive EfectoCondicionArt1495 where
  | suspensiva
  | resolutoria
  deriving DecidableEq, Repr, BEq

inductive EstadoCondicionImposibleArt1496 where
  | fallida
  | porNoEscrita
  deriving DecidableEq, Repr, BEq

inductive TipoPlazoArt1510 where
  | expreso
  | tacito
  deriving DecidableEq, Repr, BEq

inductive NaturalezaObligacionMultipleArt1515 where
  | alternativa (cantidadCosas : Nat)
  deriving DecidableEq, Repr, BEq

inductive EstructuraFacultativaArt1521 where
  | cosaDirectamenteDebida
  | cosaFacultativaDePago
  deriving DecidableEq, Repr, BEq

inductive CalidadGeneroArt1525 where
  | inferior
  | mediana
  | superior
  deriving DecidableEq, Repr, BEq

inductive DivisibilidadObligacionArt1540 where
  | divisible
  | indivisible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1434 a 1544, sin Art. 1461)
-- ============================================================================

/-- Art. 1434 CC: responsabilidad del donatario a título universal por deudas anteriores o futuras
    hasta cantidad específica determinada en la escritura de donación. -/
def donatarioUniversalRespondeDeudaArt1434
    (esDeudaAnterior montoDentroDeCantidadEspecificadaEnEscritura : Bool) : Bool :=
  esDeudaAnterior || montoDentroDeCantidadEspecificadaEnEscritura

/-- Art. 1435 CC: la donación universal o de cuota no priva a acreedores del donante de sus acciones
    contra él, salvo aceptación del donatario como deudor. -/
def acreedorConservaAccionContraDonanteArt1435 (aceptoDonatarioComoDeudor : Bool) : Bool :=
  !aceptoDonatarioComoDeudor

/-- Art. 1436 CC: gravamen de deudas en donación singular exige cantidad determinada; conserva acción contra donante. -/
def gravamenDeudasSingularValidoArt1436 (expresaCantidadDeterminada : Bool) : Bool :=
  expresaCantidadDeterminada

/-- Art. 1437 CC: tope de responsabilidad del donatario hasta el valor de las cosas donadas al donar. -/
def topeResponsabilidadDonatarioArt1437
    (valorCosasDonadasInstrumentoAutentico deudaOGravamen : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min valorCosasDonadasInstrumentoAutentico.valor deudaOGravamen.valor⟩

/-- Art. 1438 CC: el donatario de donación gratuita carece de acción de saneamiento. -/
def donatarioGratuitoTieneSaneamientoArt1438 (_precedidaDePromesa : Bool) : Bool :=
  false

/-- Art. 1439 CC: donación onerosa da saneamiento por evicción solo si dio cosa ajena a sabiendas;
    reintegro de gravámenes pagados sin beneficio de competencia. -/
def donacionOnerosaDaSaneamientoArt1439 (dioCosaAjenaASabiendas : Bool) : Bool :=
  dioCosaAjenaASabiendas

def reintegroGravamenesTieneBeneficioCompetenciaArt1439 (_esDonacionOnerosa : Bool) : Bool :=
  false

/-- Art. 1440 CC: el nacimiento posterior de hijos no resuelve la donación salvo pacto expreso en escritura pública. -/
def donacionResolublePorNacimientoHijosArt1440 (condicionExpresaEnEscrituraPublica : Bool) : Bool :=
  condicionExpresaEnEscrituraPublica

/-- Art. 1442 CC: mora del donatario en cargo impuesto habilita cumplimiento o rescisión (mala fe salvo causa grave). -/
def donatarioMoraConsideradoMalaFeArt1442 (enMoraDeCargo tieneCausaGrave : Bool) : Bool :=
  enMoraDeCargo && !tieneCausaGrave

/-- Art. 1443 CC: la acción rescisoria por incumplimiento del modo prescribe en `4` años desde la mora. -/
def prescripcionRescisionDonacionMoraAniosArt1443 : Anios := ⟨4⟩

def accionRescisoriaModoEnPlazoArt1443 (aniosDesdeMora : Anios) : Bool :=
  decide (aniosDesdeMora.valor ≤ prescripcionRescisionDonacionMoraAniosArt1443.valor)

/-- Art. 1444 CC: revocación por ingratitud ante hecho ofensivo que haría indigno de heredar al donante. -/
def donacionRevocablePorIngratitudArt1444 (hechoOfensivoIndignoDeHeredar : Bool) : Bool :=
  hechoOfensivoIndignoDeHeredar

/-- Art. 1445 CC: en restitución por ingratitud el donatario es poseedor de mala fe desde el hecho ofensivo. -/
def restitucionIngratitudMalaFeDesdeHechoArt1445 (revocadaPorIngratitud : Bool) : Bool :=
  revocadaPorIngratitud

/-- Art. 1446 CC: acción revocatoria dura `4` años desde conocimiento; se extingue por muerte del donante
    salvo intentada en vida, causal de muerte o posterior a muerte. -/
def prescripcionRevocacionIngratitudAniosArt1446 : Anios := ⟨4⟩

def accionRevocatoriaIngratitudVigenteArt1446
    (aniosDesdeConocimiento : Anios)
    (donanteFallecio intentadaEnVida hechoCausoOPosteriorAMuerte : Bool) : Bool :=
  decide (aniosDesdeConocimiento.valor ≤ prescripcionRevocacionIngratitudAniosArt1446.valor) &&
  (!donanteFallecio || intentadaEnVida || hechoCausoOPosteriorAMuerte)

/-- Art. 1447 CC: ejercicio de acción revocatoria por guardador, ascendientes, descendientes o cónyuge
    cuando el donante está impedido en vida y dentro de `4` años. -/
def plazoAccionImpedidoAniosArt1447 : Anios := ⟨4⟩

def familiarPuedeEjercerRevocatoriaPorImpedidoArt1447
    (donanteImpedido donanteVivo esGuardadorOParienteOConyuge : Bool)
    (aniosDesdeConocimiento : Anios) : Bool :=
  donanteImpedido && donanteVivo && esGuardadorOParienteOConyuge &&
  decide (aniosDesdeConocimiento.valor ≤ plazoAccionImpedidoAniosArt1447.valor)

/-- Art. 1448 CC: efectos de resolución/rescisión/revocación frente a terceros solo en los tres supuestos taxativos. -/
def daAccionContraTerceroPoseedorArt1448
    (prohibicionOCondicionInscrita notificacionPreviaATerceros enajenadoDespuesDeDemanda : Bool) : Bool :=
  prohibicionOCondicionInscrita || notificacionPreviaATerceros || enajenadoDespuesDeDemanda

/-- Art. 1449 CC: calificación de donación remuneratoria por escritura que especifique servicios pagables. -/
def esDonacionRemuneratoriaArt1449
    (serviciosEspecificosPagables constaPorEscritura especificoServicios : Bool) : Bool :=
  serviciosEspecificosPagables && constaPorEscritura && especificoServicios

/-- Art. 1450 CC: inmunidad de donación remuneratoria hasta el valor de servicios y exceso sujeto a reglas comunes. -/
def excesoDonacionRemuneratoriaArt1450 (valorDonadoUSD valorServiciosUSD : DolaresUSD) : DolaresUSD :=
  ⟨valorDonadoUSD.valor - valorServiciosUSD.valor⟩

/-- Art. 1451 CC: derecho a exigir pago de servicios no compensados con frutos ante evicción en remuneratoria. -/
def remuneratorioEvictoCobraServiciosArt1451 (sufrioEviccion compensadoConFrutos : Bool) : Bool :=
  sufrioEviccion && !compensadoConFrutos

/-- Art. 1453 CC: clasificación legal de las cuatro fuentes de obligaciones. -/
def esFuenteValidaObligacionArt1453 (f : FuenteObligacionArt1453) : Bool :=
  match f with
  | .contratoOConvencion => true
  | .hechoVoluntarioOCuasicontrato => true
  | .delitoOCuasidelito => true
  | .disposicionDeLaLey => true

/-- Art. 1454 CC: objeto prestacional del contrato o convención (dar, hacer o no hacer). -/
def prestacionContractualValidaArt1454 (p : PrestacionContratoArt1454) (_partesMultiples : Bool) : Bool :=
  match p with
  | .dar => true
  | .hacer => true
  | .noHacer => true

/-- Art. 1455 CC: distinción entre contrato unilateral y contrato bilateral. -/
def clasificarBilateralidadContratoArt1455 (obligacionesReciprocas : Bool) : BilateralidadContratoArt1455 :=
  if obligacionesReciprocas then .bilateral else .unilateral

/-- Art. 1456 CC: distinción entre contrato gratuito y contrato oneroso. -/
def clasificarUtilidadContratoArt1456 (utilidadDeAmbosContratantes : Bool) : UtilidadContratoArt1456 :=
  if utilidadDeAmbosContratantes then .oneroso else .gratuitoOBeneficencia

/-- Art. 1457 CC: distinción entre contrato oneroso conmutativo y aleatorio. -/
def clasificarEquivalenciaContratoArt1457 (contingenciaInciertaGananciaOPerdida : Bool) : EquivalenciaContratoOnerosoArt1457 :=
  if contingenciaInciertaGananciaOPerdida then .aleatorio else .conmutativo

/-- Art. 1458 CC: distinción entre contrato principal y contrato accesorio. -/
def clasificarDependenciaContratoArt1458 (subsistePorSiMismo : Bool) : DependenciaContratoArt1458 :=
  if subsistePorSiMismo then .principal else .accesorio

/-- Art. 1459 CC: perfeccionamiento real, solemne o consensual de los contratos. -/
def contratoPerfeccionadoArt1459
    (tipo : PerfeccionamientoContratoArt1459) (tradicionCosa formalidadEspecial consentimiento : Bool) : Bool :=
  match tipo with
  | .real => consentimiento && tradicionCosa
  | .solemne => consentimiento && formalidadEspecial
  | .consensual => consentimiento

/-- Art. 1460 CC: efecto de ausencia o cláusula especial según elementos de esencia, naturaleza o accidentales. -/
def requiereClausulaEspecialArt1460 (elem : ElementoContratoArt1460) : Bool :=
  match elem with
  | .esencia => false
  | .naturaleza => false
  | .accidental => true

/-- Art. 1462 CC: presunción general de capacidad legal salvo excepción declarada por ley. -/
def personaEsLegalmenteCapazArt1462 (declaradaIncapazPorLey : Bool) : Bool :=
  !declaradaIncapazPorLey

/-- Art. 1464 CC: representación voluntaria o legal produce efectos directos sobre el representado. -/
def actoRepresentanteObligaRepresentadoArt1464 (facultadoPorRepresentadoOPorLey : Bool) : Bool :=
  facultadoPorRepresentadoOPorLey

/-- Art. 1465 CC: estipulación a favor de tercero: demanda exclusiva del tercero y revocabilidad previa a aceptación. -/
def estipulacionTerceroIrrevocableArt1465 (aceptacionExpresaOTacitaTercero : Bool) : Bool :=
  aceptacionExpresaOTacitaTercero

/-- Art. 1466 CC: promesa por hecho de tercero solo obliga al tercero por ratificación; acción de perjuicios contra promitente. -/
def terceroObligadoPorPromesaAjenaArt1466 (ratificacionTercero : Bool) : Bool :=
  ratificacionTercero

/-- Art. 1467 CC: taxatividad de los tres vicios del consentimiento (error, fuerza, dolo). -/
def esVicioTipicoConsentimientoArt1467 (v : VicioConsentimientoArt1467) : Bool :=
  match v with
  | .error => true
  | .fuerza => true
  | .dolo => true

/-- Art. 1468 CC: el error sobre un punto de derecho no vicia el consentimiento. -/
def errorDeDerechoViciaConsentimientoArt1468 (_errorSobreNorma : Bool) : Bool :=
  false

/-- Art. 1469 CC: error esencial de hecho sobre la especie del acto o identidad de la cosa específica vicia el consentimiento. -/
def errorEsencialViciaConsentimientoArt1469
    (sobreEspecieDelActo sobreIdentidadCosaEspecifica : Bool) : Bool :=
  sobreEspecieDelActo || sobreIdentidadCosaEspecifica

/-- Art. 1470 CC: error substancial y error accidental elevado a motivo principal conocido por la otra parte. -/
def errorCalidadViciaConsentimientoArt1470
    (sobreSustanciaOCalidadEsencial motivoPrincipalConocidoOtraParte : Bool) : Bool :=
  sobreSustanciaOCalidadEsencial || motivoPrincipalConocidoOtraParte

/-- Art. 1471 CC: error en la persona vicia solo si fue causa principal; indemnización al contratante de buena fe. -/
def errorEnPersonaViciaArt1471 (consideracionPersonaCausaPrincipal : Bool) : Bool :=
  consideracionPersonaCausaPrincipal

/-- Art. 1472 CC: requisitos de fuerza viciante (impresión fuerte, mal irreparable y grave) y exclusión del temor reverencial. -/
def fuerzaViciaConsentimientoArt1472
    (impresionFuerteSanoJuicio temorMalIrreparableYGrave soloTemorReverencial : Bool) : Bool :=
  !soloTemorReverencial && impresionFuerteSanoJuicio && temorMalIrreparableYGrave

/-- Art. 1473 CC: la fuerza vicia el consentimiento cualquiera sea la persona que la haya ejercido. -/
def fuerzaEjercidaPorTerceroViciaArt1473 (empleadaParaObtenerConsentimiento _ejercidaPorBeneficiario : Bool) : Bool :=
  empleadaParaObtenerConsentimiento

/-- Art. 1474 CC: dolo viciante requiere autoría de una parte y ser determinante; otros casos solo dan perjuicios. -/
def doloViciaConsentimientoArt1474 (obraDeUnaParte sinDoloNoHubieranContratado : Bool) : Bool :=
  obraDeUnaParte && sinDoloNoHubieranContratado

/-- Art. 1475 CC: el dolo debe probarse salvo los casos especialmente previstos por la ley. -/
def doloSePresumeArt1475 (casoEspecialPrevistoEnLey : Bool) : Bool :=
  casoEspecialPrevistoEnLey

/-- Art. 1476 CC: objeto de declaración de voluntad comprende dar, hacer, no hacer, mero uso o tenencia. -/
def objetoDeclaracionAdmisibleArt1476 (darHacerONoHacer meroUsoOTenencia : Bool) : Bool :=
  darHacerONoHacer || meroUsoOTenencia

/-- Art. 1477 CC: requisitos del objeto (comerciable, determinado al menos en género, físico y moralmente posible). -/
def objetoCumpleRequisitosArt1477
    (comerciable determinadoEnGenero cantidadDeterminable hechoFisicaYMoralmentePosible : Bool) : Bool :=
  comerciable && determinadoEnGenero && cantidadDeterminable && hechoFisicaYMoralmentePosible

/-- Art. 1478 CC: objeto ilícito en todo lo que contraviene al Derecho Público Ecuatoriano. -/
def tieneObjetoIlicitoPorDerechoPublicoArt1478 (contravieneDerechoPublicoEc : Bool) : Bool :=
  contravieneDerechoPublicoEc

/-- Art. 1479 CC: prohibición de pactos sobre sucesión futura de persona viva salvo convenciones sobre legítimas o mejoras. -/
def pactoSucesionFuturaValidoArt1479
    (sobrePersonaViva convencionEspecialLegitimaOMejora : Bool) : Bool :=
  !sobrePersonaViva || convencionEspecialLegitimaOMejora

/-- Art. 1480 CC: objeto ilícito en enajenación de incomerciables, intransferibles y embargados salvo autorización/consentimiento. -/
def enajenacionTieneObjetoIlicitoArt1480
    (fueraComercio derechoIntransferible embargada autorizacionJuezOConsentimientoAcreedor : Bool) : Bool :=
  fueraComercio || derechoIntransferible || (embargada && !autorizacionJuezOConsentimientoAcreedor)

/-- Art. 1481 CC: ineficacia de renuncia general de dolo en cuentas aprobadas y nulidad absoluta de condonar dolo futuro. -/
def condonacionDoloValidaArt1481 (esDoloFuturo doloPasadoExpresamenteCondonado : Bool) : Bool :=
  !esDoloFuturo && doloPasadoExpresamenteCondonado

/-- Art. 1482 CC: objeto ilícito en juegos de azar, material prohibido/obsceno y todo contrato prohibido por ley. -/
def contratoProhibidoTieneObjetoIlicitoArt1482
    (deudaJuegoAzar materialProhibidoOObsceno prohibidoPorLey : Bool) : Bool :=
  deudaJuegoAzar || materialProhibidoOObsceno || prohibidoPorLey

/-- Art. 1483 CC: exigencia de causa real y lícita (la pura liberalidad es causa suficiente). -/
def obligacionTieneCausaValidaArt1483 (causaReal causaLicita puraLiberalidad : Bool) : Bool :=
  (causaReal || puraLiberalidad) && causaLicita

/-- Art. 1484 CC: imposibilidad de repetir lo dado o pagado por objeto o causa ilícita a sabiendas. -/
def puedeRepetirsePagoPorCausaOObjetoIlicitoArt1484 (pagoASabiendasDeIlicitud : Bool) : Bool :=
  !pagoASabiendasDeIlicitud

/-- Art. 1485 CC: irrenunciabilidad de la acción de nulidad mediante cláusulas contractuales. -/
def clausulaRenunciaNulidadSaneaActoArt1485 (_renunciaExpresaEnContrato : Bool) : Bool :=
  false

/-- Art. 1486 CC: obligaciones civiles vs cuatro clases de obligaciones naturales y validez de su pago voluntario. -/
def pagoObligacionRetenibleArt1486
    (nat : NaturalezaObligacionArt1486) (pagoVoluntario libreAdministracionBienes : Bool) : Bool :=
  match nat with
  | .civil => true
  | _ => pagoVoluntario && libreAdministracionBienes

/-- Art. 1487 CC: sentencia judicial que rechaza acción por falta de prueba no extingue obligación natural. -/
def sentenciaRechazoExtingueObligacionNaturalArt1487 (_sentenciaEjecutoriada : Bool) : Bool :=
  false

/-- Art. 1488 CC: validez de cauciones constituidas por terceros para asegurar obligaciones naturales. -/
def caucionTerceroPorObligacionNaturalValidaArt1488 (constituidaPorTercero : Bool) : Bool :=
  constituidaPorTercero

/-- Art. 1489 CC: obligación condicional definida por acontecimiento futuro e incierto. -/
def esObligacionCondicionalArt1489 (t : TipoCondicionArt1489) : Bool :=
  match t with
  | .acontecimientoFuturoIncierto => true
  | .hechoPasadoOPresente => false

/-- Art. 1490 CC: clasificación en condición positiva (que acontezca) y negativa (que no acontezca). -/
def condicionCumplidaPorOcurrenciaArt1490 (p : PolaridadCondicionArt1490) (acontecio : Bool) : Bool :=
  match p with
  | .positiva => acontecio
  | .negativa => !acontecio

/-- Art. 1491 CC: exigencia de posibilidad física, moral e inteligibilidad en la condición positiva. -/
def condicionPositivaPosibleArt1491 (fisicamentePosible moralmentePosible inteligible : Bool) : Bool :=
  fisicamentePosible && moralmentePosible && inteligible

/-- Art. 1492 CC: condición negativa físicamente imposible es pura y simple; abstenerse de ilícito vicia disposición. -/
def condicionNegativaViciaDisposicionArt1492 (consisteAbstenerseHechoInmoralOProhibido : Bool) : Bool :=
  consisteAbstenerseHechoInmoralOProhibido

/-- Art. 1493 CC: calificación de condición potestativa, casual y mixta según de quién dependa. -/
def clasificarOrigenCondicionArt1493 (dependeParte dependeTerceroOAcaso : Bool) : OrigenCondicionArt1493 :=
  if dependeParte && dependeTerceroOAcaso then .mixta
  else if dependeParte then .potestativa
  else .casual

/-- Art. 1494 CC: nulidad de condición meramente potestativa del deudor; validez si es hecho voluntario. -/
def condicionPotestativaValidaArt1494 (meraVoluntadDelObligado hechoVoluntarioCualquiera : Bool) : Bool :=
  !meraVoluntadDelObligado && hechoVoluntarioCualquiera

/-- Art. 1495 CC: condición suspensiva (suspende adquisición) vs resolutoria (extingue derecho). -/
def derechoAdquiridoPendienteCondicionArt1495 (ef : EfectoCondicionArt1495) : Bool :=
  match ef with
  | .suspensiva => false
  | .resolutoria => true

/-- Art. 1496 CC: efecto de condición imposible, ininteligible o inductiva a ilícito según sea suspensiva o resolutoria. -/
def efectoCondicionImposibleOIlicitaArt1496 (ef : EfectoCondicionArt1495) : EstadoCondicionImposibleArt1496 :=
  match ef with
  | .suspensiva => .fallida
  | .resolutoria => .porNoEscrita

/-- Art. 1497 CC: condición mixta testamentaria fallida por negativa del tercero, salvo medios ilícitos del obligado. -/
def condicionMixtaSeTienePorCumplidaArt1497 (cumplidaPorAmbos obligadoUsoMediosIlicitos : Bool) : Bool :=
  cumplidaPorAmbos || obligadoUsoMediosIlicitos

/-- Art. 1498 CC: caducidad de condiciones no cumplidas en `15` años (salvo muerte como elemento). -/
def caducidadCondicionAniosArt1498 : Anios := ⟨15⟩

def condicionCaducadaPorTranscursoArt1498
    (aniosTranscurridos : Anios) (muerteEsElementoCondicion : Bool) : Bool :=
  !muerteEsElementoCondicion && decide (aniosTranscurridos.valor ≥ caducidadCondicionAniosArt1498.valor)

/-- Art. 1499 CC: cumplimiento racional probable y exclusión si se paga al incapaz que disipa. -/
def condicionCumplidaRacionalmenteArt1499 (modoRacionalProbable pagoAPupiloQueDisipa : Bool) : Bool :=
  modoRacionalProbable && !pagoAPupiloQueDisipa

/-- Art. 1500 CC: cumplimiento literal de las condiciones en la forma convenida. -/
def condicionCumplidaLiteralmenteArt1500 (formaLiteralConvenida : Bool) : Bool :=
  formaLiteralConvenida

/-- Art. 1501 CC: exigibilidad tras verificación total y repetición de lo pagado pendiente condición suspensiva. -/
def exigibleObligacionCondicionalArt1501 (verificadaTotalmente : Bool) : Bool :=
  verificadaTotalmente

/-- Art. 1502 CC: riesgo de perecimiento y deterioro culpable pendiente condición. -/
def acreedorTieneOpcionRescisionOPerjuiciosArt1502 (deterioroOPerecimientoCulpaDeudor : Bool) : Bool :=
  deterioroOPerecimientoCulpaDeudor

/-- Art. 1503 CC: restitución al cumplirse condición resolutoria salvo renuncia del acreedor exclusivo. -/
def debeRestituirsePorResolutoriaArt1503 (puestaExclusivamenteFavorAcreedor acreedorRenuncio : Bool) : Bool :=
  !(puestaExclusivamenteFavorAcreedor && acreedorRenuncio)

/-- Art. 1504 CC: no restitución de frutos intermedios al cumplirse condición resolutoria salvo pacto o ley. -/
def seDebenFrutosIntermediosResolutoriaArt1504 (disposicionContrariaLeyOPartes : Bool) : Bool :=
  disposicionContrariaLeyOPartes

/-- Art. 1505 CC: condición resolutoria tácita en contratos bilaterales da opción entre resolución o cumplimiento + perjuicios. -/
def contratanteCumplidorPuedeResolverOExigirArt1505 (esContratoBilateral incumplioOtroContratante : Bool) : Bool :=
  esContratoBilateral && incumplioOtroContratante

/-- Art. 1506 CC: imposibilidad de reivindicar cosa mueble contra terceros poseedores de buena fe. -/
def cabeReivindicarMuebleContraTerceroArt1506 (terceroBuenaFe : Bool) : Bool :=
  !terceroBuenaFe

/-- Art. 1507 CC: resolución de enajenación/gravamen inmobiliario exige que la condición conste en título inscrito o público. -/
def resolubleEnajenacionInmuebleCondicionalArt1507 (condicionConstaTituloInscritoOPublico : Bool) : Bool :=
  condicionConstaTituloInscritoOPublico

/-- Art. 1508 CC: transmisibilidad hereditaria de derecho/obligación condicional convencional y medidas conservativas. -/
def derechoCondicionalSeTransmiteAHerederosArt1508 (esTestamentoODonacionEntreVivos : Bool) : Bool :=
  !esTestamentoODonacionEntreVivos

/-- Art. 1510 CC: clasificación de plazo expreso/tácito y prohibición judicial de fijar plazo salvo ley especial. -/
def juezPuedeSenalarPlazoArt1510 (_t : TipoPlazoArt1510) (casoEspecialDeLey terminosVagosParaInterpretar : Bool) : Bool :=
  casoEspecialDeLey || terminosVagosParaInterpretar

/-- Art. 1511 CC: irrepetibilidad del pago anticipado al plazo, salvo plazo con valor de condición. -/
def pagoAnticipadoAlPlazoRepetibleArt1511 (plazoTieneValorDeCondicion : Bool) : Bool :=
  plazoTieneValorDeCondicion

/-- Art. 1512 CC: caducidad del plazo por quiebra/notoria insolvencia o disminución culpable de cauciones no renovadas. -/
def plazoCaducadoExigibleAnticipadamenteArt1512
    (quiebraONotoriaInsolvencia caucionesExtinguidasODisminuidasCulpa deudorRenovoOMejoroCauciones : Bool) : Bool :=
  quiebraONotoriaInsolvencia || (caucionesExtinguidasODisminuidasCulpa && !deudorRenovoOMejoroCauciones)

/-- Art. 1513 CC: facultad del deudor de renunciar al plazo salvo pacto, perjuicio manifiesto o consignación. -/
def deudorPuedeRenunciarPlazoArt1513
    (prohibidoPorTestadorOContrato perjuicioManifiestoAcreedor pagoPorConsignacion : Bool) : Bool :=
  !prohibidoPorTestadorOContrato && !perjuicioManifiestoAcreedor && !pagoPorConsignacion

/-- Art. 1515 CC: definición de obligación alternativa con pluralidad de cosas donde una exonera a las otras. -/
def esObligacionAlternativaValidaArt1515 (m : NaturalezaObligacionMultipleArt1515) : Bool :=
  match m with
  | .alternativa n => n > 1

/-- Art. 1516 CC: pago íntegro de una cosa alternativa y titularidad de la elección en el deudor salvo pacto. -/
def pagoAlternativoValidoArt1516 (entregaIntegraUnaCosa fraccionoEntreVarias : Bool) : Bool :=
  entregaIntegraUnaCosa && !fraccionoEntreVarias

/-- Art. 1517 CC: prohibición al acreedor de demandar determinadamente una cosa cuando la elección es del deudor. -/
def acreedorPuedeExigirUnaDeterminadaArt1517 (eleccionCorrespondeAlDeudor : Bool) : Bool :=
  !eleccionCorrespondeAlDeudor

/-- Art. 1518 CC: facultad dispositiva del deudor con elección y opción del acreedor si perece por culpa del deudor. -/
def deudorPuedeEnajenarUnaAlternativaArt1518 (eleccionDelDeudor subsisteAlMenosUna : Bool) : Bool :=
  eleccionDelDeudor && subsisteAlMenosUna

/-- Art. 1519 CC: concentración de la obligación alternativa en las cosas subsistentes o en la única restante. -/
def obligacionConcentradaEnUnicaRestanteArt1519 (cosasSubsistentes : Nat) : Bool :=
  decide (cosasSubsistentes == 1)

/-- Art. 1520 CC: extinción por perecimiento total fortuito y obligación al precio si hubo culpa del deudor. -/
def extinguidaPorPerecimientoTotalArt1520 (perecieronTodas sinCulpaDeudor : Bool) : Bool :=
  perecieronTodas && sinCulpaDeudor

/-- Art. 1521 CC: definición de obligación facultativa con cosa principal y facultad de pago sustitutiva. -/
def acreedorPuedeDemandarlaArt1521 (e : EstructuraFacultativaArt1521) : Bool :=
  match e with
  | .cosaDirectamenteDebida => true
  | .cosaFacultativaDePago => false

/-- Art. 1522 CC: extinción de obligación facultativa por perecimiento fortuito de la cosa principal antes de mora. -/
def facultativaExtinguidaSinDerechoSustitutoArt1522
    (cosaPrincipalPerecio sinCulpaDeudor antesDeMora : Bool) : Bool :=
  cosaPrincipalPerecio && sinCulpaDeudor && antesDeMora

/-- Art. 1523 CC: presunción legal en favor de obligación alternativa en caso de duda frente a facultativa. -/
def presuncionAlternativaEnCasoDudaArt1523 (existeDudaSobreNaturaleza : Bool) : Bool :=
  existeDudaSobreNaturaleza

/-- Art. 1524 CC: definición de obligación de género sobre individuo indeterminado de clase o género determinado. -/
def esObligacionDeGeneroArt1524 (claseOGéneroDeterminado individuoIndeterminado : Bool) : Bool :=
  claseOGéneroDeterminado && individuoIndeterminado

/-- Art. 1525 CC: suficiencia de entregar cualquier individuo del género de calidad al menos mediana. -/
def entregaGeneroCumpleArt1525 (calidad : CalidadGeneroArt1525) : Bool :=
  match calidad with
  | .inferior => false
  | .mediana => true
  | .superior => true

/-- Art. 1526 CC: el género no perece mientras subsistan otras cosas para el cumplimiento. -/
def generoExtinguidoPorPerdidaParcialArt1526 (subsistenOtrasCosasDelGenero : Bool) : Bool :=
  !subsistenOtrasCosasDelGenero

/-- Art. 1527 CC: regla general de prorrata; solidaridad solo por declaración expresa o disposición legal. -/
def obligacionEsSolidariaArt1527 (establecidaPorLey declaradaExpresamente : Bool) : Bool :=
  establecidaPorLey || declaradaExpresamente

/-- Art. 1528 CC: unidad de cosa debida solidariamente aun con modalidades diversas entre sujetos. -/
def solidaridadCompatibleConModalidadesDiversasArt1528 (mismaCosaDebida : Bool) : Bool :=
  mismaCosaDebida

/-- Art. 1529 CC: solidaridad activa: libre elección de acreedor para pagar o extinguir salvo demanda previa. -/
def pagoAQualquierAcreedorExtingueArt1529 (otroAcreedorDemandoPreviamente : Bool) : Bool :=
  !otroAcreedorDemandoPreviamente

/-- Art. 1530 CC: solidaridad pasiva: acción contra todos o cualquiera sin beneficio de división. -/
def codeudorSolidarioTieneBeneficioDivisionArt1530 (_esObligacionSolidaria : Bool) : Bool :=
  false

/-- Art. 1531 CC: demanda a un codeudor solidario solo extingue la deuda de los otros en la parte cumplida. -/
def saldoSubsistenteSolidarioTrasPagoParcialArt1531 (deudaTotal pagoParcialDemandado : CentavosUSD) : CentavosUSD :=
  ⟨deudaTotal.valor - pagoParcialDemandado.valor⟩

/-- Art. 1532 CC: renuncia individual vs total de solidaridad; conservación por la parte no satisfecha. -/
def mantieneAccionSolidariaContraOtrosArt1532 (consintioDivisionDeudaTotal : Bool) : Bool :=
  !consintioDivisionDeudaTotal

/-- Art. 1533 CC: renuncia de solidaridad en pensión periódica limitada a devengados salvo extensión expresa. -/
def renunciaSolidaridadPensionAplicaFuturosArt1533 (acreedorLoExpreso : Bool) : Bool :=
  acreedorLoExpreso

/-- Art. 1534 CC: condonación a un codeudor obliga a rebajar su cuota al accionar contra los demás. -/
def saldoExigibleTrasCondonacionCodeudorArt1534 (deudaTotal cuotaCondonado : CentavosUSD) : CentavosUSD :=
  ⟨deudaTotal.valor - cuotaCondonado.valor⟩

/-- Art. 1535 CC: novación con un codeudor liberta a los demás salvo accesión a la nueva obligación. -/
def codeudoresLiberadosPorNovacionArt1535 (accedieronANuevaObligacion : Bool) : Bool :=
  !accedieronANuevaObligacion

/-- Art. 1536 CC: excepciones oponibles por el codeudor solidario y prohibición de compensar crédito ajeno sin cesión. -/
def puedeOponerCompensacionCreditoCodeudorArt1536 (codeudorCedidoSuDerecho : Bool) : Bool :=
  codeudorCedidoSuDerecho

/-- Art. 1537 CC: pérdida por culpa o mora de un codeudor: precio solidario, perjuicios exclusivos del culpado. -/
def codeudoresRespondenSolidariamentePorPerjuiciosArt1537 (_culpaOMoraDeUnoSolo : Bool) : Bool :=
  false

/-- Art. 1538 CC: subrogación limitada a la cuota de cada codeudor y reparto del insolvente incluso entre exonerados. -/
def participaEnRepartoCuotaInsolventeArt1538 (esCodeudorSolidarioOExoneradoPorAcreedor : Bool) : Bool :=
  esCodeudorSolidarioOExoneradoPorAcreedor

/-- Art. 1539 CC: herederos del deudor solidario responden entre todos por el total pero cada uno por su porción. -/
def cuotaDeudaHerederoDeudorSolidarioArt1539 (deudaTotalCentavos : CentavosUSD) (porcionHereditariaBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase deudaTotalCentavos.valor porcionHereditariaBps⟩

/-- Art. 1540 CC: calificación de divisibilidad física, intelectual o de cuota de la obligación. -/
def clasificarDivisibilidadArt1540 (susceptibleDivisionFisicaIntelectualOCuota : Bool) : DivisibilidadObligacionArt1540 :=
  if susceptibleDivisionFisicaIntelectualOCuota then .divisible else .indivisible

/-- Art. 1541 CC: la solidaridad por sí sola no convierte en indivisible una obligación. -/
def solidaridadHaceIndivisibleArt1541 (_esSolidaria : Bool) : Bool :=
  false

/-- Art. 1542 CC: divisibilidad simplemente conjunta por cuotas y seis excepciones legales de exigibilidad íntegra. -/
def obligacionDivisibleExigeCuotaUnicamenteArt1542
    (excepcionPrendaHipotecaCuerpoCiertoCulpaPactoTerrenoAlternativa : Bool) : Bool :=
  !excepcionPrendaHipotecaCuerpoCiertoCulpaPactoTerrenoAlternativa

/-- Art. 1543 CC: obligación indivisible exige y faculta cumplimiento total aun sin solidaridad pactada. -/
def coobligadoIndivisibleDebeTotalArt1543 (esObligacionIndivisible _estipuladaSolidaridad : Bool) : Bool :=
  esObligacionIndivisible

/-- Art. 1544 CC: transmisión de la indivisibilidad a cada heredero del deudor y del acreedor por el todo. -/
def herederoObligacionIndivisibleCumpleTodoArt1544 (esObligacionIndivisible : Bool) : Bool :=
  esObligacionIndivisible

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque14 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1434", categoria := .regla_determinista, resumen := "Responsabilidad del donatario universal por deudas anteriores y futuras determinadas.", funcionesAsociadas := ["donatarioUniversalRespondeDeudaArt1434"] }
  , { unidadId := "art-1435", categoria := .regla_derrotable, resumen := "Conservación de acciones de acreedores contra el donante salvo aceptación del donatario.", funcionesAsociadas := ["acreedorConservaAccionContraDonanteArt1435"] }
  , { unidadId := "art-1436", categoria := .regla_derrotable, resumen := "Límite cuantitativo expreso de gravamen de deudas en donación a título singular.", funcionesAsociadas := ["gravamenDeudasSingularValidoArt1436"] }
  , { unidadId := "art-1437", categoria := .regla_determinista, resumen := "Tope de responsabilidad del donatario hasta el valor auténtico de las cosas donadas.", funcionesAsociadas := ["topeResponsabilidadDonatarioArt1437"] }
  , { unidadId := "art-1438", categoria := .regla_determinista, resumen := "Inexistencia de acción de saneamiento en donación gratuita aun precedida de promesa.", funcionesAsociadas := ["donatarioGratuitoTieneSaneamientoArt1438"] }
  , { unidadId := "art-1439", categoria := .regla_derrotable, resumen := "Saneamiento excepcional por cosa ajena a sabiendas y reintegro en donación onerosa.", funcionesAsociadas := ["donacionOnerosaDaSaneamientoArt1439", "reintegroGravamenesTieneBeneficioCompetenciaArt1439"] }
  , { unidadId := "art-1440", categoria := .regla_derrotable, resumen := "Irresolubilidad por nacimiento posterior de hijos salvo condición expresa inscrita.", funcionesAsociadas := ["donacionResolublePorNacimientoHijosArt1440"] }
  , { unidadId := "art-1441", categoria := .no_operativa, resumen := "Remisión normativa pura a la rescindibilidad prevista en el Art. 1383.", funcionesAsociadas := [] }
  , { unidadId := "art-1442", categoria := .regla_derrotable, resumen := "Opción de cumplimiento o rescisión por mora del donatario y presunción de mala fe.", funcionesAsociadas := ["donatarioMoraConsideradoMalaFeArt1442"] }
  , { unidadId := "art-1443", categoria := .regla_determinista, resumen := "Prescripción de 4 años para la acción rescisoria por incumplimiento del modo.", funcionesAsociadas := ["prescripcionRescisionDonacionMoraAniosArt1443", "accionRescisoriaModoEnPlazoArt1443"] }
  , { unidadId := "art-1444", categoria := .regla_mixta, resumen := "Revocación de donación entre vivos por ingratitud equivalente a indignidad sucesoria.", funcionesAsociadas := ["donacionRevocablePorIngratitudArt1444"] }
  , { unidadId := "art-1445", categoria := .regla_determinista, resumen := "Calificación de mala fe del donatario ingrato desde la perpetración del hecho ofensivo.", funcionesAsociadas := ["restitucionIngratitudMalaFeDesdeHechoArt1445"] }
  , { unidadId := "art-1446", categoria := .regla_derrotable, resumen := "Prescripción de 4 años de la acción revocatoria por ingratitud y extinción por muerte.", funcionesAsociadas := ["prescripcionRevocacionIngratitudAniosArt1446", "accionRevocatoriaIngratitudVigenteArt1446"] }
  , { unidadId := "art-1447", categoria := .regla_determinista, resumen := "Legitimación del guardador, parientes y cónyuge del donante impedido en el plazo de 4 años.", funcionesAsociadas := ["plazoAccionImpedidoAniosArt1447", "familiarPuedeEjercerRevocatoriaPorImpedidoArt1447"] }
  , { unidadId := "art-1448", categoria := .regla_derrotable, resumen := "Irretroactividad frente a terceros poseedores salvo tres supuestos taxativos.", funcionesAsociadas := ["daAccionContraTerceroPoseedorArt1448"] }
  , { unidadId := "art-1449", categoria := .definicion, resumen := "Definición de donaciones remuneratorias de servicios específicos que suelen pagarse.", funcionesAsociadas := ["esDonacionRemuneratoriaArt1449"] }
  , { unidadId := "art-1450", categoria := .regla_determinista, resumen := "Inmunidad de donación remuneratoria hasta el valor de los servicios e insinuación del exceso.", funcionesAsociadas := ["excesoDonacionRemuneratoriaArt1450"] }
  , { unidadId := "art-1451", categoria := .regla_determinista, resumen := "Derecho del donatario evicto a cobrar los servicios remunerados no compensados.", funcionesAsociadas := ["remuneratorioEvictoCobraServiciosArt1451"] }
  , { unidadId := "art-1452", categoria := .no_operativa, resumen := "Remisión supletoria pura de las donaciones remuneratorias al Título XIII.", funcionesAsociadas := [] }
  , { unidadId := "art-1453", categoria := .definicion, resumen := "Enumeración legal de las fuentes de las obligaciones.", funcionesAsociadas := ["FuenteObligacionArt1453", "esFuenteValidaObligacionArt1453"] }
  , { unidadId := "art-1454", categoria := .definicion, resumen := "Definición de contrato o convención como obligación de dar, hacer o no hacer.", funcionesAsociadas := ["PrestacionContratoArt1454", "prestacionContractualValidaArt1454"] }
  , { unidadId := "art-1455", categoria := .definicion, resumen := "Clasificación de los contratos en unilaterales y bilaterales.", funcionesAsociadas := ["BilateralidadContratoArt1455", "clasificarBilateralidadContratoArt1455"] }
  , { unidadId := "art-1456", categoria := .definicion, resumen := "Clasificación de los contratos en gratuitos o de beneficencia y onerosos.", funcionesAsociadas := ["UtilidadContratoArt1456", "clasificarUtilidadContratoArt1456"] }
  , { unidadId := "art-1457", categoria := .definicion, resumen := "Subdivisión de contratos onerosos en conmutativos y aleatorios.", funcionesAsociadas := ["EquivalenciaContratoOnerosoArt1457", "clasificarEquivalenciaContratoArt1457"] }
  , { unidadId := "art-1458", categoria := .definicion, resumen := "Clasificación de los contratos en principales y accesorios.", funcionesAsociadas := ["DependenciaContratoArt1458", "clasificarDependenciaContratoArt1458"] }
  , { unidadId := "art-1459", categoria := .definicion, resumen := "Clasificación de los contratos en reales, solemnes y consensuales.", funcionesAsociadas := ["PerfeccionamientoContratoArt1459", "contratoPerfeccionadoArt1459"] }
  , { unidadId := "art-1460", categoria := .definicion, resumen := "Distinción entre elementos esenciales, de la naturaleza y puramente accidentales.", funcionesAsociadas := ["ElementoContratoArt1460", "requiereClausulaEspecialArt1460"] }
  , { unidadId := "art-1462", categoria := .regla_derrotable, resumen := "Regla general de capacidad legal salvo las personas declaradas incapaces por ley.", funcionesAsociadas := ["personaEsLegalmenteCapazArt1462"] }
  , { unidadId := "art-1463", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional por Sentencia CC 10-24-IN/25 (sin efecto operativo vigente).", funcionesAsociadas := [] }
  , { unidadId := "art-1464", categoria := .regla_determinista, resumen := "Efectos directos de la representación voluntaria o legal en el representado.", funcionesAsociadas := ["actoRepresentanteObligaRepresentadoArt1464"] }
  , { unidadId := "art-1465", categoria := .regla_derrotable, resumen := "Estipulación a favor de tercero, demanda exclusiva y revocabilidad antes de aceptación.", funcionesAsociadas := ["estipulacionTerceroIrrevocableArt1465"] }
  , { unidadId := "art-1466", categoria := .regla_determinista, resumen := "Promesa de hecho ajeno sujeta a ratificación y acción de perjuicios contra promitente.", funcionesAsociadas := ["terceroObligadoPorPromesaAjenaArt1466"] }
  , { unidadId := "art-1467", categoria := .definicion, resumen := "Taxatividad de los vicios del consentimiento: error, fuerza y dolo.", funcionesAsociadas := ["VicioConsentimientoArt1467", "esVicioTipicoConsentimientoArt1467"] }
  , { unidadId := "art-1468", categoria := .regla_determinista, resumen := "Inoperancia del error sobre un punto de derecho para viciar el consentimiento.", funcionesAsociadas := ["errorDeDerechoViciaConsentimientoArt1468"] }
  , { unidadId := "art-1469", categoria := .regla_determinista, resumen := "Error esencial de hecho sobre especie del acto o identidad de la cosa específica.", funcionesAsociadas := ["errorEsencialViciaConsentimientoArt1469"] }
  , { unidadId := "art-1470", categoria := .regla_derrotable, resumen := "Error sobre sustancia o calidad esencial y error accidental conocido como motivo.", funcionesAsociadas := ["errorCalidadViciaConsentimientoArt1470"] }
  , { unidadId := "art-1471", categoria := .regla_derrotable, resumen := "Error en la persona viciante solo cuando es causa principal del contrato.", funcionesAsociadas := ["errorEnPersonaViciaArt1471"] }
  , { unidadId := "art-1472", categoria := .regla_mixta, resumen := "Requisitos de fuerza viciante (impresión fuerte y mal grave) y exclusión del temor reverencial.", funcionesAsociadas := ["fuerzaViciaConsentimientoArt1472"] }
  , { unidadId := "art-1473", categoria := .regla_determinista, resumen := "Irrelevancia de la persona que ejerce la fuerza para obtener el consentimiento.", funcionesAsociadas := ["fuerzaEjercidaPorTerceroViciaArt1473"] }
  , { unidadId := "art-1474", categoria := .regla_derrotable, resumen := "Dolo viciante obra de una parte y determinante frente al dolo meramente indemnizatorio.", funcionesAsociadas := ["doloViciaConsentimientoArt1474"] }
  , { unidadId := "art-1475", categoria := .regla_derrotable, resumen := "Exigencia general de prueba del dolo salvo los casos especialmente presuntos por ley.", funcionesAsociadas := ["doloSePresumeArt1475"] }
  , { unidadId := "art-1476", categoria := .definicion, resumen := "Objeto de declaración de voluntad incluyendo dar, hacer, no hacer, uso o tenencia.", funcionesAsociadas := ["objetoDeclaracionAdmisibleArt1476"] }
  , { unidadId := "art-1477", categoria := .regla_determinista, resumen := "Requisitos de comerciabilidad, determinación y posibilidad física y moral del objeto.", funcionesAsociadas := ["objetoCumpleRequisitosArt1477"] }
  , { unidadId := "art-1478", categoria := .regla_determinista, resumen := "Objeto ilícito en todo lo que contraviene al Derecho Público Ecuatoriano.", funcionesAsociadas := ["tieneObjetoIlicitoPorDerechoPublicoArt1478"] }
  , { unidadId := "art-1479", categoria := .regla_derrotable, resumen := "Nulidad de pactos sobre sucesión futura de persona viva salvo normas sobre legítimas.", funcionesAsociadas := ["pactoSucesionFuturaValidoArt1479"] }
  , { unidadId := "art-1480", categoria := .regla_derrotable, resumen := "Objeto ilícito en enajenación de incomerciables, intransferibles y bienes embargados.", funcionesAsociadas := ["enajenacionTieneObjetoIlicitoArt1480"] }
  , { unidadId := "art-1481", categoria := .regla_determinista, resumen := "Nulidad de condonación del dolo futuro y exigencia de condonación expresa en cuentas.", funcionesAsociadas := ["condonacionDoloValidaArt1481"] }
  , { unidadId := "art-1482", categoria := .regla_determinista, resumen := "Objeto ilícito en juegos de azar, material prohibido u obsceno y contratos ilegales.", funcionesAsociadas := ["contratoProhibidoTieneObjetoIlicitoArt1482"] }
  , { unidadId := "art-1483", categoria := .regla_determinista, resumen := "Necesidad de causa real y lícita siendo suficiente la pura liberalidad o beneficencia.", funcionesAsociadas := ["obligacionTieneCausaValidaArt1483"] }
  , { unidadId := "art-1484", categoria := .regla_determinista, resumen := "Irrepetibilidad de lo dado o pagado a sabiendas por un objeto o causa ilícita.", funcionesAsociadas := ["puedeRepetirsePagoPorCausaOObjetoIlicitoArt1484"] }
  , { unidadId := "art-1485", categoria := .regla_determinista, resumen := "Irrenunciabilidad anticipada de la acción de nulidad en actos o contratos inválidos.", funcionesAsociadas := ["clausulaRenunciaNulidadSaneaActoArt1485"] }
  , { unidadId := "art-1486", categoria := .definicion, resumen := "Obligaciones civiles y cuatro clases de obligaciones naturales con retención del pago voluntario.", funcionesAsociadas := ["NaturalezaObligacionArt1486", "pagoObligacionRetenibleArt1486"] }
  , { unidadId := "art-1487", categoria := .regla_determinista, resumen := "Subsistencia de obligación natural pese a sentencia judicial que rechaza acción por prueba.", funcionesAsociadas := ["sentenciaRechazoExtingueObligacionNaturalArt1487"] }
  , { unidadId := "art-1488", categoria := .regla_determinista, resumen := "Validez de fianzas, prendas, hipotecas y cláusulas penales de terceros sobre naturales.", funcionesAsociadas := ["caucionTerceroPorObligacionNaturalValidaArt1488"] }
  , { unidadId := "art-1489", categoria := .definicion, resumen := "Definición de obligación condicional basada en acontecimiento futuro e incierto.", funcionesAsociadas := ["TipoCondicionArt1489", "esObligacionCondicionalArt1489"] }
  , { unidadId := "art-1490", categoria := .definicion, resumen := "Clasificación de la condición en positiva y negativa.", funcionesAsociadas := ["PolaridadCondicionArt1490", "condicionCumplidaPorOcurrenciaArt1490"] }
  , { unidadId := "art-1491", categoria := .regla_determinista, resumen := "Exigencia de posibilidad física, moral e inteligibilidad de la condición positiva.", funcionesAsociadas := ["condicionPositivaPosibleArt1491"] }
  , { unidadId := "art-1492", categoria := .regla_determinista, resumen := "Condición negativa físicamente imposible frente a abstención de hecho ilícito o inmoral.", funcionesAsociadas := ["condicionNegativaViciaDisposicionArt1492"] }
  , { unidadId := "art-1493", categoria := .definicion, resumen := "Definición de condición potestativa, casual y mixta.", funcionesAsociadas := ["OrigenCondicionArt1493", "clasificarOrigenCondicionArt1493"] }
  , { unidadId := "art-1494", categoria := .regla_determinista, resumen := "Nulidad de condición meramente potestativa del obligado y validez del hecho voluntario.", funcionesAsociadas := ["condicionPotestativaValidaArt1494"] }
  , { unidadId := "art-1495", categoria := .definicion, resumen := "Distinción entre condición suspensiva y condición resolutoria.", funcionesAsociadas := ["EfectoCondicionArt1495", "derechoAdquiridoPendienteCondicionArt1495"] }
  , { unidadId := "art-1496", categoria := .regla_determinista, resumen := "Condición imposible o ilícita fallida en suspensivas y por no escrita en resolutorias.", funcionesAsociadas := ["EstadoCondicionImposibleArt1496", "efectoCondicionImposibleOIlicitaArt1496"] }
  , { unidadId := "art-1497", categoria := .regla_derrotable, resumen := "Fallo de condición mixta salvo uso de medios ilícitos por el obligado para impedirla.", funcionesAsociadas := ["condicionMixtaSeTienePorCumplidaArt1497"] }
  , { unidadId := "art-1498", categoria := .regla_derrotable, resumen := "Caducidad de condiciones no cumplidas en 15 años salvo condición referida a la muerte.", funcionesAsociadas := ["caducidadCondicionAniosArt1498", "condicionCaducadaPorTranscursoArt1498"] }
  , { unidadId := "art-1499", categoria := .regla_mixta, resumen := "Cumplimiento racional probable de la condición e invalidez de entrega al incapaz disipador.", funcionesAsociadas := ["condicionCumplidaRacionalmenteArt1499"] }
  , { unidadId := "art-1500", categoria := .regla_determinista, resumen := "Regla de cumplimiento literal de las condiciones en la forma convenida.", funcionesAsociadas := ["condicionCumplidaLiteralmenteArt1500"] }
  , { unidadId := "art-1501", categoria := .regla_determinista, resumen := "Exigibilidad tras cumplimiento total y repetición de lo pagado antes de condición suspensiva.", funcionesAsociadas := ["exigibleObligacionCondicionalArt1501"] }
  , { unidadId := "art-1502", categoria := .regla_determinista, resumen := "Régimen de riesgos, aumentos y deterioros de la cosa pendiente condición.", funcionesAsociadas := ["acreedorTieneOpcionRescisionOPerjuiciosArt1502"] }
  , { unidadId := "art-1503", categoria := .regla_derrotable, resumen := "Obligación de restituir tras condición resolutoria salvo renuncia del acreedor exclusivo.", funcionesAsociadas := ["debeRestituirsePorResolutoriaArt1503"] }
  , { unidadId := "art-1504", categoria := .regla_derrotable, resumen := "Exención de restituir frutos intermedios cumplida la condición resolutoria salvo pacto o ley.", funcionesAsociadas := ["seDebenFrutosIntermediosResolutoriaArt1504"] }
  , { unidadId := "art-1505", categoria := .regla_determinista, resumen := "Condición resolutoria tácita en contratos bilaterales con opción de resolución o cumplimiento.", funcionesAsociadas := ["contratanteCumplidorPuedeResolverOExigirArt1505"] }
  , { unidadId := "art-1506", categoria := .regla_determinista, resumen := "Irreivindicabilidad de cosa mueble debida a plazo o condición frente a terceros de buena fe.", funcionesAsociadas := ["cabeReivindicarMuebleContraTerceroArt1506"] }
  , { unidadId := "art-1507", categoria := .regla_derrotable, resumen := "Resolución de enajenación o gravamen inmobiliario condicionada a constancia en título inscrito.", funcionesAsociadas := ["resolubleEnajenacionInmuebleCondicionalArt1507"] }
  , { unidadId := "art-1508", categoria := .regla_derrotable, resumen := "Transmisibilidad hereditaria de derecho y obligación condicional salvo testamento o donación.", funcionesAsociadas := ["derechoCondicionalSeTransmiteAHerederosArt1508"] }
  , { unidadId := "art-1509", categoria := .no_operativa, resumen := "Remisión supletoria pura al Título IV del Libro III sobre asignaciones condicionales.", funcionesAsociadas := [] }
  , { unidadId := "art-1510", categoria := .regla_derrotable, resumen := "Definición de plazo expreso o tácito y prohibición judicial de fijarlo salvo ley especial.", funcionesAsociadas := ["TipoPlazoArt1510", "juezPuedeSenalarPlazoArt1510"] }
  , { unidadId := "art-1511", categoria := .regla_derrotable, resumen := "Irrepetibilidad de lo pagado antes del vencimiento del plazo salvo plazo condicional.", funcionesAsociadas := ["pagoAnticipadoAlPlazoRepetibleArt1511"] }
  , { unidadId := "art-1512", categoria := .regla_derrotable, resumen := "Exigibilidad anticipada por quiebra, insolvencia notoria o pérdida de cauciones no renovadas.", funcionesAsociadas := ["plazoCaducadoExigibleAnticipadamenteArt1512"] }
  , { unidadId := "art-1513", categoria := .regla_derrotable, resumen := "Facultad de renuncia al plazo por el deudor salvo estipulación, perjuicio o consignación.", funcionesAsociadas := ["deudorPuedeRenunciarPlazoArt1513"] }
  , { unidadId := "art-1514", categoria := .no_operativa, resumen := "Remisión supletoria pura al Título IV del Libro III sobre asignaciones a día.", funcionesAsociadas := [] }
  , { unidadId := "art-1515", categoria := .definicion, resumen := "Definición de obligación alternativa con pluralidad de cosas exonerantes entre sí.", funcionesAsociadas := ["NaturalezaObligacionMultipleArt1515", "esObligacionAlternativaValidaArt1515"] }
  , { unidadId := "art-1516", categoria := .regla_derrotable, resumen := "Cumplimiento íntegro de una de las cosas alternativas y elección presunta del deudor.", funcionesAsociadas := ["pagoAlternativoValidoArt1516"] }
  , { unidadId := "art-1517", categoria := .regla_determinista, resumen := "Prohibición de demandar determinadamente una cosa cuando la elección es del deudor.", funcionesAsociadas := ["acreedorPuedeExigirUnaDeterminadaArt1517"] }
  , { unidadId := "art-1518", categoria := .regla_determinista, resumen := "Disposición por el deudor mientras subsista una cosa y opción del acreedor ante culpa.", funcionesAsociadas := ["deudorPuedeEnajenarUnaAlternativaArt1518"] }
  , { unidadId := "art-1519", categoria := .regla_determinista, resumen := "Subsitencia y concentración de la obligación alternativa sobre las cosas restantes.", funcionesAsociadas := ["obligacionConcentradaEnUnicaRestanteArt1519"] }
  , { unidadId := "art-1520", categoria := .regla_determinista, resumen := "Extinción por perecimiento total fortuito y responsabilidad por el precio si hubo culpa.", funcionesAsociadas := ["extinguidaPorPerecimientoTotalArt1520"] }
  , { unidadId := "art-1521", categoria := .definicion, resumen := "Definición de obligación facultativa con prestación principal y facultad sustitutiva.", funcionesAsociadas := ["EstructuraFacultativaArt1521", "acreedorPuedeDemandarlaArt1521"] }
  , { unidadId := "art-1522", categoria := .regla_determinista, resumen := "Limitación de demanda a la cosa principal y extinción por perecimiento fortuito sin mora.", funcionesAsociadas := ["facultativaExtinguidaSinDerechoSustitutoArt1522"] }
  , { unidadId := "art-1523", categoria := .regla_determinista, resumen := "Presunción legal de obligación alternativa en caso de duda frente a la facultativa.", funcionesAsociadas := ["presuncionAlternativaEnCasoDudaArt1523"] }
  , { unidadId := "art-1524", categoria := .definicion, resumen := "Definición de obligación de género como individuo indeterminado de una clase.", funcionesAsociadas := ["esObligacionDeGeneroArt1524"] }
  , { unidadId := "art-1525", categoria := .regla_determinista, resumen := "Liberación del deudor entregando individuo del género de calidad al menos mediana.", funcionesAsociadas := ["CalidadGeneroArt1525", "entregaGeneroCumpleArt1525"] }
  , { unidadId := "art-1526", categoria := .regla_determinista, resumen := "Subsistencia de la obligación de género mientras existan individuos para cumplirla.", funcionesAsociadas := ["generoExtinguidoPorPerdidaParcialArt1526"] }
  , { unidadId := "art-1527", categoria := .regla_derrotable, resumen := "División general a prorrata y exigencia de ley o declaración expresa para solidaridad.", funcionesAsociadas := ["obligacionEsSolidariaArt1527"] }
  , { unidadId := "art-1528", categoria := .regla_determinista, resumen := "Unidad de la prestación solidaria aun con diversas modalidades entre los sujetos.", funcionesAsociadas := ["solidaridadCompatibleConModalidadesDiversasArt1528"] }
  , { unidadId := "art-1529", categoria := .regla_derrotable, resumen := "Efectos liberatorios del pago, remisión, compensación o novación en solidaridad activa.", funcionesAsociadas := ["pagoAQualquierAcreedorExtingueArt1529"] }
  , { unidadId := "art-1530", categoria := .regla_determinista, resumen := "Derecho del acreedor en solidaridad pasiva sin oponibilidad del beneficio de división.", funcionesAsociadas := ["codeudorSolidarioTieneBeneficioDivisionArt1530"] }
  , { unidadId := "art-1531", categoria := .regla_determinista, resumen := "Subsistencia de la solidaridad frente a los demás codeudores por el saldo no cumplido.", funcionesAsociadas := ["saldoSubsistenteSolidarioTrasPagoParcialArt1531"] }
  , { unidadId := "art-1532", categoria := .regla_determinista, resumen := "Renuncia expresa o tácita a la solidaridad respecto de uno o todos los codeudores.", funcionesAsociadas := ["mantieneAccionSolidariaContraOtrosArt1532"] }
  , { unidadId := "art-1533", categoria := .regla_derrotable, resumen := "Limitación de renuncia de solidaridad en pensión periódica a devengados salvo expresión.", funcionesAsociadas := ["renunciaSolidaridadPensionAplicaFuturosArt1533"] }
  , { unidadId := "art-1534", categoria := .regla_determinista, resumen := "Rebaja obligatoria de la cuota del codeudor condonado al demandar a los demás.", funcionesAsociadas := ["saldoExigibleTrasCondonacionCodeudorArt1534"] }
  , { unidadId := "art-1535", categoria := .regla_derrotable, resumen := "Liberación de codeudores por novación salvo su accesión a la nueva obligación.", funcionesAsociadas := ["codeudoresLiberadosPorNovacionArt1535"] }
  , { unidadId := "art-1536", categoria := .regla_derrotable, resumen := "Excepciones reales y personales y prohibición de compensar crédito ajeno sin cesión.", funcionesAsociadas := ["puedeOponerCompensacionCreditoCodeudorArt1536"] }
  , { unidadId := "art-1537", categoria := .regla_determinista, resumen := "Solidaridad en el precio por pérdida culpable pero responsabilidad exclusiva en perjuicios.", funcionesAsociadas := ["codeudoresRespondenSolidariamentePorPerjuiciosArt1537"] }
  , { unidadId := "art-1538", categoria := .regla_determinista, resumen := "Subrogación limitada por cuotas y reparto del codeudor insolvente entre todos.", funcionesAsociadas := ["participaEnRepartoCuotaInsolventeArt1538"] }
  , { unidadId := "art-1539", categoria := .regla_determinista, resumen := "Responsabilidad individual de cada heredero del deudor solidario según su cuota.", funcionesAsociadas := ["cuotaDeudaHerederoDeudorSolidarioArt1539"] }
  , { unidadId := "art-1540", categoria := .definicion, resumen := "Definición de obligación divisible o indivisible según división física, intelectual o cuota.", funcionesAsociadas := ["DivisibilidadObligacionArt1540", "clasificarDivisibilidadArt1540"] }
  , { unidadId := "art-1541", categoria := .regla_determinista, resumen := "Distinción conceptual: la solidaridad no torna indivisible a la obligación.", funcionesAsociadas := ["solidaridadHaceIndivisibleArt1541"] }
  , { unidadId := "art-1542", categoria := .regla_derrotable, resumen := "Regla de prorrata en divisibles no solidarias y seis excepciones legales taxativas.", funcionesAsociadas := ["obligacionDivisibleExigeCuotaUnicamenteArt1542"] }
  , { unidadId := "art-1543", categoria := .regla_determinista, resumen := "Exigibilidad y cumplimiento íntegro de obligación indivisible aun sin solidaridad.", funcionesAsociadas := ["coobligadoIndivisibleDebeTotalArt1543"] }
  , { unidadId := "art-1544", categoria := .regla_determinista, resumen := "Transmisión hereditaria del deber y derecho al cumplimiento total en indivisibles.", funcionesAsociadas := ["herederoObligacionIndivisibleCumpleTodoArt1544"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b14_donatario_gratuito_sin_saneamiento_art1438 :
    ∀ (p : Bool), donatarioGratuitoTieneSaneamientoArt1438 p = false := by
  intro p
  rfl

theorem thm_cc_b14_tope_responsabilidad_donatario_art1437 :
    ∀ (v d : CentavosUSD),
      (topeResponsabilidadDonatarioArt1437 v d).valor ≤ v.valor := by
  intro v d
  unfold topeResponsabilidadDonatarioArt1437
  exact Nat.min_le_left _ _

theorem thm_cc_b14_error_derecho_no_vicia_art1468 :
    ∀ (e : Bool), errorDeDerechoViciaConsentimientoArt1468 e = false := by
  intro e
  rfl

theorem thm_cc_b14_condicion_15_anios_sin_muerte_caduca_art1498 :
    ∀ (a : Anios),
      a.valor ≥ 15 → condicionCaducadaPorTranscursoArt1498 a false = true := by
  intro a ha
  unfold condicionCaducadaPorTranscursoArt1498 caducidadCondicionAniosArt1498
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact ha

theorem thm_cc_b14_temor_reverencial_no_vicia_art1472 :
    ∀ (i m : Bool), fuerzaViciaConsentimientoArt1472 i m true = false := by
  intro i m
  rfl

theorem thm_cc_b14_clausula_renuncia_nulidad_no_sanea_art1485 :
    ∀ (r : Bool), clausulaRenunciaNulidadSaneaActoArt1485 r = false := by
  intro r
  rfl

theorem thm_cc_b14_solidaridad_no_otorga_beneficio_division_art1530 :
    ∀ (s : Bool), codeudorSolidarioTieneBeneficioDivisionArt1530 s = false := by
  intro s
  rfl

theorem thm_cc_b14_solidaridad_no_hace_indivisible_art1541 :
    ∀ (s : Bool), solidaridadHaceIndivisibleArt1541 s = false := by
  intro s
  rfl

theorem thm_cc_b14_indivisible_obliga_total_sin_solidaridad_art1543 :
    ∀ (s : Bool), coobligadoIndivisibleDebeTotalArt1543 true s = true := by
  intro s
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    donatarioUniversalRespondeDeudaArt1434 true false = true ∧
    acreedorConservaAccionContraDonanteArt1435 false = true ∧
    gravamenDeudasSingularValidoArt1436 true = true ∧
    topeResponsabilidadDonatarioArt1437 ⟨1000⟩ ⟨1500⟩ = ⟨1000⟩ ∧
    donatarioGratuitoTieneSaneamientoArt1438 true = false ∧
    donacionOnerosaDaSaneamientoArt1439 true = true ∧
    reintegroGravamenesTieneBeneficioCompetenciaArt1439 true = false ∧
    donacionResolublePorNacimientoHijosArt1440 false = false ∧
    donatarioMoraConsideradoMalaFeArt1442 true false = true ∧
    accionRescisoriaModoEnPlazoArt1443 ⟨3⟩ = true ∧
    accionRescisoriaModoEnPlazoArt1443 ⟨4⟩ = true ∧
    accionRescisoriaModoEnPlazoArt1443 ⟨5⟩ = false ∧
    donacionRevocablePorIngratitudArt1444 true = true ∧
    restitucionIngratitudMalaFeDesdeHechoArt1445 true = true ∧
    accionRevocatoriaIngratitudVigenteArt1446 ⟨3⟩ false false false = true ∧
    accionRevocatoriaIngratitudVigenteArt1446 ⟨4⟩ false false false = true ∧
    accionRevocatoriaIngratitudVigenteArt1446 ⟨5⟩ false false false = false ∧
    familiarPuedeEjercerRevocatoriaPorImpedidoArt1447 true true true ⟨3⟩ = true ∧
    familiarPuedeEjercerRevocatoriaPorImpedidoArt1447 true true true ⟨4⟩ = true ∧
    familiarPuedeEjercerRevocatoriaPorImpedidoArt1447 true true true ⟨5⟩ = false ∧
    daAccionContraTerceroPoseedorArt1448 false true false = true ∧
    esDonacionRemuneratoriaArt1449 true true true = true ∧
    excesoDonacionRemuneratoriaArt1450 ⟨1000⟩ ⟨600⟩ = ⟨400⟩ ∧
    remuneratorioEvictoCobraServiciosArt1451 true false = true := by
  decide

example :
    esFuenteValidaObligacionArt1453 .contratoOConvencion = true ∧
    prestacionContractualValidaArt1454 .dar true = true ∧
    clasificarBilateralidadContratoArt1455 true = .bilateral ∧
    clasificarUtilidadContratoArt1456 false = .gratuitoOBeneficencia ∧
    clasificarEquivalenciaContratoArt1457 true = .aleatorio ∧
    clasificarDependenciaContratoArt1458 false = .accesorio ∧
    contratoPerfeccionadoArt1459 .solemne false true true = true ∧
    requiereClausulaEspecialArt1460 .accidental = true ∧
    requiereClausulaEspecialArt1460 .naturaleza = false ∧
    personaEsLegalmenteCapazArt1462 false = true ∧
    actoRepresentanteObligaRepresentadoArt1464 true = true ∧
    estipulacionTerceroIrrevocableArt1465 true = true ∧
    terceroObligadoPorPromesaAjenaArt1466 false = false ∧
    esVicioTipicoConsentimientoArt1467 .dolo = true ∧
    errorDeDerechoViciaConsentimientoArt1468 true = false ∧
    errorEsencialViciaConsentimientoArt1469 true false = true ∧
    errorCalidadViciaConsentimientoArt1470 false true = true ∧
    errorEnPersonaViciaArt1471 false = false ∧
    fuerzaViciaConsentimientoArt1472 true true false = true ∧
    fuerzaEjercidaPorTerceroViciaArt1473 true false = true ∧
    doloViciaConsentimientoArt1474 true true = true ∧
    doloSePresumeArt1475 false = false ∧
    objetoDeclaracionAdmisibleArt1476 true false = true ∧
    objetoCumpleRequisitosArt1477 true true true true = true ∧
    tieneObjetoIlicitoPorDerechoPublicoArt1478 true = true ∧
    pactoSucesionFuturaValidoArt1479 true false = false ∧
    enajenacionTieneObjetoIlicitoArt1480 false false true false = true ∧
    condonacionDoloValidaArt1481 true true = false ∧
    contratoProhibidoTieneObjetoIlicitoArt1482 true false false = true ∧
    obligacionTieneCausaValidaArt1483 false true true = true ∧
    puedeRepetirsePagoPorCausaOObjetoIlicitoArt1484 true = false ∧
    clausulaRenunciaNulidadSaneaActoArt1485 true = false := by
  decide

example :
    pagoObligacionRetenibleArt1486 .naturalPrescrita true true = true ∧
    sentenciaRechazoExtingueObligacionNaturalArt1487 true = false ∧
    caucionTerceroPorObligacionNaturalValidaArt1488 true = true ∧
    esObligacionCondicionalArt1489 .acontecimientoFuturoIncierto = true ∧
    esObligacionCondicionalArt1489 .hechoPasadoOPresente = false ∧
    condicionCumplidaPorOcurrenciaArt1490 .negativa false = true ∧
    condicionPositivaPosibleArt1491 true true true = true ∧
    condicionNegativaViciaDisposicionArt1492 true = true ∧
    clasificarOrigenCondicionArt1493 true true = .mixta ∧
    condicionPotestativaValidaArt1494 true true = false ∧
    derechoAdquiridoPendienteCondicionArt1495 .suspensiva = false ∧
    efectoCondicionImposibleOIlicitaArt1496 .resolutoria = .porNoEscrita ∧
    condicionMixtaSeTienePorCumplidaArt1497 false true = true ∧
    condicionCaducadaPorTranscursoArt1498 ⟨14⟩ false = false ∧
    condicionCaducadaPorTranscursoArt1498 ⟨15⟩ false = true ∧
    condicionCaducadaPorTranscursoArt1498 ⟨16⟩ false = true ∧
    condicionCaducadaPorTranscursoArt1498 ⟨20⟩ true = false ∧
    condicionCumplidaRacionalmenteArt1499 true true = false ∧
    condicionCumplidaLiteralmenteArt1500 true = true ∧
    exigibleObligacionCondicionalArt1501 false = false ∧
    acreedorTieneOpcionRescisionOPerjuiciosArt1502 true = true ∧
    debeRestituirsePorResolutoriaArt1503 true true = false ∧
    seDebenFrutosIntermediosResolutoriaArt1504 false = false ∧
    contratanteCumplidorPuedeResolverOExigirArt1505 true true = true ∧
    cabeReivindicarMuebleContraTerceroArt1506 true = false ∧
    resolubleEnajenacionInmuebleCondicionalArt1507 true = true ∧
    derechoCondicionalSeTransmiteAHerederosArt1508 false = true := by
  decide

example :
    juezPuedeSenalarPlazoArt1510 .tacito false true = true ∧
    pagoAnticipadoAlPlazoRepetibleArt1511 false = false ∧
    plazoCaducadoExigibleAnticipadamenteArt1512 false true false = true ∧
    deudorPuedeRenunciarPlazoArt1513 false false false = true ∧
    esObligacionAlternativaValidaArt1515 (.alternativa 1) = false ∧
    esObligacionAlternativaValidaArt1515 (.alternativa 2) = true ∧
    esObligacionAlternativaValidaArt1515 (.alternativa 3) = true ∧
    pagoAlternativoValidoArt1516 true false = true ∧
    acreedorPuedeExigirUnaDeterminadaArt1517 true = false ∧
    deudorPuedeEnajenarUnaAlternativaArt1518 true true = true ∧
    obligacionConcentradaEnUnicaRestanteArt1519 0 = false ∧
    obligacionConcentradaEnUnicaRestanteArt1519 1 = true ∧
    obligacionConcentradaEnUnicaRestanteArt1519 2 = false ∧
    extinguidaPorPerecimientoTotalArt1520 true true = true ∧
    acreedorPuedeDemandarlaArt1521 .cosaDirectamenteDebida = true ∧
    acreedorPuedeDemandarlaArt1521 .cosaFacultativaDePago = false ∧
    facultativaExtinguidaSinDerechoSustitutoArt1522 true true true = true ∧
    presuncionAlternativaEnCasoDudaArt1523 true = true ∧
    esObligacionDeGeneroArt1524 true true = true ∧
    entregaGeneroCumpleArt1525 .inferior = false ∧
    entregaGeneroCumpleArt1525 .mediana = true ∧
    generoExtinguidoPorPerdidaParcialArt1526 true = false ∧
    obligacionEsSolidariaArt1527 false true = true ∧
    solidaridadCompatibleConModalidadesDiversasArt1528 true = true ∧
    pagoAQualquierAcreedorExtingueArt1529 false = true ∧
    codeudorSolidarioTieneBeneficioDivisionArt1530 true = false ∧
    saldoSubsistenteSolidarioTrasPagoParcialArt1531 ⟨1000⟩ ⟨400⟩ = ⟨600⟩ ∧
    mantieneAccionSolidariaContraOtrosArt1532 false = true ∧
    renunciaSolidaridadPensionAplicaFuturosArt1533 false = false ∧
    saldoExigibleTrasCondonacionCodeudorArt1534 ⟨1000⟩ ⟨250⟩ = ⟨750⟩ ∧
    codeudoresLiberadosPorNovacionArt1535 false = true ∧
    puedeOponerCompensacionCreditoCodeudorArt1536 false = false ∧
    codeudoresRespondenSolidariamentePorPerjuiciosArt1537 true = false ∧
    participaEnRepartoCuotaInsolventeArt1538 true = true ∧
    cuotaDeudaHerederoDeudorSolidarioArt1539 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    clasificarDivisibilidadArt1540 false = .indivisible ∧
    solidaridadHaceIndivisibleArt1541 true = false ∧
    obligacionDivisibleExigeCuotaUnicamenteArt1542 false = true ∧
    coobligadoIndivisibleDebeTotalArt1543 true false = true ∧
    herederoObligacionIndivisibleCumpleTodoArt1544 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque14
