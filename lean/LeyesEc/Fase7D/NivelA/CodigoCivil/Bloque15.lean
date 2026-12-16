import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque15

Formalización granular integral de las 110 unidades del Bloque15 del
**Código Civil** (`codigo-civil`, Arts. 1545–1655, excluyendo Art. 1561 en el núcleo):
- Obligaciones indivisibles: prescripción, cumplimiento, remisión y perjuicios (Arts. 1545–1550)
- Cláusula penal: validez, exigibilidad, rebaja proporcional, divisibilidad y límite del duplo (Arts. 1551–1560)
- Efecto de las obligaciones: buena fe, grados de culpa, riesgo, mora, promesa y perjuicios (Arts. 1562–1575)
- Interpretación de los contratos (Arts. 1576–1582)
- Extinción de obligaciones: pago efectivo, imputación, consignación, subrogación, cesión de bienes y beneficio de competencia (Arts. 1583–1643; Arts. 1602 inconstitucional y 1617–1618 derogados)
- Novación y delegación (Arts. 1644–1655)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque15

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque15"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1545", "art-1546", "art-1547", "art-1548", "art-1549", "art-1550"
  , "art-1551", "art-1552", "art-1553", "art-1554", "art-1555", "art-1556"
  , "art-1557", "art-1558", "art-1559", "art-1560", "art-1562", "art-1563"
  , "art-1564", "art-1565", "art-1566", "art-1567", "art-1568", "art-1569"
  , "art-1570", "art-1571", "art-1572", "art-1573", "art-1574", "art-1575"
  , "art-1576", "art-1577", "art-1578", "art-1579", "art-1580", "art-1581"
  , "art-1582", "art-1583", "art-1584", "art-1585", "art-1586", "art-1587"
  , "art-1588", "art-1589", "art-1590", "art-1591", "art-1592", "art-1593"
  , "art-1594", "art-1595", "art-1596", "art-1597", "art-1598", "art-1599"
  , "art-1600", "art-1601", "art-1602", "art-1603", "art-1604", "art-1605"
  , "art-1606", "art-1607", "art-1608", "art-1609", "art-1610", "art-1611"
  , "art-1612", "art-1613", "art-1614", "art-1615", "art-1616", "art-1617"
  , "art-1618", "art-1619", "art-1620", "art-1621", "art-1622", "art-1623"
  , "art-1624", "art-1625", "art-1626", "art-1627", "art-1628", "art-1629"
  , "art-1630", "art-1631", "art-1632", "art-1633", "art-1634", "art-1635"
  , "art-1636", "art-1637", "art-1638", "art-1639", "art-1640", "art-1641"
  , "art-1642", "art-1643", "art-1644", "art-1645", "art-1646", "art-1647"
  , "art-1648", "art-1649", "art-1650", "art-1651", "art-1652", "art-1653"
  , "art-1654", "art-1655"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure ClausulaPenalDefinicionArt1551 where
  aseguraObligacionPrincipal : Bool
  prestacionDarOHacer : Bool
  condicionIncumplimientoORetardo : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionPenaArt1560 where
  | cantidadDeterminada
  | mutuo
  | valorInapreciableOIndeterminado
  deriving DecidableEq, Repr, BEq

inductive GradoCulpaContractualArt1563 where
  | lata
  | leve
  | levisima
  deriving DecidableEq, Repr, BEq

inductive BeneficioContratoArt1563 where
  | soloAcreedor
  | reciproco
  | soloDeudor
  deriving DecidableEq, Repr, BEq

inductive ModoExtincionObligacionArt1583 where
  | convencionCapaces
  | solucionOPagoEfectivo
  | novacion
  | transaccion
  | remision
  | compensacion
  | confusion
  | perdidaCosaDebida
  | nulidadORescision
  | condicionResolutoria
  | prescripcion
  deriving DecidableEq, Repr, BEq

structure PagoEfectivoArt1584 where
  prestacionLoQueSeDebe : Bool
  deriving DecidableEq, Repr, BEq

inductive RepresentanteLegitimoPagoArt1595 where
  | tutorOCurador
  | albaceaConEncargoOTenencia
  | padreDeFamilia
  | recaudadorFiscalOEntidadPublica
  | autorizadoPorLeyODecretoJudicial
  deriving DecidableEq, Repr, BEq

inductive FormaDiputacionCobroArt1596 where
  | poderGeneralLibreAdmin
  | poderEspecialNegocio
  | simpleMandatoComunicado
  deriving DecidableEq, Repr, BEq

structure ConsignacionDefinicionArt1615 where
  repugnanciaONoComparecenciaAcreedor : Bool
  formalidadesLegales : Bool
  depositoEnTercero : Bool
  deriving DecidableEq, Repr, BEq

inductive FuenteSubrogacionArt1624Art1625 where
  | ministerioDeLaLey
  | convencionConAcreedor
  deriving DecidableEq, Repr, BEq

inductive CausalSubrogacionLegalArt1626 where
  | acreedorPagaMejorDerecho
  | compradorInmuebleHipotecado
  | obligadoSolidarioOSubsidiario
  | herederoBeneficiarioConDineroPropio
  | terceroConConsentimientoDeudor
  | prestamistaEscrituraPublicaPrestamoYPago
  deriving DecidableEq, Repr, BEq

structure CesionBienesDefinicionArt1630 where
  abandonoVoluntarioTodosBienes : Bool
  porAccidentesInevitables : Bool
  incapacidadPagarDeudas : Bool
  deriving DecidableEq, Repr, BEq

inductive CategoriaInembargableArt1634 where
  | sueldoORemuneracion
  | lechoYRopaNecesaria
  | librosProfesionHasta800
  | instrumentosEnsenanzaHasta800
  | uniformesMilitares
  | utensiliosArtesanoOCampo
  | alimentosYCombustibleUnMes
  | propiedadFiduciaria
  | derechosPersonalesUsoHabitacion
  | raizDonadoOLegadoInembargable
  | patrimonioFamiliar
  | declaradosPorLeyEspecial
  deriving DecidableEq, Repr, BEq

structure BeneficioCompetenciaArt1641 where
  dejaModestaSubsistencia : Bool
  conCargoDevolucionSiMejora : Bool
  deriving DecidableEq, Repr, BEq

inductive CategoriaDeudorBeneficioCompetenciaArt1642 where
  | descendienteOAscendiente
  | conyuge
  | hermano
  | consocioAccionSocietaria
  | donantePorDonacionPrometida
  | cedenteBuenaFeBienesPosteriores
  deriving DecidableEq, Repr, BEq

structure NovacionDefinicionArt1644 where
  nuevaObligacionSustituyeAnterior : Bool
  anteriorQuedaExtinguida : Bool
  deriving DecidableEq, Repr, BEq

inductive ModoNovacionArt1647 where
  | nuevaObligacionMismasPartes
  | nuevoAcreedorLiberaPrimero
  | nuevoDeudorLiberaAntiguo (conConsentimientoAntiguo : Bool)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 1545 CC: la prescripción interrumpida respecto de uno de los deudores de obligación
    indivisible queda interrumpida respecto de todos los demás. -/
def prescripcionInterrumpidaOtrosDeudoresArt1545 (interrumpidaRespectoUno : Bool) : Bool :=
  interrumpidaRespectoUno

/-- Art. 1546 CC: el deudor demandado de obligación indivisible puede pedir plazo para entenderse
    con los demás, salvo que solo él pueda cumplirla (caso en que responde por el total con acción
    de indemnización contra los demás). -/
def puedePedirPlazoEntenderseCodeudoresArt1546 (soloElPuedeCumplir : Bool) : Bool :=
  !soloElPuedeCumplir

/-- Art. 1547 CC: el cumplimiento de la obligación indivisible por cualquiera de los obligados la
    extingue respecto de todos. -/
def obligacionIndivisibleExtinguidaParaTodosArt1547 (cumplidaPorUnObligado : Bool) : Bool :=
  cumplidaPorUnObligado

/-- Art. 1548 CC: ningún coacreedor de obligación indivisible puede remitir o recibir el precio sin
    consentimiento de los otros; si lo hace, los coacreedores pueden demandar la cosa abonando su cuota. -/
def remisionCoacreedorIndivisibleEficazContraOtrosArt1548 (consentimientoOtrosCoacreedores : Bool) : Bool :=
  consentimientoOtrosCoacreedores

/-- Art. 1549 CC: la acción de perjuicios por incumplimiento o retardo de obligación indivisible es
    divisible por cuotas, salvo imposibilidad por hecho o culpa de un solo deudor. -/
def deudorIndivisibleRespondeTodosPerjuiciosArt1549 (imposiblePorHechoOCulpaPropia : Bool) : Bool :=
  imposiblePorHechoOCulpaPropia

/-- Art. 1550 CC: si de dos codeudores de hecho en común uno está pronto a cumplir y el otro rehúsa
    o retarda, solo este último responde de los perjuicios al acreedor. -/
def responsablePerjuiciosHechoComunArt1550 (listoParaCumplir rehusaORetarda : Bool) : Bool :=
  !listoParaCumplir && rehusaORetarda

/-- Art. 1552 CC: nulidad principal acarrea la de cláusula penal (no a la inversa), salvo promesa
    por otro o estipulación a favor de tercero. -/
def clausulaPenalSubsisteArt1552
    (obligacionPrincipalValida promesaPorTercero estipulacionAFavorTercero : Bool) : Bool :=
  obligacionPrincipalValida || promesaPorTercero || estipulacionAFavorTercero

/-- Art. 1553 CC: antes de mora solo procede obligación principal; en mora procede elegir una de las
    dos, o ambas si la pena es por simple retardo o sin extinción de la principal. -/
def puedeAcumularPrincipalYPenaArt1553
    (deudorEnMora penaPorSimpleRetardo pactoNoExtinguePrincipal : Bool) : Bool :=
  deudorEnMora && (penaPorSimpleRetardo || pactoNoExtinguePrincipal)

/-- Art. 1554 CC: en obligación positiva incurre en pena al constituirse en mora; en obligación
    negativa, desde que ejecuta el hecho vedado. -/
def incurreEnPenaArt1554 (esObligacionPositiva deudorEnMora ejecutoHechoProhibido : Bool) : Bool :=
  if esObligacionPositiva then deudorEnMora else ejecutoHechoProhibido

/-- Art. 1555 CC: rebaja proporcional de la pena cuando el acreedor acepta cumplimiento parcial. -/
def penaRebajadaProporcionalArt1555
    (penaTotalCentavos : CentavosUSD) (porcentajeIncumplidoBps : PuntosBase)
    (aceptoPagoParcial : Bool) : CentavosUSD :=
  if aceptoPagoParcial then ⟨aplicarPuntosBase penaTotalCentavos.valor porcentajeIncumplidoBps⟩
  else penaTotalCentavos

/-- Art. 1556 CC: en cosa divisible la pena se divide a prorrata entre herederos, salvo pacto expreso
    contra pago parcial o cosa indivisible, donde cabe exigir el total al infractor. -/
def puedeExigirTodaPenaAHerederoInfractorArt1556
    (esCosaIndivisible pactoExpresoNoPagoParcial : Bool) : Bool :=
  esCosaIndivisible || pactoExpresoNoPagoParcial

/-- Art. 1557 CC: si la pena está asegurada con hipoteca, puede perseguirse ésta por toda la pena. -/
def hipotecaPerseguiblePorTodaPenaArt1557 (penaAseguradaConHipoteca : Bool) : Bool :=
  penaAseguradaConHipoteca

/-- Art. 1558 CC: la pena pactada es exigible sin que el deudor pueda alegar falta de perjuicio o
    beneficio para el acreedor. -/
def penaExigiblePeseAusenciaPerjuicioArt1558 (penaEstipulada incumplimientoConfigurado : Bool) : Bool :=
  penaEstipulada && incumplimientoConfigurado

/-- Art. 1559 CC: no puede pedirse a un tiempo pena e indemnización ordinaria de perjuicios, salvo
    estipulación expresa. -/
def puedeAcumularPenaEIndemnizacionArt1559 (estipulacionExpresaAcumulacion : Bool) : Bool :=
  estipulacionExpresaAcumulacion

/-- Art. 1560 CC: en pacto principal de cantidad determinada y pena determinada, se rebaja el exceso
    sobre el duplo (`2x`) de la obligación principal; en mutuo, sobre el interés máximo permitido. -/
def factorDuploClausulaPenalArt1560 : Nat := 2

def penaMaximaPactoPrincipalArt1560 (obligacionPrincipal : CentavosUSD) : CentavosUSD :=
  ⟨obligacionPrincipal.valor * factorDuploClausulaPenalArt1560⟩

def penaDentroDeLimiteArt1560
    (tipo : TipoObligacionPenaArt1560) (obligacionPrincipal penaEstipulada interesMaximoMutuo : CentavosUSD)
    (moderadaPrudentementePorJuez : Bool) : Bool :=
  match tipo with
  | .cantidadDeterminada => decide (penaEstipulada.valor ≤ (penaMaximaPactoPrincipalArt1560 obligacionPrincipal).valor)
  | .mutuo => decide (penaEstipulada.valor ≤ interesMaximoMutuo.valor)
  | .valorInapreciableOIndeterminado => moderadaPrudentementePorJuez

/-- Art. 1563 CC: graduación de culpa según utilidad del contrato y responsabilidad por caso fortuito. -/
def gradoCulpaExigibleArt1563 (b : BeneficioContratoArt1563) : GradoCulpaContractualArt1563 :=
  match b with
  | .soloAcreedor => .lata
  | .reciproco => .leve
  | .soloDeudor => .levisima

def responsableCasoFortuitoArt1563
    (deudorEnMora danariaIgualEnPoderAcreedor casoFortuitoPorCulpaDeudor : Bool) : Bool :=
  casoFortuitoPorCulpaDeudor || (deudorEnMora && !danariaIgualEnPoderAcreedor)

/-- Art. 1564 CC: obligación de dar comprende entregar y, en cuerpo cierto, conservar hasta entrega
    so pena de perjuicios salvo mora de recibir del acreedor. -/
def debeConservarCuerpoCiertoArt1564 (esCuerpoCierto acreedorEnMoraRecibir : Bool) : Bool :=
  esCuerpoCierto && !acreedorEnMoraRecibir

/-- Art. 1566 CC: riesgo del cuerpo cierto es del acreedor, salvo mora del deudor o compromiso de
    entregar la misma cosa a dos o más personas por obligaciones distintas. -/
def riesgoCuerpoCiertoEsDelDeudorArt1566
    (deudorEnMora comprometidoConDosOMasPersonas : Bool) : Bool :=
  deudorEnMora || comprometidoConDosOMasPersonas

/-- Art. 1567 CC: supuestos de constitución en mora del deudor. -/
def deudorEnMoraArt1567
    (vencioTerminoEstipulado leyExigeRequerimientoEsp plazoEsencialVencido reconvenidoJudicialmente : Bool) : Bool :=
  (vencioTerminoEstipulado && !leyExigeRequerimientoEsp) ||
  plazoEsencialVencido ||
  reconvenidoJudicialmente

/-- Art. 1568 CC: en contratos bilaterales ninguno está en mora mientras el otro no cumpla o se allane. -/
def contratanteBilateralEnMoraArt1568
    (contraparteCumplioOSeAllano incumplioPropioDeber : Bool) : Bool :=
  contraparteCumplioOSeAllano && incumplioPropioDeber

/-- Art. 1569 CC: mora en obligación de hacer habilita ejecución por tercero a expensas del deudor o
    indemnización de perjuicios de la infracción, más indemnización moratoria. -/
def opcionesAcreedorMoraHacerArt1569 (deudorEnMora : Bool) : Bool :=
  deudorEnMora

/-- Art. 1570 CC: validez obligatoria de la promesa de celebrar contrato (4 requisitos copulativos). -/
def promesaContratoValidaArt1570
    (constaEscrito requiereEscrituraPublica constaEscrituraPublica
     contratoPrometidoEficaz fijaPlazoOCondicionEpoca suficientementeEspecificado : Bool) : Bool :=
  constaEscrito &&
  (!requiereEscrituraPublica || constaEscrituraPublica) &&
  contratoPrometidoEficaz &&
  fijaPlazoOCondicionEpoca &&
  suficientementeEspecificado

/-- Art. 1571 CC: contravención de obligación de no hacer: destrucción si posible y necesaria y el
    deudor no presta otros medios cumplidos; en otro caso indemnización de perjuicios. -/
def procedeDestruccionForzadaNoHacerArt1571
    (puedeDeshacerse destruccionNecesariaParaObjeto deudorOfreceOtrosMediosIdoneos : Bool) : Bool :=
  puedeDeshacerse && destruccionNecesariaParaObjeto && !deudorOfreceOtrosMediosIdoneos

/-- Art. 1572 CC: indemnización comprende daño emergente y lucro cesante, salvo restricción legal al
    daño emergente o régimen especial de daño moral. -/
def incluyeLucroCesanteArt1572 (leyLimitaADanoEmergente : Bool) : Bool :=
  !leyLimitaADanoEmergente

/-- Art. 1573 CC: devengo de indemnización desde mora (positiva) o contravención (negativa). -/
def seDebeIndemnizacionDesdeArt1573 (esObligacionNoHacer contravencion deudorEnMora : Bool) : Bool :=
  if esObligacionNoHacer then contravencion else deudorEnMora

/-- Art. 1574 CC: sin dolo solo perjuicios previsibles; con dolo, inmediatos y directos; no procede
    indemnización si mora proviene de fuerza mayor o caso fortuito, salvo pacto. -/
def respondePerjuiciosImprevistosDirectosArt1574
    (huboDolo moraPorFuerzaMayor pactoContrario : Bool) : Bool :=
  (!moraPorFuerzaMayor || pactoContrario) && huboDolo

/-- Art. 1575 CC: mora en dinero: interés convencional (> legal) o legal, sin probar perjuicios si solo
    cobra intereses; intereses atrasados (y rentas/cánones/pensiones) no producen interés. -/
def interesMoratorioDineroBpsArt1575
    (interesConvencionalBps interesLegalBps : PuntosBase) (pactoInteresSuperior : Bool) : PuntosBase :=
  if pactoInteresSuperior && interesConvencionalBps.valor > interesLegalBps.valor then
    interesConvencionalBps
  else interesLegalBps

def anatocismoPermitidoArt1575 : Bool := false

/-- Art. 1576 CC: intención claramente conocida prevalece sobre literalidad. -/
def prevaleceIntencionSobreLiteralArt1576 (intencionClaramenteConocida : Bool) : Bool :=
  intencionClaramenteConocida

/-- Art. 1577 CC: términos generales solo aplican a la materia contratada. -/
def aplicableAMateriaContratadaArt1577 (perteneceAMateriaContratada : Bool) : Bool :=
  perteneceAMateriaContratada

/-- Art. 1578 CC: preferencia del sentido con efecto jurídico útil frente al ineficaz. -/
def preferirSentidoConEfectoArt1578 (sentidoProduceEfecto : Bool) : Bool :=
  sentidoProduceEfecto

/-- Art. 1579 CC: interpretación acorde a naturaleza del contrato salvo voluntad contraria; presunción
    de cláusulas de uso común. -/
def clausulaUsoComunPresumidaArt1579 (voluntadContrariaExpresa : Bool) : Bool :=
  !voluntadContrariaExpresa

/-- Art. 1580 CC: interpretación sistemática por contexto, contratos conexos y aplicación práctica. -/
def interpretacionSistematicaAplicaArt1580
    (mismoContrato otroContratoMismasPartesYMateria aplicacionPracticaBilateral : Bool) : Bool :=
  mismoContrato || otroContratoMismasPartesYMateria || aplicacionPracticaBilateral

/-- Art. 1581 CC: ejemplo expreso no restringe la extensión natural de la convención. -/
def reglaEjemploRestringeExtensionArt1581 : Bool := false

/-- Art. 1582 CC: regla residual: cláusula ambigua a favor del deudor, salvo ambigüedad dictada por
    una parte por falta de explicación debida (*contra proferentem*). -/
def clausulaAmbiguaAFavorDeudorArt1582
    (reglasPrecedentesAplican dictadaPorParteSinExplicacionDebida : Bool) : Bool :=
  !reglasPrecedentesAplican && !dictadaPorParteSinExplicacionDebida

/-- Art. 1585 CC: el acreedor no está obligado a recibir cosa distinta aunque sea de igual o mayor valor,
    salvo norma especial. -/
def acreedorObligadoRecibirOtraCosaArt1585
    (conformeTenorObligacion disposicionLegalEspecial : Bool) : Bool :=
  conformeTenorObligacion || disposicionLegalEspecial

/-- Art. 1586 CC: carta de pago de `3` períodos determinados y consecutivos presume pagos anteriores
    entre los mismos acreedor y deudor. -/
def periodosPresuncionPagoArt1586 : Nat := 3

def presumePagosAnterioresArt1586 (periodosConsecutivos : Nat) (mismasPartes : Bool) : Bool :=
  mismasPartes && decide (periodosConsecutivos ≥ periodosPresuncionPagoArt1586)

/-- Art. 1587 CC: gastos del pago a cargo del deudor salvo estipulación u orden judicial sobre costas. -/
def gastosPagoCargoDeudorArt1587 (estipulacionContraria ordenJudicialCostasDistinta : Bool) : Bool :=
  !estipulacionContraria && !ordenJudicialCostasDistinta

/-- Art. 1588 CC: cualquier tercero puede pagar salvo obligación de hacer personalísima contra la
    voluntad del acreedor. -/
def terceroPuedePagarArt1588
    (esObligacionHacerConsiderandoAptitudDeudor voluntadAcreedor : Bool) : Bool :=
  !(esObligacionHacerConsiderandoAptitudDeudor && !voluntadAcreedor)

/-- Art. 1589 CC: quien paga sin conocimiento del deudor tiene acción de reembolso, sin subrogación legal. -/
def terceroSinConocimientoTieneReembolsoYSubrogacionArt1589 : Bool × Bool :=
  (true, false)

/-- Art. 1590 CC: quien paga contra voluntad del deudor carece de reembolso salvo cesión voluntaria. -/
def terceroContraVoluntadTieneReembolsoArt1590 (cesionVoluntariaDelAcreedor : Bool) : Bool :=
  cesionVoluntariaDelAcreedor

/-- Art. 1591 CC: validez del pago traslativo de propiedad (dueño/consentimiento + facultad de enajenar,
    o cosa fungible consumida de buena fe por el acreedor). -/
def pagoTraslativoPropiedadValidoArt1591
    (duenoOConsentimiento facultadEnajenar esFungibleConsumidaBuenaFe : Bool) : Bool :=
  (duenoOConsentimiento && facultadEnajenar) || esFungibleConsumidaBuenaFe

/-- Art. 1592 CC: pago válido si se hace al acreedor/sucesor, autorizado por ley/juez, diputado al
    cobro, o poseedor del crédito pagado de buena fe. -/
def pagoAReceptorValidoArt1592
    (esAcreedorOSucesor autorizadoLeyOJuez diputadoPorAcreedor poseedorCreditoBuenaFe : Bool) : Bool :=
  esAcreedorOSucesor || autorizadoLeyOJuez || diputadoPorAcreedor || poseedorCreditoBuenaFe

/-- Art. 1593 CC: convalidación retroactiva por ratificación o sucesión en el crédito. -/
def pagoIncompetenteConvalidadoArt1593
    (ratificadoPorAcreedorCapaz receptorSucedeEnCredito : Bool) : Bool :=
  ratificadoPorAcreedorCapaz || receptorSucedeEnCredito

/-- Art. 1594 CC: nulidad del pago al acreedor por incapacidad de administrar (salvo provecho), embargo
    o retención judicial, o fraude en concurso. -/
def pagoAlAcreedorEsNuloArt1594
    (sinAdminBienes provechoJustificado deudaEmbargadaORetenida fraudeConcursoAcreedores : Bool) : Bool :=
  (sinAdminBienes && !provechoJustificado) || deudaEmbargadaORetenida || fraudeConcursoAcreedores

/-- Art. 1597 CC: el diputado para el cobro puede recibir válidamente aunque no tenga capacidad de
    administrar sus propios bienes. -/
def diputadoIncapazPuedeCobrarArt1597 (encargadoPorAcreedor : Bool) : Bool :=
  encargadoPorAcreedor

/-- Art. 1598 CC: el poder judicial para demandar no faculta por sí solo para recibir el pago. -/
def poderDemandanteFacultaCobroArt1598 (facultadExpresaCobro : Bool) : Bool :=
  facultadExpresaCobro

/-- Art. 1599 CC: la facultad de recibir no se transmite a herederos del diputado salvo pacto expreso. -/
def diputacionTransmisibleHerederosArt1599 (expresadoPorAcreedor : Bool) : Bool :=
  expresadoPorAcreedor

/-- Art. 1600 CC: diputado designado por ambos contratantes requiere autorización judicial para revocarse. -/
def revocacionDiputadoBilateralValidaArt1600
    (autorizacionJudicial deudorTieneInteresOponerse : Bool) : Bool :=
  autorizacionJudicial && !deudorTieneInteresOponerse

/-- Art. 1601 CC: estipulación alternativa a acreedor o tercero permite pagar a cualquiera salvo demanda
    previa o justo motivo probado. -/
def pagoATerceroDesignadoValidoArt1601
    (prohibidoPorAcreedor acreedorDemandoAntes acreedorPruebaJustoMotivo : Bool) : Bool :=
  !prohibidoPorAcreedor || (!acreedorDemandoAntes && !acreedorPruebaJustoMotivo)

/-- Art. 1603 CC: el pago debe hacerse en el lugar designado por la convención. -/
def lugarPagoConvencionalValidoArt1603 (coincideConLugarPactado : Bool) : Bool :=
  coincideConLugarPactado

/-- Art. 1604 CC: lugar supletorio: donde existía el cuerpo cierto al constituirse o domicilio del deudor. -/
def lugarPagoSupletorioValidoArt1604
    (esCuerpoCierto enLugarExistenciaInicial enDomicilioDeudor : Bool) : Bool :=
  if esCuerpoCierto then enLugarExistenciaInicial else enDomicilioDeudor

/-- Art. 1605 CC: cambio de domicilio no altera el lugar del pago salvo acuerdo de partes. -/
def mantieneLugarPagoOriginalArt1605 (acuerdoPartesModificar : Bool) : Bool :=
  !acuerdoPartesModificar

/-- Art. 1606 CC: deterioro de cuerpo cierto: acreedor recibe si no hay culpa/mora del deudor (con cesión
    de acción contra tercero); si hay culpa o mora sin caso fortuito equivalente, cabe rescisión o
    indemnización. -/
def acreedorPuedePedirRescisionPorDeterioroArt1606
    (deterioroPorCulpaDeudor deterioroEnMoraSinFortuitoEquivalente deterioroDeImportancia : Bool) : Bool :=
  (deterioroPorCulpaDeudor || deterioroEnMoraSinFortuitoEquivalente) && deterioroDeImportancia

/-- Art. 1607 CC: pago íntegro (no fraccionado) salvo convención contraria o ley especial. -/
def acreedorPuedeRechazarPagoParcialArt1607 (convencionContraria leyEspecialPermite : Bool) : Bool :=
  !convencionContraria && !leyEspecialPermite

/-- Art. 1608 CC: juez puede ordenar pago provisional de la cantidad no disputada. -/
def ordenPagoNoDisputadaProcedeArt1608 (controversiaSobreMontoOAccesorios existeMontoNoDisputado : Bool) : Bool :=
  controversiaSobreMontoOAccesorios && existeMontoNoDisputado

/-- Art. 1609 CC: obligación a plazos se presume dividida en partes iguales salvo pacto de cuotas. -/
def cuotasIgualesAPlazosArt1609 (cuotaDeterminadaEnContrato : Bool) : Bool :=
  !cuotaDeterminadaEnContrato

/-- Art. 1610 CC: deudas distintas (o anualidades de renta/pensión) pueden pagarse separadamente. -/
def puedePagarDeudaSeparadamenteArt1610 (sonDeudasDistintasOAnualidades : Bool) : Bool :=
  sonDeudasDistintasOAnualidades

/-- Art. 1611 CC: imputación primero a intereses salvo consentimiento expreso o norma monetaria; carta
    de pago del capital sin mencionar intereses los presume pagados. -/
def imputaPrimeroAInteresesArt1611
    (consentimientoImputarCapital regulacionMonetariaSegmento : Bool) : Bool :=
  !consentimientoImputarCapital && !regulacionMonetariaSegmento

/-- Art. 1612 CC: elección de imputación por deudor (no no-devengada antes de devengada sin venia). -/
def imputacionDeudorValidaArt1612
    (deudaElegidaDevengada consentimientoAcreedor : Bool) : Bool :=
  deudaElegidaDevengada || consentimientoAcreedor

/-- Art. 1613 CC: imputación legal supletoria prefiere la deuda devengada a la no devengada. -/
def prefiereDeudaDevengadaArt1613 (deudaADevengada deudaBDevengada : Bool) : Bool :=
  deudaADevengada && !deudaBDevengada

/-- Art. 1614 CC: validez del pago mediante consignación aun contra la voluntad del acreedor. -/
def pagoPorConsignacionValidoSinConsentimientoArt1614 (cumpleConsignacionLegal : Bool) : Bool :=
  cumpleConsignacionLegal

/-- Art. 1616 CC: cinco requisitos copulativos de validez de la oferta previa a la consignación. -/
def ofertaConsignacionValidaArt1616
    (oferenteCapaz dirigidaACapazORep plazoYCondicionCumplidos lugarDebido minutaCompletaAlJuez : Bool) : Bool :=
  oferenteCapaz && dirigidaACapazORep && plazoYCondicionCumplidos && lugarDebido && minutaCompletaAlJuez

/-- Art. 1619 CC: acreedor ausente sin representante exige información sumaria previa. -/
def procedeConsignacionAusenteArt1619 (informacionSumariaAusenciaYSinRep : Bool) : Bool :=
  informacionSumariaAusenciaYSinRep

/-- Art. 1620 CC: expensas de oferta y consignación válidas corren a cargo del acreedor. -/
def expensasConsignacionCargoAcreedorArt1620 (ofertaYConsignacionValidas : Bool) : Bool :=
  ofertaYConsignacionValidas

/-- Art. 1621 CC: consignación válida extingue obligación, cesa intereses y exime de riesgo al deudor. -/
def efectosConsignacionValidaArt1621 (consignacionValida : Bool) : Bool :=
  consignacionValida

/-- Art. 1622 CC: retiro de consignación permitido antes de aceptación o sentencia con cosa juzgada. -/
def puedeRetirarConsignacionUnilateralArt1622
    (aceptadaPorAcreedor sentenciaCosaJuzgadaSuficiente : Bool) : Bool :=
  !aceptadaPorAcreedor && !sentenciaCosaJuzgadaSuficiente

/-- Art. 1623 CC: retiro consentido tras extinción irrevocable crea nueva obligación y extingue codeudores,
    fiadores y garantías primitivas. -/
def retiroConsignacionExtinguidaLiberaGarantiasArt1623 (consentimientoAcreedor : Bool) : Bool :=
  consentimientoAcreedor

/-- Art. 1626 CC: procedencia de subrogación legal por el solo ministerio de la ley. -/
def subrogacionLegalProcedeArt1626 (_causal : CausalSubrogacionLegalArt1626) (requisitosCumplidos : Bool) : Bool :=
  requisitosCumplidos

/-- Art. 1627 CC: validez de la subrogación convencional. -/
def subrogacionConvencionalValidaArt1627
    (pagoPorTercero subrogacionVoluntariaEnCartaPago : Bool) : Bool :=
  pagoPorTercero && subrogacionVoluntariaEnCartaPago

/-- Art. 1628 CC: en pago parcial, el acreedor originario conserva preferencia sobre el subrogado por
    el saldo insoluto. -/
def preferenciaAcreedorSobreSubrogadoParcialArt1628 (pagoFueParcial : Bool) : Bool :=
  pagoFueParcial

/-- Art. 1629 CC: pluralidad de prestamistas subrogados concurren sin preferencia entre sí. -/
def existePreferenciaEntrePrestamistasArt1629 : Bool := false

/-- Art. 1631 CC: derecho irrenunciable del deudor a solicitar cesión de bienes admitida por el juez. -/
def solicitudCesionBienesAdmisibleArt1631 (admitidaConConocimientoCausa : Bool) : Bool :=
  admitidaConConocimientoCausa

/-- Art. 1632 CC: si algún acreedor lo exige, el deudor debe probar su inculpabilidad. -/
def deudorDebeProbarInculpabilidadArt1632 (exigidoPorAcreedor : Bool) : Bool :=
  exigidoPorAcreedor

/-- Art. 1633 CC: obligación de los acreedores de aceptar la cesión salvo cinco causales taxativas. -/
def acreedoresObligadosAceptarCesionArt1633
    (enajenoAjenoASabiendas condenadoDelitoPatrimonial obtuvieraQuitasOEsperas dilapidoBienes ocultamientoOFraude : Bool) : Bool :=
  !enajenoAjenoASabiendas && !condenadoDelitoPatrimonial && !obtuvieraQuitasOEsperas &&
  !dilapidoBienes && !ocultamientoOFraude

/-- Art. 1634 CC: inembargabilidad de bienes en cesión de bienes (tope `800` USD para libros e
    instrumentos, `1` mes de alimentos y combustible, excepción de alimentos legales en sueldos). -/
def topeLibrosEInstrumentosUSDArt1634 : DolaresUSD := ⟨800⟩
def mesesAlimentoCombustibleInembargableArt1634 : Meses := ⟨1⟩

def bienInembargableArt1634
    (cat : CategoriaInembargableArt1634) (esPorAlimentosDebidosPorLey : Bool)
    (valorUSD : DolaresUSD) (mesesProvision : Meses) (esValorAdicionalPosterior : Bool) : Bool :=
  match cat with
  | .sueldoORemuneracion => !esPorAlimentosDebidosPorLey
  | .librosProfesionHasta800 => decide (valorUSD.valor ≤ topeLibrosEInstrumentosUSDArt1634.valor)
  | .instrumentosEnsenanzaHasta800 => decide (valorUSD.valor ≤ topeLibrosEInstrumentosUSDArt1634.valor)
  | .alimentosYCombustibleUnMes => decide (mesesProvision.valor ≤ mesesAlimentoCombustibleInembargableArt1634.valor)
  | .raizDonadoOLegadoInembargable => !esValorAdicionalPosterior
  | _ => true

/-- Art. 1635 CC: efectos de la cesión: bienes adquiridos posteriormente pasan en un `50 %` (`5000` bps)
    a la masa común y `50 %` al deudor y su familia; cesión no transfiere dominio. -/
def porcentajeBienesFuturosMasaBpsArt1635 : PuntosBase := ⟨5000⟩

def distribucionBienesFuturosCesionArt1635 (bienesFuturos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  let paraMasa := aplicarPuntosBase bienesFuturos.valor porcentajeBienesFuturosMasaBpsArt1635
  (⟨paraMasa⟩, ⟨bienesFuturos.valor - paraMasa⟩)

/-- Art. 1636 CC: arrepentimiento del deudor antes de la venta pagando a sus acreedores. -/
def puedeArrepentirseCesionArt1636 (ventaIniciada pagoAAcreedores : Bool) : Bool :=
  !ventaIniciada && pagoAAcreedores

/-- Art. 1637 CC: validez de arreglos o administración dejada al deudor por mayoría de concurrentes. -/
def arregloCesionAprobadoArt1637 (consienteMayoriaConcurrentes : Bool) : Bool :=
  consienteMayoriaConcurrentes

/-- Art. 1638 CC: obligatoriedad del acuerdo mayoritario salvo privilegiados/prendarios/hipotecarios
    que se abstuvieron de votar. -/
def acuerdoMayoriaObligaAcreedorArt1638
    (citadoDebidamente esPrivilegiadoPrendarioOHipotecario seAbstuvoVotar : Bool) : Bool :=
  citadoDebidamente && !(esPrivilegiadoPrendarioOHipotecario && seAbstuvoVotar)

/-- Art. 1639 CC: la cesión no aprovecha a codeudores solidarios/subsidiarios ni a heredero puro. -/
def cesionAprovechaACodeudorOHerederoPuroArt1639 : Bool := false

/-- Art. 1640 CC: aplicabilidad de inembargabilidad del Art. 1634 al embargo en acción ejecutiva. -/
def aplicaInembargabilidadEnEjecutivoArt1640 (esEmbargoAccionEjecutiva : Bool) : Bool :=
  esEmbargoAccionEjecutiva

/-- Art. 1642 CC: obligatoriedad de conceder beneficio de competencia según categoría y ausencia de
    ofensa grave de desheredación. -/
def obligadoConcederBeneficioCompetenciaArt1642
    (cat : CategoriaDeudorBeneficioCompetenciaArt1642) (ofensaGraveDesheredacion : Bool) : Bool :=
  match cat with
  | .descendienteOAscendiente => !ofensaGraveDesheredacion
  | .conyuge => true
  | .hermano => !ofensaGraveDesheredacion
  | .consocioAccionSocietaria => !ofensaGraveDesheredacion
  | .donantePorDonacionPrometida => true
  | .cedenteBuenaFeBienesPosteriores => true

/-- Art. 1643 CC: incompatibilidad entre pedir alimentos y beneficio de competencia simultáneamente. -/
def puedePedirAlimentosYCompetenciaALaVezArt1643 : Bool := false

/-- Art. 1645 CC: facultad del procurador/mandatario para novar. -/
def mandatarioPuedeNovarArt1645
    (facultadEspecial libreAdminNegociosComitente libreAdminNegocioDeuda : Bool) : Bool :=
  facultadEspecial || libreAdminNegociosComitente || libreAdminNegocioDeuda

/-- Art. 1646 CC: validez al menos natural de obligación primitiva y contrato de novación. -/
def novacionValidaArt1646
    (obligacionPrimitivaValidaAlMenosNatural contratoNovacionValidoAlMenosNatural : Bool) : Bool :=
  obligacionPrimitivaValidaAlMenosNatural && contratoNovacionValidoAlMenosNatural

/-- Art. 1648 CC: mera diputación para pagar/percibir o subrogación no produce novación. -/
def diputacionOSubrogacionProduceNovacionArt1648 : Bool := false

/-- Art. 1649 CC: novación condicional suspensiva no opera mientras pende ni si falla/extingue antes,
    salvo pacto expreso de abolición inmediata de la primera obligación. -/
def hayNovacionCondicionalArt1649
    (condicionCumplida obligacionAntiguaSubsistiaAlCumplir pactoAbolicionInmediata : Bool) : Bool :=
  pactoAbolicionInmediata || (condicionCumplida && obligacionAntiguaSubsistiaAlCumplir)

/-- Art. 1650 CC: exigencia de animus novandi declarado o indudable; en su defecto coexisten ambas. -/
def hayAnimusNovandiArt1650 (declaracionExpresa incompatibilidadIndudable : Bool) : Bool :=
  declaracionExpresa || incompatibilidadIndudable

/-- Art. 1651 CC: sustitución de deudor solo produce novación si el acreedor expresa liberar al antiguo. -/
def sustitucionDeudorProduceNovacionArt1651 (acreedorExpresaLiberarAntiguo : Bool) : Bool :=
  acreedorExpresaLiberarAntiguo

/-- Art. 1652 CC: delegación contra voluntad del delegado no es novación sino cesión de acciones. -/
def delegacionSinVoluntadEsNovacionArt1652 (consintioDelegado : Bool) : Bool :=
  consintioDelegado

/-- Art. 1653 CC: insolvencia del nuevo deudor no da acción contra primitivo liberado salvo reserva o
    insolvencia anterior y pública o conocida. -/
def accionContraPrimitivoPorInsolvenciaNuevoArt1653
    (reservaExpresa insolvenciaAnteriorYPublicaOCirc conocidaPorPrimitivo : Bool) : Bool :=
  reservaExpresa || (insolvenciaAnteriorYPublicaOCirc && conocidaPorPrimitivo)

/-- Art. 1654 CC: delegado por falsa deuda que promete pagar queda obligado frente al acreedor con
    acción de reembolso contra el delegante. -/
def delegadoFalsaDeudaObligadoYAccionArt1654 (prometioPagarAlAcreedor : Bool) : Bool × Bool :=
  (prometioPagarAlAcreedor, prometioPagarAlAcreedor)

/-- Art. 1655 CC: quien fue delegado creyéndose deudor del delegante sin serlo no queda obligado al
    acreedor. -/
def delegadoPorErrorDeudaPropiaObligadoAlAcreedorArt1655 : Bool := false

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque15 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1545", categoria := .regla_determinista, resumen := "Interrupción de prescripción en obligación indivisible afecta a todos los codeudores.", funcionesAsociadas := ["prescripcionInterrumpidaOtrosDeudoresArt1545"] }
  , { unidadId := "art-1546", categoria := .regla_derrotable, resumen := "Plazo al codeudor demandado para concertar cumplimiento, salvo prestación exclusiva.", funcionesAsociadas := ["puedePedirPlazoEntenderseCodeudoresArt1546"] }
  , { unidadId := "art-1547", categoria := .regla_determinista, resumen := "Cumplimiento por un codeudor indivisible extingue la obligación para todos.", funcionesAsociadas := ["obligacionIndivisibleExtinguidaParaTodosArt1547"] }
  , { unidadId := "art-1548", categoria := .regla_determinista, resumen := "Coacreedores indivisibles no pueden remitir ni recibir precio sin consentimiento.", funcionesAsociadas := ["remisionCoacreedorIndivisibleEficazContraOtrosArt1548"] }
  , { unidadId := "art-1549", categoria := .regla_derrotable, resumen := "Divisibilidad de la acción de perjuicios salvo imposibilidad imputable a un deudor.", funcionesAsociadas := ["deudorIndivisibleRespondeTodosPerjuiciosArt1549"] }
  , { unidadId := "art-1550", categoria := .regla_determinista, resumen := "Responsabilidad exclusiva del codeudor que rehúsa o retarda hecho común.", funcionesAsociadas := ["responsablePerjuiciosHechoComunArt1550"] }
  , { unidadId := "art-1551", categoria := .definicion, resumen := "Definición legal de cláusula penal.", funcionesAsociadas := ["ClausulaPenalDefinicionArt1551"] }
  , { unidadId := "art-1552", categoria := .regla_derrotable, resumen := "Accesoriedad de cláusula penal salvo promesa por otro o a favor de tercero.", funcionesAsociadas := ["clausulaPenalSubsisteArt1552"] }
  , { unidadId := "art-1553", categoria := .regla_derrotable, resumen := "Opción entre principal y pena tras mora, salvo simple retardo o pacto de acumulación.", funcionesAsociadas := ["puedeAcumularPrincipalYPenaArt1553"] }
  , { unidadId := "art-1554", categoria := .regla_determinista, resumen := "Incurrencia en pena desde mora (positiva) o contravención (negativa).", funcionesAsociadas := ["incurreEnPenaArt1554"] }
  , { unidadId := "art-1555", categoria := .regla_determinista, resumen := "Rebaja proporcional de la pena ante cumplimiento parcial aceptado.", funcionesAsociadas := ["penaRebajadaProporcionalArt1555"] }
  , { unidadId := "art-1556", categoria := .regla_derrotable, resumen := "Divisibilidad de pena entre herederos salvo indivisibilidad o pacto de pago íntegro.", funcionesAsociadas := ["puedeExigirTodaPenaAHerederoInfractorArt1556"] }
  , { unidadId := "art-1557", categoria := .regla_determinista, resumen := "Persecución hipotecaria por el total de la pena asegurada.", funcionesAsociadas := ["hipotecaPerseguiblePorTodaPenaArt1557"] }
  , { unidadId := "art-1558", categoria := .regla_determinista, resumen := "Exigibilidad de pena sin necesidad de acreditar perjuicio.", funcionesAsociadas := ["penaExigiblePeseAusenciaPerjuicioArt1558"] }
  , { unidadId := "art-1559", categoria := .regla_derrotable, resumen := "Prohibición de acumular pena e indemnización salvo pacto expreso.", funcionesAsociadas := ["puedeAcumularPenaEIndemnizacionArt1559"] }
  , { unidadId := "art-1560", categoria := .regla_mixta, resumen := "Cláusula penal enorme: límite del duplo (2x), tope de interés en mutuo y moderación judicial.", funcionesAsociadas := ["TipoObligacionPenaArt1560", "factorDuploClausulaPenalArt1560", "penaMaximaPactoPrincipalArt1560", "penaDentroDeLimiteArt1560"] }
  , { unidadId := "art-1562", categoria := .estandar_abierto { unidadId := "art-1562", conceptoIndeterminado := "Ejecución de buena fe y consecuencias emanadas de la naturaleza de la obligación y costumbre", motivoAbstencion := "La buena fe contractual y los usos emanan de valoración contextual de cada negocio jurídico.", autoridadInterprete := "Jueces de lo Civil y Mercantil" }, resumen := "Principio de buena fe contractual e integración por naturaleza, ley y costumbre.", funcionesAsociadas := [] }
  , { unidadId := "art-1563", categoria := .regla_mixta, resumen := "Graduación tripartita de culpa, caso fortuito y carga probatoria de diligencia.", funcionesAsociadas := ["GradoCulpaContractualArt1563", "BeneficioContratoArt1563", "gradoCulpaExigibleArt1563", "responsableCasoFortuitoArt1563"] }
  , { unidadId := "art-1564", categoria := .regla_determinista, resumen := "Deber de entrega y conservación del cuerpo cierto hasta tradición.", funcionesAsociadas := ["debeConservarCuerpoCiertoArt1564"] }
  , { unidadId := "art-1565", categoria := .estandar_abierto { unidadId := "art-1565", conceptoIndeterminado := "Debido cuidado en la custodia y conservación de la cosa", motivoAbstencion := "El estándar de debido cuidado remite a la gradación contextual de culpa según la naturaleza del contrato.", autoridadInterprete := "Jueces de lo Civil y Mercantil" }, resumen := "Estándar abierto de debido cuidado en la conservación de la cosa.", funcionesAsociadas := [] }
  , { unidadId := "art-1566", categoria := .regla_derrotable, resumen := "Riesgo de cuerpo cierto a cargo del acreedor salvo mora o doble compromiso.", funcionesAsociadas := ["riesgoCuerpoCiertoEsDelDeudorArt1566"] }
  , { unidadId := "art-1567", categoria := .regla_derrotable, resumen := "Causales de constitución en mora del deudor.", funcionesAsociadas := ["deudorEnMoraArt1567"] }
  , { unidadId := "art-1568", categoria := .regla_determinista, resumen := "Excepción de contrato no cumplido en contratos bilaterales.", funcionesAsociadas := ["contratanteBilateralEnMoraArt1568"] }
  , { unidadId := "art-1569", categoria := .regla_determinista, resumen := "Opciones del acreedor ante mora en obligación de hacer.", funcionesAsociadas := ["opcionesAcreedorMoraHacerArt1569"] }
  , { unidadId := "art-1570", categoria := .regla_determinista, resumen := "Cuatro requisitos copulativos de validez de la promesa de celebrar contrato.", funcionesAsociadas := ["promesaContratoValidaArt1570"] }
  , { unidadId := "art-1571", categoria := .regla_derrotable, resumen := "Ejecución y resolución indemnizatoria en obligaciones de no hacer.", funcionesAsociadas := ["procedeDestruccionForzadaNoHacerArt1571"] }
  , { unidadId := "art-1572", categoria := .regla_derrotable, resumen := "Daño emergente y lucro cesante salvo limitación legal o daño moral.", funcionesAsociadas := ["incluyeLucroCesanteArt1572"] }
  , { unidadId := "art-1573", categoria := .regla_determinista, resumen := "Inicio de exigibilidad de indemnización desde mora o contravención.", funcionesAsociadas := ["seDebeIndemnizacionDesdeArt1573"] }
  , { unidadId := "art-1574", categoria := .regla_derrotable, resumen := "Alcance de perjuicios según dolo o previsibilidad y exención por fuerza mayor.", funcionesAsociadas := ["respondePerjuiciosImprevistosDirectosArt1574"] }
  , { unidadId := "art-1575", categoria := .regla_determinista, resumen := "Intereses moratorios en obligaciones dinerarias y prohibición de anatocismo.", funcionesAsociadas := ["interesMoratorioDineroBpsArt1575", "anatocismoPermitidoArt1575"] }
  , { unidadId := "art-1576", categoria := .regla_determinista, resumen := "Prevalencia de intención conocida de contratantes sobre tenor literal.", funcionesAsociadas := ["prevaleceIntencionSobreLiteralArt1576"] }
  , { unidadId := "art-1577", categoria := .regla_determinista, resumen := "Restricción de términos generales a la materia contratada.", funcionesAsociadas := ["aplicableAMateriaContratadaArt1577"] }
  , { unidadId := "art-1578", categoria := .regla_determinista, resumen := "Preferencia por sentido que surta efecto frente al ineficaz.", funcionesAsociadas := ["preferirSentidoConEfectoArt1578"] }
  , { unidadId := "art-1579", categoria := .regla_derrotable, resumen := "Interpretación conforme a naturaleza del contrato y presunción de cláusulas de uso común.", funcionesAsociadas := ["clausulaUsoComunPresumidaArt1579"] }
  , { unidadId := "art-1580", categoria := .regla_determinista, resumen := "Interpretación sistemática entre cláusulas, contratos conexos y aplicación práctica.", funcionesAsociadas := ["interpretacionSistematicaAplicaArt1580"] }
  , { unidadId := "art-1581", categoria := .regla_determinista, resumen := "Casos ejemplificativos no restringen extensión natural de la convención.", funcionesAsociadas := ["reglaEjemploRestringeExtensionArt1581"] }
  , { unidadId := "art-1582", categoria := .regla_derrotable, resumen := "Cláusulas ambiguas a favor del deudor salvo falta de explicación de quien las dictó.", funcionesAsociadas := ["clausulaAmbiguaAFavorDeudorArt1582"] }
  , { unidadId := "art-1583", categoria := .definicion, resumen := "Enumeración legal de los once modos de extinguir las obligaciones.", funcionesAsociadas := ["ModoExtincionObligacionArt1583"] }
  , { unidadId := "art-1584", categoria := .definicion, resumen := "Definición de pago efectivo como prestación de lo debido.", funcionesAsociadas := ["PagoEfectivoArt1584"] }
  , { unidadId := "art-1585", categoria := .regla_derrotable, resumen := "Identidad del pago conforme al tenor de la obligación.", funcionesAsociadas := ["acreedorObligadoRecibirOtraCosaArt1585"] }
  , { unidadId := "art-1586", categoria := .regla_determinista, resumen := "Presunción de pagos anteriores por carta de pago de tres períodos consecutivos.", funcionesAsociadas := ["periodosPresuncionPagoArt1586", "presumePagosAnterioresArt1586"] }
  , { unidadId := "art-1587", categoria := .regla_derrotable, resumen := "Gastos del pago a cargo del deudor salvo pacto o costas judiciales.", funcionesAsociadas := ["gastosPagoCargoDeudorArt1587"] }
  , { unidadId := "art-1588", categoria := .regla_derrotable, resumen := "Pago por tercero salvo obligación de hacer personalísima contra voluntad del acreedor.", funcionesAsociadas := ["terceroPuedePagarArt1588"] }
  , { unidadId := "art-1589", categoria := .regla_determinista, resumen := "Tercero pagador sin conocimiento del deudor solo tiene reembolso sin subrogación.", funcionesAsociadas := ["terceroSinConocimientoTieneReembolsoYSubrogacionArt1589"] }
  , { unidadId := "art-1590", categoria := .regla_derrotable, resumen := "Tercero pagador contra voluntad del deudor carece de reembolso salvo cesión.", funcionesAsociadas := ["terceroContraVoluntadTieneReembolsoArt1590"] }
  , { unidadId := "art-1591", categoria := .regla_derrotable, resumen := "Validez del pago traslativo de propiedad y excepción de fungibles consumidos.", funcionesAsociadas := ["pagoTraslativoPropiedadValidoArt1591"] }
  , { unidadId := "art-1592", categoria := .regla_derrotable, resumen := "Legitimación del acreedor, sucesor, diputado o poseedor de buena fe del crédito.", funcionesAsociadas := ["pagoAReceptorValidoArt1592"] }
  , { unidadId := "art-1593", categoria := .regla_determinista, resumen := "Convalidación retroactiva por ratificación o sucesión en el crédito.", funcionesAsociadas := ["pagoIncompetenteConvalidadoArt1593"] }
  , { unidadId := "art-1594", categoria := .regla_derrotable, resumen := "Nulidad de pago por incapacidad, embargo o fraude en concurso.", funcionesAsociadas := ["pagoAlAcreedorEsNuloArt1594"] }
  , { unidadId := "art-1595", categoria := .definicion, resumen := "Enumera representantes legales y funcionarios legitimados para recibir pagos.", funcionesAsociadas := ["RepresentanteLegitimoPagoArt1595"] }
  , { unidadId := "art-1596", categoria := .definicion, resumen := "Modalidades de conferir diputación para recibir el pago.", funcionesAsociadas := ["FormaDiputacionCobroArt1596"] }
  , { unidadId := "art-1597", categoria := .regla_determinista, resumen := "Innecesariedad de capacidad de administración en el diputado al cobro.", funcionesAsociadas := ["diputadoIncapazPuedeCobrarArt1597"] }
  , { unidadId := "art-1598", categoria := .regla_determinista, resumen := "Poder judicial para demandar no faculta por sí solo para cobrar.", funcionesAsociadas := ["poderDemandanteFacultaCobroArt1598"] }
  , { unidadId := "art-1599", categoria := .regla_derrotable, resumen := "Intransmisibilidad hereditaria de la diputación al cobro salvo expresión.", funcionesAsociadas := ["diputacionTransmisibleHerederosArt1599"] }
  , { unidadId := "art-1600", categoria := .regla_derrotable, resumen := "Irrevocabilidad unilateral del diputado designado por ambos contratantes.", funcionesAsociadas := ["revocacionDiputadoBilateralValidaArt1600"] }
  , { unidadId := "art-1601", categoria := .regla_derrotable, resumen := "Pago alternativo al acreedor o tercero designado salvo demanda o justo motivo.", funcionesAsociadas := ["pagoATerceroDesignadoValidoArt1601"] }
  , { unidadId := "art-1602", categoria := .no_operativa, resumen := "Norma declarada inconstitucional en el corpus sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-1603", categoria := .regla_determinista, resumen := "Lugar del pago fijado por convención.", funcionesAsociadas := ["lugarPagoConvencionalValidoArt1603"] }
  , { unidadId := "art-1604", categoria := .regla_determinista, resumen := "Lugar supletorio del pago según cuerpo cierto o domicilio del deudor.", funcionesAsociadas := ["lugarPagoSupletorioValidoArt1604"] }
  , { unidadId := "art-1605", categoria := .regla_derrotable, resumen := "Mudanza de domicilio no altera lugar del pago salvo acuerdo.", funcionesAsociadas := ["mantieneLugarPagoOriginalArt1605"] }
  , { unidadId := "art-1606", categoria := .regla_derrotable, resumen := "Recepción de cuerpo cierto y régimen de deterioros.", funcionesAsociadas := ["acreedorPuedePedirRescisionPorDeterioroArt1606"] }
  , { unidadId := "art-1607", categoria := .regla_derrotable, resumen := "Indivisibilidad del pago salvo pacto o ley especial.", funcionesAsociadas := ["acreedorPuedeRechazarPagoParcialArt1607"] }
  , { unidadId := "art-1608", categoria := .regla_determinista, resumen := "Pago provisional de cantidad no disputada ordenado por el juez.", funcionesAsociadas := ["ordenPagoNoDisputadaProcedeArt1608"] }
  , { unidadId := "art-1609", categoria := .regla_derrotable, resumen := "División en partes iguales del pago a plazos salvo estipulación.", funcionesAsociadas := ["cuotasIgualesAPlazosArt1609"] }
  , { unidadId := "art-1610", categoria := .regla_determinista, resumen := "Pago separado de diferentes deudas o anualidades de renta.", funcionesAsociadas := ["puedePagarDeudaSeparadamenteArt1610"] }
  , { unidadId := "art-1611", categoria := .regla_derrotable, resumen := "Imputación preferente a intereses y presunción por carta de pago del capital.", funcionesAsociadas := ["imputaPrimeroAInteresesArt1611"] }
  , { unidadId := "art-1612", categoria := .regla_derrotable, resumen := "Imputación entre varias deudas por deudor o acreedor.", funcionesAsociadas := ["imputacionDeudorValidaArt1612"] }
  , { unidadId := "art-1613", categoria := .regla_determinista, resumen := "Imputación legal supletoria a deuda devengada.", funcionesAsociadas := ["prefiereDeudaDevengadaArt1613"] }
  , { unidadId := "art-1614", categoria := .regla_determinista, resumen := "Validez del pago por consignación contra voluntad del acreedor.", funcionesAsociadas := ["pagoPorConsignacionValidoSinConsentimientoArt1614"] }
  , { unidadId := "art-1615", categoria := .definicion, resumen := "Definición de consignación en manos de tercero.", funcionesAsociadas := ["ConsignacionDefinicionArt1615"] }
  , { unidadId := "art-1616", categoria := .regla_determinista, resumen := "Cinco requisitos copulativos de validez de la oferta de pago.", funcionesAsociadas := ["ofertaConsignacionValidaArt1616"] }
  , { unidadId := "art-1617", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-1618", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-1619", categoria := .regla_determinista, resumen := "Información sumaria previa ante ausencia del acreedor sin representante.", funcionesAsociadas := ["procedeConsignacionAusenteArt1619"] }
  , { unidadId := "art-1620", categoria := .regla_determinista, resumen := "Expensas de oferta y consignación válidas a cargo del acreedor.", funcionesAsociadas := ["expensasConsignacionCargoAcreedorArt1620"] }
  , { unidadId := "art-1621", categoria := .regla_determinista, resumen := "Extinción, cese de intereses y exención de riesgo desde la consignación.", funcionesAsociadas := ["efectosConsignacionValidaArt1621"] }
  , { unidadId := "art-1622", categoria := .regla_determinista, resumen := "Retiro unilateral de consignación antes de aceptación o sentencia ejecutoriada.", funcionesAsociadas := ["puedeRetirarConsignacionUnilateralArt1622"] }
  , { unidadId := "art-1623", categoria := .regla_determinista, resumen := "Retiro consentido posterior genera nueva obligación sin garantías primitivas.", funcionesAsociadas := ["retiroConsignacionExtinguidaLiberaGarantiasArt1623"] }
  , { unidadId := "art-1624", categoria := .definicion, resumen := "Definición de subrogación como transmisión de derechos al tercero pagador.", funcionesAsociadas := ["FuenteSubrogacionArt1624Art1625"] }
  , { unidadId := "art-1625", categoria := .definicion, resumen := "Fuentes legal y convencional de la subrogación.", funcionesAsociadas := ["FuenteSubrogacionArt1624Art1625"] }
  , { unidadId := "art-1626", categoria := .regla_determinista, resumen := "Seis supuestos de subrogación por el ministerio de la ley.", funcionesAsociadas := ["CausalSubrogacionLegalArt1626", "subrogacionLegalProcedeArt1626"] }
  , { unidadId := "art-1627", categoria := .regla_determinista, resumen := "Subrogación convencional en la carta de pago.", funcionesAsociadas := ["subrogacionConvencionalValidaArt1627"] }
  , { unidadId := "art-1628", categoria := .regla_determinista, resumen := "Traspaso de garantías y preferencia del acreedor parcialmente pagado.", funcionesAsociadas := ["preferenciaAcreedorSobreSubrogadoParcialArt1628"] }
  , { unidadId := "art-1629", categoria := .regla_determinista, resumen := "Ausencia de preferencia entre múltiples prestamistas subrogados.", funcionesAsociadas := ["existePreferenciaEntrePrestamistasArt1629"] }
  , { unidadId := "art-1630", categoria := .definicion, resumen := "Definición de cesión de bienes por accidentes inevitables.", funcionesAsociadas := ["CesionBienesDefinicionArt1630"] }
  , { unidadId := "art-1631", categoria := .regla_determinista, resumen := "Admisión judicial e irrenunciabilidad de la cesión de bienes.", funcionesAsociadas := ["solicitudCesionBienesAdmisibleArt1631"] }
  , { unidadId := "art-1632", categoria := .regla_determinista, resumen := "Carga del deudor de probar inculpabilidad si el acreedor lo exige.", funcionesAsociadas := ["deudorDebeProbarInculpabilidadArt1632"] }
  , { unidadId := "art-1633", categoria := .regla_derrotable, resumen := "Obligación de aceptar la cesión salvo cinco excepciones taxativas.", funcionesAsociadas := ["acreedoresObligadosAceptarCesionArt1633"] }
  , { unidadId := "art-1634", categoria := .regla_mixta, resumen := "Catálogo de bienes inembargables con topes de 800 USD y 1 mes de subsistencia.", funcionesAsociadas := ["CategoriaInembargableArt1634", "topeLibrosEInstrumentosUSDArt1634", "mesesAlimentoCombustibleInembargableArt1634", "bienInembargableArt1634"] }
  , { unidadId := "art-1635", categoria := .regla_determinista, resumen := "Efectos de cesión y reparto 50/50 sobre bienes adquiridos posteriormente.", funcionesAsociadas := ["porcentajeBienesFuturosMasaBpsArt1635", "distribucionBienesFuturosCesionArt1635"] }
  , { unidadId := "art-1636", categoria := .regla_determinista, resumen := "Arrepentimiento del deudor antes de la venta pagando deudas.", funcionesAsociadas := ["puedeArrepentirseCesionArt1636"] }
  , { unidadId := "art-1637", categoria := .regla_determinista, resumen := "Arreglos y administración por mayoría de acreedores concurrentes.", funcionesAsociadas := ["arregloCesionAprobadoArt1637"] }
  , { unidadId := "art-1638", categoria := .regla_derrotable, resumen := "Obligatoriedad del acuerdo mayoritario salvo privilegiados abstencionistas.", funcionesAsociadas := ["acuerdoMayoriaObligaAcreedorArt1638"] }
  , { unidadId := "art-1639", categoria := .regla_determinista, resumen := "Cesión no beneficia a codeudores ni a heredero sin beneficio de inventario.", funcionesAsociadas := ["cesionAprovechaACodeudorOHerederoPuroArt1639"] }
  , { unidadId := "art-1640", categoria := .regla_determinista, resumen := "Extensión de reglas de inembargabilidad al embargo en acción ejecutiva.", funcionesAsociadas := ["aplicaInembargabilidadEnEjecutivoArt1640"] }
  , { unidadId := "art-1641", categoria := .definicion, resumen := "Definición de beneficio de competencia para modesta subsistencia.", funcionesAsociadas := ["BeneficioCompetenciaArt1641"] }
  , { unidadId := "art-1642", categoria := .regla_derrotable, resumen := "Seis categorías beneficiarias y exclusión por ofensa de desheredación.", funcionesAsociadas := ["CategoriaDeudorBeneficioCompetenciaArt1642", "obligadoConcederBeneficioCompetenciaArt1642"] }
  , { unidadId := "art-1643", categoria := .regla_determinista, resumen := "Incompatibilidad simultánea entre alimentos y beneficio de competencia.", funcionesAsociadas := ["puedePedirAlimentosYCompetenciaALaVezArt1643"] }
  , { unidadId := "art-1644", categoria := .definicion, resumen := "Definición de novación por sustitución extintiva de obligación.", funcionesAsociadas := ["NovacionDefinicionArt1644"] }
  , { unidadId := "art-1645", categoria := .regla_determinista, resumen := "Requisitos de facultad del mandatario para novar.", funcionesAsociadas := ["mandatarioPuedeNovarArt1645"] }
  , { unidadId := "art-1646", categoria := .regla_determinista, resumen := "Validez al menos natural de obligación primitiva y novación.", funcionesAsociadas := ["novacionValidaArt1646"] }
  , { unidadId := "art-1647", categoria := .definicion, resumen := "Tres modos de novación y concepto de delegación.", funcionesAsociadas := ["ModoNovacionArt1647"] }
  , { unidadId := "art-1648", categoria := .regla_determinista, resumen := "Exclusión de novación en diputación simple y subrogación.", funcionesAsociadas := ["diputacionOSubrogacionProduceNovacionArt1648"] }
  , { unidadId := "art-1649", categoria := .regla_derrotable, resumen := "Régimen de novación con obligación condicional suspensiva.", funcionesAsociadas := ["hayNovacionCondicionalArt1649"] }
  , { unidadId := "art-1650", categoria := .regla_determinista, resumen := "Exigencia de animus novandi y coexistencia supletoria.", funcionesAsociadas := ["hayAnimusNovandiArt1650"] }
  , { unidadId := "art-1651", categoria := .regla_determinista, resumen := "Expresión del acreedor liberando al antiguo deudor para que haya novación.", funcionesAsociadas := ["sustitucionDeudorProduceNovacionArt1651"] }
  , { unidadId := "art-1652", categoria := .regla_determinista, resumen := "Delegación sin consentimiento del delegado equivale a cesión de acciones.", funcionesAsociadas := ["delegacionSinVoluntadEsNovacionArt1652"] }
  , { unidadId := "art-1653", categoria := .regla_derrotable, resumen := "Irresponsabilidad del deudor primitivo liberado salvo reserva o insolvencia previa conocida.", funcionesAsociadas := ["accionContraPrimitivoPorInsolvenciaNuevoArt1653"] }
  , { unidadId := "art-1654", categoria := .regla_determinista, resumen := "Delegado por falsa deuda que promete pagar queda obligado con reembolso.", funcionesAsociadas := ["delegadoFalsaDeudaObligadoYAccionArt1654"] }
  , { unidadId := "art-1655", categoria := .regla_determinista, resumen := "Delegado por falsa deuda propia no queda obligado frente al acreedor.", funcionesAsociadas := ["delegadoPorErrorDeudaPropiaObligadoAlAcreedorArt1655"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b15_clausula_penal_duplo_art1560 :
    ∀ (principal : CentavosUSD),
      (penaMaximaPactoPrincipalArt1560 principal).valor = 2 * principal.valor := by
  intro principal
  unfold penaMaximaPactoPrincipalArt1560 factorDuploClausulaPenalArt1560
  dsimp only
  omega

theorem thm_cc_b15_distribucion_cesion_suma_bienes_futuros_art1635 :
    ∀ (bienes : CentavosUSD),
      let r := distribucionBienesFuturosCesionArt1635 bienes
      r.1.valor + r.2.valor = bienes.valor := by
  intro bienes
  unfold distribucionBienesFuturosCesionArt1635 aplicarPuntosBase porcentajeBienesFuturosMasaBpsArt1635
  dsimp only
  have h : (bienes.valor * 5000) / 10000 ≤ bienes.valor := by
    have hmul : bienes.valor * 5000 ≤ bienes.valor * 10000 := Nat.mul_le_mul_left _ (by decide)
    exact Nat.div_le_of_le_mul (by omega)
  omega

theorem thm_cc_b15_bilateral_no_mora_sin_cumplimiento_ajeno_art1568 :
    ∀ (incumplio : Bool),
      contratanteBilateralEnMoraArt1568 false incumplio = false := by
  intro incumplio
  rfl

theorem thm_cc_b15_promesa_invalida_sin_escrito_art1570 :
    ∀ (req escPub efic plazo esp : Bool),
      promesaContratoValidaArt1570 false req escPub efic plazo esp = false := by
  intro req escPub efic plazo esp
  rfl

theorem thm_cc_b15_tercero_sin_conocimiento_sin_subrogacion_art1589 :
    terceroSinConocimientoTieneReembolsoYSubrogacionArt1589 = (true, false) := by
  rfl

theorem thm_cc_b15_anatocismo_prohibido_art1575 :
    anatocismoPermitidoArt1575 = false := by
  rfl

theorem thm_cc_b15_alimentos_y_competencia_incompatibles_art1643 :
    puedePedirAlimentosYCompetenciaALaVezArt1643 = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    prescripcionInterrumpidaOtrosDeudoresArt1545 true = true ∧
    prescripcionInterrumpidaOtrosDeudoresArt1545 false = false ∧
    puedePedirPlazoEntenderseCodeudoresArt1546 false = true ∧
    puedePedirPlazoEntenderseCodeudoresArt1546 true = false ∧
    obligacionIndivisibleExtinguidaParaTodosArt1547 true = true ∧
    remisionCoacreedorIndivisibleEficazContraOtrosArt1548 false = false ∧
    deudorIndivisibleRespondeTodosPerjuiciosArt1549 true = true ∧
    responsablePerjuiciosHechoComunArt1550 false true = true ∧
    clausulaPenalSubsisteArt1552 false true false = true ∧
    clausulaPenalSubsisteArt1552 false false false = false ∧
    puedeAcumularPrincipalYPenaArt1553 true true false = true ∧
    incurreEnPenaArt1554 false false true = true ∧
    penaRebajadaProporcionalArt1555 ⟨1000⟩ ⟨5000⟩ true = ⟨500⟩ ∧
    puedeExigirTodaPenaAHerederoInfractorArt1556 true false = true ∧
    hipotecaPerseguiblePorTodaPenaArt1557 true = true ∧
    penaExigiblePeseAusenciaPerjuicioArt1558 true true = true ∧
    puedeAcumularPenaEIndemnizacionArt1559 false = false ∧
    penaMaximaPactoPrincipalArt1560 ⟨100⟩ = ⟨200⟩ ∧
    penaDentroDeLimiteArt1560 .cantidadDeterminada ⟨100⟩ ⟨199⟩ ⟨0⟩ false = true ∧
    penaDentroDeLimiteArt1560 .cantidadDeterminada ⟨100⟩ ⟨200⟩ ⟨0⟩ false = true ∧
    penaDentroDeLimiteArt1560 .cantidadDeterminada ⟨100⟩ ⟨201⟩ ⟨0⟩ false = false ∧
    penaDentroDeLimiteArt1560 .mutuo ⟨100⟩ ⟨50⟩ ⟨50⟩ false = true ∧
    penaDentroDeLimiteArt1560 .valorInapreciableOIndeterminado ⟨0⟩ ⟨50⟩ ⟨0⟩ true = true := by
  decide

example :
    gradoCulpaExigibleArt1563 .soloAcreedor = .lata ∧
    gradoCulpaExigibleArt1563 .reciproco = .leve ∧
    gradoCulpaExigibleArt1563 .soloDeudor = .levisima ∧
    responsableCasoFortuitoArt1563 true false false = true ∧
    debeConservarCuerpoCiertoArt1564 true false = true ∧
    riesgoCuerpoCiertoEsDelDeudorArt1566 false true = true ∧
    deudorEnMoraArt1567 true false false false = true ∧
    contratanteBilateralEnMoraArt1568 true true = true ∧
    opcionesAcreedorMoraHacerArt1569 true = true ∧
    promesaContratoValidaArt1570 true true true true true true = true ∧
    procedeDestruccionForzadaNoHacerArt1571 true true false = true ∧
    incluyeLucroCesanteArt1572 false = true ∧
    seDebeIndemnizacionDesdeArt1573 true true false = true ∧
    respondePerjuiciosImprevistosDirectosArt1574 true false false = true ∧
    interesMoratorioDineroBpsArt1575 ⟨1200⟩ ⟨800⟩ true = ⟨1200⟩ ∧
    interesMoratorioDineroBpsArt1575 ⟨600⟩ ⟨800⟩ true = ⟨800⟩ ∧
    anatocismoPermitidoArt1575 = false ∧
    prevaleceIntencionSobreLiteralArt1576 true = true ∧
    aplicableAMateriaContratadaArt1577 true = true ∧
    preferirSentidoConEfectoArt1578 true = true ∧
    clausulaUsoComunPresumidaArt1579 false = true ∧
    interpretacionSistematicaAplicaArt1580 false false true = true ∧
    reglaEjemploRestringeExtensionArt1581 = false ∧
    clausulaAmbiguaAFavorDeudorArt1582 false false = true := by
  decide

example :
    acreedorObligadoRecibirOtraCosaArt1585 false false = false ∧
    presumePagosAnterioresArt1586 2 true = false ∧
    presumePagosAnterioresArt1586 3 true = true ∧
    presumePagosAnterioresArt1586 4 true = true ∧
    presumePagosAnterioresArt1586 3 false = false ∧
    gastosPagoCargoDeudorArt1587 false false = true ∧
    terceroPuedePagarArt1588 true false = false ∧
    terceroSinConocimientoTieneReembolsoYSubrogacionArt1589 = (true, false) ∧
    terceroContraVoluntadTieneReembolsoArt1590 false = false ∧
    pagoTraslativoPropiedadValidoArt1591 false false true = true ∧
    pagoAReceptorValidoArt1592 false false false true = true ∧
    pagoIncompetenteConvalidadoArt1593 true false = true ∧
    pagoAlAcreedorEsNuloArt1594 true false false false = true ∧
    diputadoIncapazPuedeCobrarArt1597 true = true ∧
    poderDemandanteFacultaCobroArt1598 false = false ∧
    diputacionTransmisibleHerederosArt1599 false = false ∧
    revocacionDiputadoBilateralValidaArt1600 true false = true ∧
    pagoATerceroDesignadoValidoArt1601 false false false = true ∧
    lugarPagoConvencionalValidoArt1603 true = true ∧
    lugarPagoSupletorioValidoArt1604 true true false = true ∧
    mantieneLugarPagoOriginalArt1605 false = true ∧
    acreedorPuedePedirRescisionPorDeterioroArt1606 true false true = true ∧
    acreedorPuedeRechazarPagoParcialArt1607 false false = true ∧
    ordenPagoNoDisputadaProcedeArt1608 true true = true ∧
    cuotasIgualesAPlazosArt1609 false = true ∧
    puedePagarDeudaSeparadamenteArt1610 true = true ∧
    imputaPrimeroAInteresesArt1611 false false = true ∧
    imputacionDeudorValidaArt1612 false true = true ∧
    prefiereDeudaDevengadaArt1613 true false = true := by
  decide

example :
    pagoPorConsignacionValidoSinConsentimientoArt1614 true = true ∧
    ofertaConsignacionValidaArt1616 true true true true true = true ∧
    procedeConsignacionAusenteArt1619 true = true ∧
    expensasConsignacionCargoAcreedorArt1620 true = true ∧
    efectosConsignacionValidaArt1621 true = true ∧
    puedeRetirarConsignacionUnilateralArt1622 false false = true ∧
    retiroConsignacionExtinguidaLiberaGarantiasArt1623 true = true ∧
    subrogacionLegalProcedeArt1626 .obligadoSolidarioOSubsidiario true = true ∧
    subrogacionConvencionalValidaArt1627 true true = true ∧
    preferenciaAcreedorSobreSubrogadoParcialArt1628 true = true ∧
    existePreferenciaEntrePrestamistasArt1629 = false ∧
    solicitudCesionBienesAdmisibleArt1631 true = true ∧
    deudorDebeProbarInculpabilidadArt1632 true = true ∧
    acreedoresObligadosAceptarCesionArt1633 false false false false false = true ∧
    bienInembargableArt1634 .librosProfesionHasta800 false ⟨799⟩ ⟨0⟩ false = true ∧
    bienInembargableArt1634 .librosProfesionHasta800 false ⟨800⟩ ⟨0⟩ false = true ∧
    bienInembargableArt1634 .librosProfesionHasta800 false ⟨801⟩ ⟨0⟩ false = false ∧
    bienInembargableArt1634 .alimentosYCombustibleUnMes false ⟨0⟩ ⟨1⟩ false = true ∧
    bienInembargableArt1634 .alimentosYCombustibleUnMes false ⟨0⟩ ⟨2⟩ false = false ∧
    bienInembargableArt1634 .sueldoORemuneracion true ⟨0⟩ ⟨0⟩ false = false ∧
    distribucionBienesFuturosCesionArt1635 ⟨10000⟩ = (⟨5000⟩, ⟨5000⟩) ∧
    puedeArrepentirseCesionArt1636 false true = true ∧
    arregloCesionAprobadoArt1637 true = true ∧
    acuerdoMayoriaObligaAcreedorArt1638 true true true = false ∧
    cesionAprovechaACodeudorOHerederoPuroArt1639 = false ∧
    aplicaInembargabilidadEnEjecutivoArt1640 true = true ∧
    obligadoConcederBeneficioCompetenciaArt1642 .conyuge false = true ∧
    obligadoConcederBeneficioCompetenciaArt1642 .hermano true = false ∧
    puedePedirAlimentosYCompetenciaALaVezArt1643 = false := by
  decide

example :
    mandatarioPuedeNovarArt1645 true false false = true ∧
    novacionValidaArt1646 true true = true ∧
    diputacionOSubrogacionProduceNovacionArt1648 = false ∧
    hayNovacionCondicionalArt1649 true true false = true ∧
    hayAnimusNovandiArt1650 false true = true ∧
    sustitucionDeudorProduceNovacionArt1651 true = true ∧
    delegacionSinVoluntadEsNovacionArt1652 false = false ∧
    accionContraPrimitivoPorInsolvenciaNuevoArt1653 true false false = true ∧
    delegadoFalsaDeudaObligadoYAccionArt1654 true = (true, true) ∧
    delegadoPorErrorDeudaPropiaObligadoAlAcreedorArt1655 = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque15
