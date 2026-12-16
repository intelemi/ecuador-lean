import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque17

Formalización granular integral de las 110 unidades del Bloque17 del
**Código Civil** (`codigo-civil`, Arts. 1766–1875):
- Compraventa: obligación de entregar, mora del comprador, accesorios y venta por cabida vs. cuerpo cierto (Arts. 1766–1776)
- Saneamiento por evicción: citación, cesación, rubros, mejoras, ventas forzadas, prescripción de 4 años (Arts. 1777–1796)
- Vicios redhibitorios: requisitos, prescripción 6 meses / 1 año y acción de rebaja 1 año / 18 meses (Arts. 1797–1810)
- Obligaciones del comprador, pacto comisorio (24h / 4 años), retroventa (4 años, 6m / 15d), mejor comprador (1 año) y lesión enorme (1/2, 1/10, 4 años) (Arts. 1811–1836)
- Permuta y cesión de derechos personales, herencia y litigiosos (24h notarial, 9 días retracto) (Arts. 1837–1855)
- Arrendamiento de cosas: naturaleza, obligaciones del arrendador, reparaciones y turbaciones (Arts. 1856–1875)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque17

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque17"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1766", "art-1767", "art-1768", "art-1769", "art-1770", "art-1771", "art-1772", "art-1773", "art-1774", "art-1775"
  , "art-1776", "art-1777", "art-1778", "art-1779", "art-1780", "art-1781", "art-1782", "art-1783", "art-1784", "art-1785"
  , "art-1786", "art-1787", "art-1788", "art-1789", "art-1790", "art-1791", "art-1792", "art-1793", "art-1794", "art-1795"
  , "art-1796", "art-1797", "art-1798", "art-1799", "art-1800", "art-1801", "art-1802", "art-1803", "art-1804", "art-1805"
  , "art-1806", "art-1807", "art-1808", "art-1809", "art-1810", "art-1811", "art-1812", "art-1813", "art-1814", "art-1815"
  , "art-1816", "art-1817", "art-1818", "art-1819", "art-1820", "art-1821", "art-1822", "art-1823", "art-1824", "art-1825"
  , "art-1826", "art-1827", "art-1828", "art-1829", "art-1830", "art-1831", "art-1832", "art-1833", "art-1834", "art-1835"
  , "art-1836", "art-1837", "art-1838", "art-1839", "art-1840", "art-1841", "art-1842", "art-1843", "art-1844", "art-1845"
  , "art-1846", "art-1847", "art-1848", "art-1849", "art-1850", "art-1851", "art-1852", "art-1853", "art-1854", "art-1855"
  , "art-1856", "art-1857", "art-1858", "art-1859", "art-1860", "art-1861", "art-1862", "art-1863", "art-1864", "art-1865"
  , "art-1866", "art-1867", "art-1868", "art-1869", "art-1870", "art-1871", "art-1872", "art-1873", "art-1874", "art-1875"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive RemedioRetardoEntregaArt1766 where
  | sinRetardoImputable
  | perseverarConPerjuicios
  | desistirConPerjuicios
  deriving DecidableEq, Repr, BEq

inductive ModalidadVentaPredioArt1771 where
  | porCabida
  | cuerpoCierto
  deriving DecidableEq, Repr, BEq

inductive RemedioDiferenciaCabidaArt1772 where
  | sinDiferencia
  | aumentarPrecioProporcional
  | completarORebajarPrecio
  | opcionAumentarODesistirConPerjuicios
  | opcionRebajaODesistirConPerjuicios
  deriving DecidableEq, Repr, BEq

inductive ObjetoSaneamientoArt1777 where
  | amparoDominioYPosesionEviccion
  | viciosRedhibitorios
  deriving DecidableEq, Repr, BEq

inductive RubroSaneamientoEviccionArt1787 where
  | restitucionPrecio
  | costasLegalesContrato
  | valorFrutosRestituidos
  | costasDemandaEviccion
  | aumentoValorCosaEvicta
  deriving DecidableEq, Repr, BEq

inductive ObjetoAccionRedhibitoriaArt1797 where
  | rescisionVenta
  | rebajaProporcionalPrecio
  deriving DecidableEq, Repr, BEq

inductive TipoBienRedhibitoriaArt1806 where
  | mueble
  | bienRaiz
  deriving DecidableEq, Repr, BEq

inductive RemedioMoraPagoArt1813 where
  | exigirPrecioConPerjuicios
  | resolucionVentaConPerjuicios
  deriving DecidableEq, Repr, BEq

inductive TipoAceptacionCesionArt1845 where
  | expresa
  | litisContestacionConCesionario
  | principioPagoAlCesionario
  | otroHechoQueLaSuponga
  deriving DecidableEq, Repr, BEq

inductive ExcepcionRetractoLitigiosoArt1854 where
  | ninguna
  | cesionGratuita
  | ministerioJusticia
  | accesionEnajenacionCosa
  | coherederoOCopropietario
  | acreedorEnPago
  | goceTranquiloInmueble
  deriving DecidableEq, Repr, BEq

inductive ObjetoArrendamientoArt1856 where
  | goceDeCosa
  | ejecucionDeObra
  | prestacionDeServicio
  deriving DecidableEq, Repr, BEq

inductive FormaPrecioArrendamientoArt1858 where
  | dinero
  | frutosCantidadDeterminada
  | frutosCuotaCosecha
  deriving DecidableEq, Repr, BEq

inductive RolParteArrendamientoArt1860 where
  | arrendador
  | arrendatario
  deriving DecidableEq, Repr, BEq

inductive PreferenciaArrendatariosArt1863 where
  | primeroConEntrega
  | segundoConEntregaSinPrimero
  | ningunoConEntregaPrevaleceTituloAnterior
  deriving DecidableEq, Repr, BEq

inductive ObligacionArrendadorArt1865 where
  | entregarCosaArrendada
  | mantenerEstadoDeServir
  | librarDeTurbacionOEmbarazo
  deriving DecidableEq, Repr, BEq

inductive TipoReparacionArriendoArt1868 where
  | necesariaNoLocativa
  | locativaOrdinaria
  | locativaPorFuerzaMayorOMalaCalidad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1766–1875)
-- ============================================================================

/-- Art. 1766 CC: exigibilidad de entrega tras contrato, condicionada a pago o plazo y limitada por
    mengua considerable de fortuna con peligro inminente de perder el precio. -/
def entregaCosaVendidaExigibleArt1766
    (pagoOProntoAPagar estipuloPlazo menguaFortunaPeligroPrecio aseguroPago : Bool) : Bool :=
  if menguaFortunaPeligroPrecio then pagoOProntoAPagar || aseguroPago
  else pagoOProntoAPagar || estipuloPlazo

def remedioRetardoEntregaArt1766
    (retardoPorCulpaVendedor deseaPerseverar : Bool) : RemedioRetardoEntregaArt1766 :=
  if !retardoPorCulpaVendedor then .sinRetardoImputable
  else if deseaPerseverar then .perseverarConPerjuicios
  else .desistirConPerjuicios

/-- Art. 1767 CC: mora del comprador en recibir obliga a abonar alquiler y reduce responsabilidad a
    dolo o culpa grave. -/
def efectosMoraRecibirCompradorArt1767
    (compradorEnMoraRecibir vendedorIncurrioDoloOCulpaGrave : Bool) : Bool × Bool :=
  (compradorEnMoraRecibir, !compradorEnMoraRecibir || vendedorIncurrioDoloOCulpaGrave)

/-- Art. 1768 CC: entrega debe corresponder exactamente a lo expresado en el contrato. -/
def entregaConformeContratoArt1768 (coincideConLoExpresado : Bool) : Bool :=
  coincideConLoExpresado

/-- Art. 1769 CC: venta de hembra comprende cría en vientre o lactante, pero no la que pace por sí sola. -/
def ventaHembraComprendeCriaArt1769 (enVientreOAmamanta puedePacerYSoloAlimentarse : Bool) : Bool :=
  enVientreOAmamanta && !puedePacerYSoloAlimentarse

/-- Art. 1770 CC: venta de finca comprende accesorios reputados inmuebles por destinación/adherencia. -/
def ventaFincaComprendeAccesoriosArt1770 (esAccesorioInmuebleSegunArt588 : Bool) : Bool :=
  esAccesorioInmuebleSegunArt588

/-- Art. 1771 CC: venta de predio rústico se entiende por cabida si ésta se expresa sin cláusula
    expresa de indiferencia de precio; en los demás casos es como cuerpo cierto. -/
def esVentaPorCabidaArt1771
    (expresaCabidaOMedidas clausulaSinDiferenciaPrecio : Bool) : ModalidadVentaPredioArt1771 :=
  if expresaCabidaOMedidas && !clausulaSinDiferenciaPrecio then .porCabida
  else .cuerpoCierto

/-- Art. 1772 CC: diferencia de cabida con umbral de una décima parte (`1000` bps = `10 %`) del precio
    de la cabida real/completa. -/
def decimaParteCabidaBpsArt1772 : PuntosBase := ⟨1000⟩

def remedioDiferenciaCabidaArt1772
    (precioCabidaRealOCompleta precioDiferencia : CentavosUSD) (esExceso : Bool) :
    RemedioDiferenciaCabidaArt1772 :=
  if precioDiferencia.valor == 0 then .sinDiferencia
  else
    let superaDecima :=
      decide (precioDiferencia.valor * 10000 > precioCabidaRealOCompleta.valor * decimaParteCabidaBpsArt1772.valor)
    if esExceso then
      if superaDecima then .opcionAumentarODesistirConPerjuicios
      else .aumentarPrecioProporcional
    else
      if superaDecima then .opcionRebajaODesistirConPerjuicios
      else .completarORebajarPrecio

/-- Art. 1773 CC: en venta como cuerpo cierto no hay aumento ni rebaja por cabida, salvo
    señalamiento de linderos con déficit de entrega. -/
def ajustePrecioCuerpoCiertoPermitidoArt1773
    (conSenalamientoLinderos entregoTodoComprendidoEnLinderos : Bool) : Bool :=
  conSenalamientoLinderos && !entregoTodoComprendidoEnLinderos

/-- Art. 1774 CC: acciones por diferencia de cabida o linderos expiran en `1` año desde la entrega. -/
def aniosExpiracionAccionCabidaArt1774 : Anios := ⟨1⟩

def accionCabidaVigenteArt1774 (aniosDesdeEntrega : Anios) : Bool :=
  decide (aniosDesdeEntrega.valor ≤ aniosExpiracionAccionCabidaArt1774.valor)

/-- Art. 1779 CC: vendedor obligado a sanear evicción por causa anterior a la venta salvo pacto. -/
def obligadoSanearEviccionArt1779
    (causaAnteriorAVenta pactoExencionSinMalaFe : Bool) : Bool :=
  causaAnteriorAVenta && !pactoExencionSinMalaFe

/-- Art. 1780 CC: acción de saneamiento es indivisible como amparo y se divide a prorrata en dinero. -/
def accionSaneamientoDivisibleArt1780 (yaSucedioIndemnizacionEnDinero : Bool) : Bool :=
  yaSucedioIndemnizacionEnDinero

/-- Art. 1781 CC: comprador demandado puede accionar saneamiento contra el tradente anterior del vendedor. -/
def puedeDemandarTerceroAnteSaneamientoArt1781
    (compradorDemandado vendedorTeniaAccionContraTercero : Bool) : Bool :=
  compradorDemandado && vendedorTeniaAccionContraTercero

/-- Art. 1782 CC: nulidad del pacto de exención de evicción si hubo mala fe del vendedor. -/
def pactoExencionEviccionValidoArt1782 (malaFeVendedor : Bool) : Bool :=
  !malaFeVendedor

/-- Art. 1783 CC: necesidad de citar al vendedor y defensa propia del comprador si aquél no comparece. -/
def responsableEviccionTrasCitacionArt1783
    (citoAlVendedor vendedorComparecio compradorOmitioDefensaPropia : Bool) : Bool :=
  citoAlVendedor && (vendedorComparecio || !compradorOmitioDefensaPropia)

/-- Art. 1784 CC: comprador puede siempre intervenir para conservar sus derechos aunque comparezca vendedor. -/
def intervencionCompradorEnEviccionArt1784 (_vendedorComparecio : Bool) : Bool :=
  true

/-- Art. 1785 CC: si vendedor se allana al saneamiento, comprador que defiende por sí no cobra costas
    ni frutos satisfechos durante la defensa. -/
def reembolsoCostasYFrutosTrasAllanamientoArt1785 (vendedorSeAllanoSinOponerDefensa : Bool) : Bool :=
  !vendedorSeAllanoSinOponerDefensa

/-- Art. 1786 CC: cesa saneamiento por arbitraje sin consentimiento con fallo adverso o pérdida de
    posesión por culpa del comprador. -/
def cesaSaneamientoEviccionArt1786
    (arbitrajeSinConsentimientoConFalloAdverso perdioPosesionPorCulpaComprador : Bool) : Bool :=
  arbitrajeSinConsentimientoConFalloAdverso || perdioPosesionPorCulpaComprador

/-- Art. 1787 CC: los cinco rubros del saneamiento de evicción (con reserva del Art. 1785). -/
def incluyeRubroEviccionArt1787 (r : RubroSaneamientoEviccionArt1787) (aplicaArt1785 : Bool) : Bool :=
  match r with
  | .valorFrutosRestituidos => !aplicaArt1785
  | .costasDemandaEviccion => !aplicaArt1785
  | _ => true

/-- Art. 1788 CC: descuento del precio a restituir por deterioros de los que el comprador sacó provecho. -/
def restitucionPrecioConDescuentoArt1788
    (precioCompra valorProvechoDeterioros : CentavosUSD) : CentavosUSD :=
  ⟨precioCompra.valor - valorProvechoDeterioros.valor⟩

/-- Art. 1789 CC: mejoras necesarias/útiles (salvo condena al reivindicante) y voluptuarias si mala fe. -/
def debeReembolsarMejorasEviccionArt1789
    (esNecesariaOUtil esVoluptuaria abonadasPorEvictor vendedorMalaFe : Bool) : Bool :=
  (esNecesariaOUtil && !abonadasPorEvictor) || (esVoluptuaria && vendedorMalaFe)

/-- Art. 1790 CC: aumento de valor por causas naturales/tiempo topado en la cuarta parte (`2500` bps)
    del precio de venta, salvo mala fe del vendedor. -/
def cuartaParteAumentoValorBpsArt1790 : PuntosBase := ⟨2500⟩

def topeAbonoAumentoNaturalArt1790
    (precioVenta aumentoNatural : CentavosUSD) (vendedorMalaFe : Bool) : CentavosUSD :=
  if vendedorMalaFe then aumentoNatural
  else
    let tope := aplicarPuntosBase precioVenta.valor cuartaParteAumentoValorBpsArt1790
    ⟨Nat.min aumentoNatural.valor tope⟩

/-- Art. 1791 CC: en ventas forzadas por autoridad de la justicia sólo se restituye el precio producido. -/
def indemnizacionVentaForzadaArt1791
    (esVentaForzadaJudicial : Bool) (precioProducido indemnizacionTotal : CentavosUSD) : CentavosUSD :=
  if esVentaForzadaJudicial then precioProducido else indemnizacionTotal

/-- Art. 1792 CC: pacto de exención no exime de restituir precio íntegro salvo compra a sabiendas de
    ser ajena o asunción expresa del peligro específico; evicción parcial esencial da rescisión. -/
def obligaRestitucionPrecioConExencionArt1792
    (sabiaQueEraAjena asumioExpresamentePeligroEspecifico : Bool) : Bool :=
  !sabiaQueEraAjena && !asumioExpresamentePeligroEspecifico

def procedeRescisionEviccionParcialArt1792 (parteEvictaEsencialParaCompra : Bool) : Bool :=
  parteEvictaEsencialParaCompra

/-- Art. 1793 CC: tras rescisión por evicción parcial, comprador restituye parte no evicta como
    poseedor de buena fe salvo prueba en contrario. -/
def efectosRescisionEviccionParcialArt1793
    (rescindidaPorEviccionParcial pruebaMalaFeComprador : Bool) : Bool × Bool :=
  (rescindidaPorEviccionParcial, !pruebaMalaFeComprador)

/-- Art. 1794 CC: si parte evicta no es esencial o no se pide rescisión, procede saneamiento parcial. -/
def procedeSaneamientoParcialArt1794
    (parteEvictaEsencial pidioRescision : Bool) : Bool :=
  !parteEvictaEsencial || !pidioRescision

/-- Art. 1795 CC: sentencia que niega evicción exime de perjuicios salvo hecho o culpa del vendedor. -/
def indemnizaPorDemandaSinEviccionArt1795
    (sentenciaNegoEviccion demandaImputableAVendedor : Bool) : Bool :=
  sentenciaNegoEviccion && demandaImputableAVendedor

/-- Art. 1796 CC: prescripción de la acción de saneamiento por evicción en `4` años desde sentencia o
    restitución de la cosa. -/
def aniosPrescripcionEviccionArt1796 : Anios := ⟨4⟩

def accionEviccionVigenteArt1796 (aniosDesdeSentenciaORestitucion : Anios) : Bool :=
  decide (aniosDesdeSentenciaORestitucion.valor ≤ aniosPrescripcionEviccionArt1796.valor)

/-- Art. 1798 CC: los tres requisitos acumulativos de los vicios redhibitorios. -/
def esVicioRedhibitorioArt1798
    (existiaAlTiempoVenta impideOHaceImperfectoUso noManifestadoEIgnoradoSinNegligenciaGrave : Bool) : Bool :=
  existiaAlTiempoVenta && impideOHaceImperfectoUso && noManifestadoEIgnoradoSinNegligenciaGrave

/-- Art. 1799 CC: pacto de exención de vicios ocultos no cubre los conocidos y no informados por vendedor. -/
def saneamientoVicioConPactoExencionArt1799
    (vendedorConociaVicio dioNoticiaAlComprador : Bool) : Bool :=
  vendedorConociaVicio && !dioNoticiaAlComprador

/-- Art. 1800 CC: el comprador elige entre rescisión o rebaja del precio. -/
def eleccionCompradorRedhibitoriaArt1800 (prefiereRescision : Bool) : ObjetoAccionRedhibitoriaArt1797 :=
  if prefiereRescision then .rescisionVenta else .rebajaProporcionalPrecio

/-- Art. 1801 CC: indemnización de perjuicios sólo si vendedor conocía o debía conocer por oficio. -/
def indemnizacionPerjuiciosRedhibitoriaArt1801
    (vendedorConociaVicio debiaConocerPorOficio : Bool) : Bool :=
  vendedorConociaVicio || debiaConocerPorOficio

/-- Art. 1802 CC: perecimiento de la cosa viciosa conserva rebaja; si perece por el vicio inherente,
    aplica responsabilidad del Art. 1801. -/
def conservaDerechoPorPerecimientoVicioArt1802
    (perecioPorVicioInherente vendedorConociaODebiaConocer : Bool) : Bool × Bool :=
  (true, perecioPorVicioInherente && vendedorConociaODebiaConocer)

/-- Art. 1803 CC: las partes pueden pactar como redhibitorios vicios que naturalmente no lo son. -/
def vicioConvencionalRedhibitorioArt1803 (pactadoComoRedhibitorio : Bool) : Bool :=
  pactadoComoRedhibitorio

/-- Art. 1804 CC: venta conjunta sólo rescinde cosa viciosa, salvo que sin ella no se compraría el conjunto. -/
def alcanceRedhibitoriaConjuntaArt1804 (noHabriaCompradoConjuntoSinCosa : Bool) : Bool :=
  noHabriaCompradoConjuntoSinCosa

/-- Art. 1805 CC: ventas forzadas excluyen redhibitoria salvo ocultamiento doloso/culpable tras petición. -/
def procedeRedhibitoriaVentaForzadaArt1805
    (noDebiaIgnorarVicios noDeclaroAPeticionComprador : Bool) : Bool :=
  noDebiaIgnorarVicios && noDeclaroAPeticionComprador

/-- Art. 1806 CC: acción redhibitoria dura `6` meses en muebles y `1` año (`12` meses) en bienes raíces
    desde la entrega real (salvo estipulación/ley especial). -/
def mesesRedhibitoriaMueblesArt1806 : Meses := ⟨6⟩
def mesesRedhibitoriaRaicesArt1806 : Meses := ⟨12⟩

def accionRedhibitoriaEnPlazoArt1806
    (tipo : TipoBienRedhibitoriaArt1806) (mesesDesdeEntrega : Meses) : Bool :=
  match tipo with
  | .mueble => decide (mesesDesdeEntrega.valor ≤ mesesRedhibitoriaMueblesArt1806.valor)
  | .bienRaiz => decide (mesesDesdeEntrega.valor ≤ mesesRedhibitoriaRaicesArt1806.valor)

/-- Art. 1807 CC: prescrita acción redhibitoria, subsiste derecho a pedir rebaja e indemnización. -/
def conservaAccionRebajaTrasPrescripcionArt1807 (_prescribioRedhibitoria : Bool) : Bool :=
  true

/-- Art. 1808 CC: vicios sin gravedad del Art. 1798.2 sólo dan derecho a rebaja del precio, no rescisión. -/
def soloProcedeRebajaPorVicioMenorArt1808 (tieneImportanciaArt1798Num2 : Bool) : Bool :=
  !tieneImportanciaArt1798Num2

/-- Art. 1809 CC: prescripción de acción de rebaja del precio: `12` meses muebles y `18` meses raíces. -/
def mesesRebajaMueblesArt1809 : Meses := ⟨12⟩
def mesesRebajaRaicesArt1809 : Meses := ⟨18⟩

def accionRebajaEnPlazoArt1809
    (tipo : TipoBienRedhibitoriaArt1806) (mesesDesdeEntrega : Meses) : Bool :=
  match tipo with
  | .mueble => decide (mesesDesdeEntrega.valor ≤ mesesRebajaMueblesArt1809.valor)
  | .bienRaiz => decide (mesesDesdeEntrega.valor ≤ mesesRebajaRaicesArt1809.valor)

/-- Art. 1810 CC: remesa a lugar distante: `12` meses desde entrega al consignatario + emplazamiento,
    si comprador pudo ignorar vicio sin negligencia. -/
def mesesRebajaRemesaDistanteArt1810 : Meses := ⟨12⟩

def accionRebajaRemesaDistanteEnPlazoArt1810
    (mesesDesdeEntregaConsignatario mesesEmplazamiento : Meses) (ignoroSinNegligencia : Bool) : Bool :=
  ignoroSinNegligencia &&
  decide (mesesDesdeEntregaConsignatario.valor ≤ mesesRebajaRemesaDistanteArt1810.valor + mesesEmplazamiento.valor)

/-- Art. 1811 CC: principal obligación del comprador es pagar el precio convenido. -/
def obligacionPrincipalCompradorArt1811 (precioPagado priceAcordado : CentavosUSD) : Bool :=
  decide (precioPagado.valor ≥ priceAcordado.valor)

/-- Art. 1812 CC: autorización de depósito judicial del precio ante turbación posesoria o acción real
    no informada antes de perfeccionarse el contrato. -/
def puedeDepositarPrecioJudicialmenteArt1812
    (turbadoEnPosesion existeAccionRealNoInformada autorizacionJuez : Bool) : Bool :=
  autorizacionJuez && (turbadoEnPosesion || existeAccionRealNoInformada)

/-- Art. 1813 CC: remedios ante mora de pago y derecho del demandado a consignar hasta causa a prueba. -/
def remediosMoraPagoCompradorArt1813 (exigeResolucion : Bool) : RemedioMoraPagoArt1813 :=
  if exigeResolucion then .resolucionVentaConPerjuicios
  else .exigirPrecioConPerjuicios

def consignacionEnJuicioResolucionValidaArt1813
    (consignoCapitalEIntereses antesDeRecibirCausaAPrueba : Bool) : Bool :=
  consignoCapitalEIntereses && antesDeRecibirCausaAPrueba

/-- Art. 1814 CC: reserva de dominio hasta pago sólo surte demanda alternativa y respeta enajenaciones
    al pagarse el precio. -/
def efectoClausulaReservaDominioArt1814 (pagoPrecioPosteriormente : Bool) : Bool :=
  pagoPrecioPosteriormente

/-- Art. 1815 CC: efectos de resolución por no pago: arras, frutos y calificación salvo menoscabo fortuito. -/
def efectosResolucionFaltaPagoArt1815 (menoscaboFortunaSinCulpa : Bool) : Bool :=
  !menoscaboFortunaSinCulpa

/-- Art. 1816 CC: contra terceros poseedores, si escritura expresa precio pagado sólo cabe nulidad o falsificación. -/
def accionContraTercerosConEscrituraPagadaArt1816
    (escrituraExpresaPago pruebaNulidadOFalsificacion : Bool) : Bool :=
  !escrituraExpresaPago || pruebaNulidadOFalsificacion

/-- Art. 1818 CC: pacto comisorio no priva al vendedor de la elección de acciones del Art. 1813. -/
def pactoComisorioConservaEleccionArt1818 (_existePactoComisorio : Bool) : Bool :=
  true

/-- Art. 1819 CC: pacto comisorio con resolución ipso facto: comprador hace subsistir pagando en `24` horas
    subsiguientes a la notificación judicial de la demanda. -/
def horasSubsanacionPactoComisorioArt1819 : Horas := ⟨24⟩

def subsisteContratoPactoComisorioArt1819
    (horasDesdeNotificacion : Horas) (pagoPrecioCompleto : Bool) : Bool :=
  pagoPrecioCompleto && decide (horasDesdeNotificacion.valor ≤ horasSubsanacionPactoComisorioArt1819.valor)

/-- Art. 1820 CC: pacto comisorio prescribe en el plazo prefijado si no excede de `4` años, o en `4` años
    como tope máximo desde la fecha del contrato. -/
def maxAniosPactoComisorioArt1820 : Anios := ⟨4⟩

def plazoEfectivoPactoComisorioAniosArt1820 (plazoEstipulado : Anios) : Anios :=
  if plazoEstipulado.valor == 0 then maxAniosPactoComisorioArt1820
  else ⟨Nat.min plazoEstipulado.valor maxAniosPactoComisorioArt1820.valor⟩

def pactoComisorioVigenteArt1820 (plazoEstipulado aniosDesdeContrato : Anios) : Bool :=
  decide (aniosDesdeContrato.valor ≤ (plazoEfectivoPactoComisorioAniosArt1820 plazoEstipulado).valor)

/-- Art. 1823 CC: prestaciones mutuas en retroventa (accesiones naturales, deterioros, expensas necesarias). -/
def prestacionesMutuasRetroventaArt1823
    (expensaNecesaria expensaUtilOVoluptuaria consentida : Bool) : Bool :=
  expensaNecesaria || (expensaUtilOVoluptuaria && consentida)

/-- Art. 1824 CC: prohibición de cesión del derecho de retroventa. -/
def cesionDerechoRetroventaValidaArt1824 (esCesionRetroventa : Bool) : Bool :=
  !esCesionRetroventa

/-- Art. 1825 CC: acción de retroventa máximo `4` años; noticia anticipada mínima `6` meses en raíces o
    `15` días en muebles; cosa fructífera tras próxima percepción. -/
def maxAniosRetroventaArt1825 : Anios := ⟨4⟩
def mesesAvisoRetroventaRaicesArt1825 : Meses := ⟨6⟩
def diasAvisoRetroventaMueblesArt1825 : Dias := ⟨15⟩

def retroventaEjercidaValidamenteArt1825
    (aniosDesdeContrato : Anios) (tipo : TipoBienRedhibitoriaArt1806)
    (mesesAvisoRaiz : Meses) (diasAvisoMueble : Dias) : Bool :=
  let enPlazo := decide (aniosDesdeContrato.valor ≤ maxAniosRetroventaArt1825.valor)
  let avisoSuficiente := match tipo with
    | .bienRaiz => decide (mesesAvisoRaiz.valor ≥ mesesAvisoRetroventaRaicesArt1825.valor)
    | .mueble => decide (diasAvisoMueble.valor ≥ diasAvisoRetroventaMueblesArt1825.valor)
  enPlazo && avisoSuficiente

/-- Art. 1826 CC: pacto de mejor comprador hasta `1` año, salvo allanamiento del comprador a igualar mejora. -/
def maxAniosPactoMejorCompradorArt1826 : Anios := ⟨1⟩

def resuelvePorMejorCompradorArt1826
    (aniosDesdeContrato : Anios) (existeMejorOferta compradorSeAllanaAMejorar : Bool) : Bool :=
  decide (aniosDesdeContrato.valor ≤ maxAniosPactoMejorCompradorArt1826.valor) &&
  existeMejorOferta && !compradorSeAllanaAMejorar

/-- Art. 1827 CC: otros pactos accesorios lícitos permitidos. -/
def pactoAccesorioVentaValidoArt1827 (esLicito : Bool) : Bool :=
  esLicito

/-- Art. 1828 CC: compraventa puede rescindirse por lesión enorme cuando concurren presupuestos legales. -/
def procedeRescisionLesionEnormeArt1828 (existeLesionEnormeLegal noExcluidaPorLey : Bool) : Bool :=
  existeLesionEnormeLegal && noExcluidaPorLey

/-- Art. 1829 CC: lesión enorme del vendedor (`precio < justoPrecio / 2`) y del comprador
    (`justoPrecio < precio / 2`) al tiempo del contrato. -/
def sufreLesionEnormeVendedorArt1829 (precioRecibido justoPrecio : CentavosUSD) : Bool :=
  decide (precioRecibido.valor * 2 < justoPrecio.valor)

def sufreLesionEnormeCompradorArt1829 (precioPagado justoPrecio : CentavosUSD) : Bool :=
  decide (justoPrecio.valor * 2 < precioPagado.valor)

/-- Art. 1830 CC: opción de completar justo precio menos `1/10` (`1000` bps) o restituir exceso sobre
    justo precio más `1/10` (`1000` bps). -/
def decimaParteLesionBpsArt1830 : PuntosBase := ⟨1000⟩

def montoCompletarCompradorLesionArt1830 (justoPrecio precioPagado : CentavosUSD) : CentavosUSD :=
  let justoMenosDecima := justoPrecio.valor - aplicarPuntosBase justoPrecio.valor decimaParteLesionBpsArt1830
  ⟨justoMenosDecima - precioPagado.valor⟩

def montoRestituirVendedorLesionArt1830 (precioRecibido justoPrecio : CentavosUSD) : CentavosUSD :=
  let justoMasDecima := justoPrecio.valor + aplicarPuntosBase justoPrecio.valor decimaParteLesionBpsArt1830
  ⟨precioRecibido.valor - justoMasDecima⟩

/-- Art. 1831 CC: sin lesión enorme en bienes muebles ni ventas por ministerio de la justicia. -/
def excluidaLesionEnormePorNaturalezaArt1831
    (esBienMueble ventaMinisterioJusticia : Bool) : Bool :=
  esBienMueble || ventaMinisterioJusticia

/-- Art. 1832 CC: prohibición de renunciar a lesión enorme y cláusula de donar exceso por no escrita. -/
def clausulaRenunciaLesionValidaArt1832 (esRenunciaODonacionExceso : Bool) : Bool :=
  !esRenunciaODonacionExceso

/-- Art. 1833 CC: pérdida o enajenación extingue rescisión, salvo exceso en reventa reclamable hasta
    justo valor menos `1/10` (`1000` bps). -/
def reclamoExcesoReventaLesionArt1833
    (cosaPerdida compradorEnajeno : Bool) (precioPagado precioReventa justoValor : CentavosUSD) : CentavosUSD :=
  if cosaPerdida || !compradorEnajeno then ⟨0⟩
  else
    let tope := justoValor.valor - aplicarPuntosBase justoValor.valor decimaParteLesionBpsArt1830
    let exceso := precioReventa.valor - precioPagado.valor
    ⟨Nat.min exceso (tope - precioPagado.valor)⟩

/-- Art. 1834 CC: deterioros en lesión enorme no indemnizables salvo provecho del comprador. -/
def reclamoDeteriorosLesionArt1834 (compradorAprovechoDeterioro : Bool) : Bool :=
  compradorAprovechoDeterioro

/-- Art. 1835 CC: comprador que restituye debe purificar previamente hipotecas y derechos reales. -/
def debePurificarGravamenesArt1835 (constituyoHipotecaODerechoReal : Bool) : Bool :=
  constituyoHipotecaODerechoReal

/-- Art. 1836 CC: acción rescisoria por lesión enorme expira en `4` años desde fecha del contrato. -/
def aniosExpiracionLesionEnormeArt1836 : Anios := ⟨4⟩

def accionLesionEnormeVigenteArt1836 (aniosDesdeContrato : Anios) : Bool :=
  decide (aniosDesdeContrato.valor ≤ aniosExpiracionLesionEnormeArt1836.valor)

/-- Art. 1838 CC: permuta perfecta por consentimiento, salvo bien raíz o derecho sucesorio (escritura pública). -/
def permutaPerfectaArt1838
    (involucraRaizODerechoSucesorio tieneEscrituraPublica consentimientoMutuo : Bool) : Bool :=
  consentimientoMutuo && (!involucraRaizODerechoSucesorio || tieneEscrituraPublica)

/-- Art. 1839 CC: capacidad y licitud del objeto de la permuta idénticas a la compraventa. -/
def permutaObjetoYPartesHabilesArt1839 (cosasVendibles partesHabilesParaVenta : Bool) : Bool :=
  cosasVendibles && partesHabilesParaVenta

/-- Art. 1840 CC: aplicación de reglas de compraventa a permuta cuando no se opongan a su naturaleza. -/
def aplicacionReglasVentaAPermutaArt1840 (oponeANaturalezaPermuta : Bool) : Bool :=
  !oponeANaturalezaPermuta

/-- Art. 1841 CC: cesión de crédito personal surte efecto entre partes por entrega del título. -/
def cesionEfectivaEntrePartesArt1841 (entregoTitulo : Bool) : Bool :=
  entregoTitulo

/-- Art. 1842 CC: oponibilidad al deudor y terceros exige notificación por cesionario o aceptación del deudor. -/
def cesionOponibleADeudorYTercerosArt1842
    (notificadaPorCesionario aceptadaPorDeudor : Bool) : Bool :=
  notificadaPorCesionario || aceptadaPorDeudor

/-- Art. 1843 CC: requisitos formales de notificación privada con exhibición del título. -/
def notificacionCesionFormalmenteValidaArt1843
    (exhibioTitulo anotoTraspaso designoCesionario firmaCedente : Bool) : Bool :=
  exhibioTitulo && anotoTraspaso && designoCesionario && firmaCedente

/-- Art. 1844 CC: notificación notarial con depósito del documento por `24` horas y nota al margen;
    excepción de procesos de titularización bajo COMYF. -/
def horasExhibicionNotarialCesionArt1844 : Horas := ⟨24⟩

def notificacionNotarialOTitularizacionValidaArt1844
    (esTitularizacionCOMYF entregoNotaTraspaso : Bool)
    (horasExhibicionNotaria : Horas)
    (esHipotecario inscritaMargenHipoteca : Bool) : Bool :=
  if esTitularizacionCOMYF then !esHipotecario || inscritaMargenHipoteca
  else
    entregoNotaTraspaso &&
    decide (horasExhibicionNotaria.valor ≥ horasExhibicionNotarialCesionArt1844.valor) &&
    (!esHipotecario || inscritaMargenHipoteca)

/-- Art. 1845 CC: hechos que configuran aceptación del deudor. -/
def configuraAceptacionCesionArt1845 (t : TipoAceptacionCesionArt1845) : Bool :=
  match t with
  | .expresa => true
  | .litisContestacionConCesionario => true
  | .principioPagoAlCesionario => true
  | .otroHechoQueLaSuponga => true

/-- Art. 1846 CC: sin notificación ni aceptación, deudor paga válidamente al cedente y crédito es embargable. -/
def pagoAlCedenteValidoOEmbargableArt1846 (notificadaOAceptada : Bool) : Bool :=
  !notificadaOAceptada

/-- Art. 1847 CC: cesión incluye garantías accesorias pero no excepciones personales del cedente. -/
def alcanceAccesoriosCesionArt1847 (esGarantiaRealOPersonal esExcepcionPersonalCedente : Bool) : Bool :=
  esGarantiaRealOPersonal && !esExcepcionPersonalCedente

/-- Art. 1848 CC: cesión onerosa garantiza existencia del crédito; solvencia presente o futura sólo
    por pacto expreso y hasta monto del precio recibido salvo pacto distinto. -/
def alcanceGarantiaCesionOnerosaArt1848
    (esTituloOneroso pactoExpresoSolvencia pactoSolvenciaFutura : Bool) : Bool × Bool × Bool :=
  (esTituloOneroso, esTituloOneroso && pactoExpresoSolvencia, esTituloOneroso && pactoExpresoSolvencia && pactoSolvenciaFutura)

/-- Art. 1849 CC: exclusión de títulos valores comerciales del título civil de cesión. -/
def aplicaTituloCesionCivilArt1849 (esTituloCambiarioOComercial : Bool) : Bool :=
  !esTituloCambiarioOComercial

/-- Art. 1850 CC: cesión onerosa de herencia/legado sin inventario sólo garantiza calidad de heredero/legatario. -/
def responsabilidadCesionHerenciaSinDetalleArt1850
    (esOnerosa especificoEfectos : Bool) : Bool :=
  esOnerosa && !especificoEfectos

/-- Art. 1851 CC: reembolso de frutos/créditos al cesionario, indemnización de costos al cedente y
    transmisión del derecho de acrecer salvo pacto contrario. -/
def prestacionesCesionHerenciaArt1851
    (aprovechoFrutosOCreditos pactoExcluirAcrecer : Bool) : Bool × Bool :=
  (aprovechoFrutosOCreditos, !pactoExcluirAcrecer)

/-- Art. 1853 CC: aplicación uniforme de cesión litigiosa en venta/permuta y persiga cedente o cesionario. -/
def regimenLitigiosoAplicaPorTituloOSujetoArt1853 (esVentaOPermuta : Bool) : Bool :=
  esVentaOPermuta

/-- Art. 1854 CC: retracto litigioso del deudor (pagar sólo valor dado + intereses), salvo 6 excepciones. -/
def deudorPuedeEjercerRetractoLitigiosoArt1854 (ex : ExcepcionRetractoLitigiosoArt1854) : Bool :=
  match ex with
  | .ninguna => true
  | _ => false

/-- Art. 1855 CC: límite de `9` días desde notificación del decreto de ejecución de sentencia para retracto. -/
def diasCaducidadRetractoLitigiosoArt1855 : Dias := ⟨9⟩

def retractoLitigiosoEnPlazoArt1855 (diasDesdeNotificacionDecreto : Dias) : Bool :=
  decide (diasDesdeNotificacionDecreto.valor ≤ diasCaducidadRetractoLitigiosoArt1855.valor)

/-- Art. 1857 CC: bienes susceptibles de arrendamiento (no consumibles, no prohibidos, no habitación/uso). -/
def cosaSusceptibleDeArrendamientoArt1857
    (consumiblePorUso prohibidaPorLey esDerechoHabitacionOUso : Bool) : Bool :=
  !consumiblePorUso && !prohibidaPorLey && !esDerechoHabitacionOUso

/-- Art. 1858 CC: calificación de renta como precio pagado periódicamente. -/
def esRentaPeriodicaArt1858 (f : FormaPrecioArrendamientoArt1858) (pagoPeriodico : Bool) : Bool :=
  match f with
  | .dinero => pagoPeriodico
  | .frutosCantidadDeterminada => pagoPeriodico
  | .frutosCuotaCosecha => pagoPeriodico

/-- Art. 1861 CC: validez de entrega de cosa arrendada bajo cualquier forma de tradición legal. -/
def entregaArriendoValidaArt1861 (esFormaTradicionLegal : Bool) : Bool :=
  esFormaTradicionLegal

/-- Art. 1862 CC: arrepentimiento antes de firma si se pactó escritura, salvo entrega de la cosa. -/
def puedeArrepentirseAntesEscrituraArriendoArt1862
    (pactoEscritura firmaOtorgada cosaEntregada : Bool) : Bool :=
  pactoEscritura && !firmaOtorgada && !cosaEntregada

/-- Art. 1863 CC: prelación entre dos arrendatarios de una misma cosa. -/
def arrendatarioPreferidoArt1863
    (entregoAPrimero entregoASegundo : Bool) : PreferenciaArrendatariosArt1863 :=
  if entregoAPrimero then .primeroConEntrega
  else if entregoASegundo then .segundoConEntregaSinPrimero
  else .ningunoConEntregaPrevaleceTituloAnterior

/-- Art. 1866 CC: imposibilidad de entrega por hecho/culpa genera desistimiento + indemnización salvo
    conocimiento del arrendatario o fuerza mayor/caso fortuito. -/
def indemnizacionImposibilidadEntregaArriendoArt1866
    (imposibilidadPorCulpaArrendador conocidaPorArrendatario esFuerzaMayorOCasoFortuito : Bool) : Bool :=
  imposibilidadPorCulpaArrendador && !conocidaPorArrendatario && !esFuerzaMayorOCasoFortuito

/-- Art. 1867 CC: mora de entregar genera perjuicios y desistimiento si disminuye notablemente utilidad. -/
def remedioMoraEntregaArriendoArt1867
    (moraPorCulpa disminuyoNotablementeUtilidad esFuerzaMayor : Bool) : Bool × Bool :=
  (moraPorCulpa && !esFuerzaMayor, moraPorCulpa && disminuyoNotablementeUtilidad && !esFuerzaMayor)

/-- Art. 1868 CC: distribución de reparaciones necesarias vs. locativas entre arrendador y arrendatario. -/
def correspondeReparacionAlArrendadorArt1868
    (t : TipoReparacionArriendoArt1868) (pactoContrario : Bool) : Bool :=
  if pactoContrario then false
  else match t with
    | .necesariaNoLocativa => true
    | .locativaPorFuerzaMayorOMalaCalidad => true
    | .locativaOrdinaria => false

/-- Art. 1869 CC: prohibición de variar forma salvo reparación urgente no diferible (con rebaja/terminación). -/
def reparacionUrgenteArrendadorPermitidaArt1869
    (consentimientoArrendatario reparacionNoDiferibleSinGraveInconveniente : Bool) : Bool :=
  consentimientoArrendatario || reparacionNoDiferibleSinGraveInconveniente

/-- Art. 1870 CC: turbación por el arrendador o dependientes fuera del Art. 1869 obliga a indemnizar. -/
def indemnizacionTurbacionArrendadorArt1870
    (turbacionPorArrendadorOAlguienQuePuedeVedar amparadaEnArt1869 : Bool) : Bool :=
  turbacionPorArrendadorOAlguienQuePuedeVedar && !amparadaEnArt1869

/-- Art. 1871 CC: turbación por terceros (vías de hecho vs. derecho anterior y alcance de lucro cesante). -/
def remedioTurbacionTerceroArriendoArt1871
    (esPretensionDerechoAnterior causaConocidaODebidaConocerArrendador : Bool) : Bool × Bool :=
  (esPretensionDerechoAnterior, esPretensionDerechoAnterior && causaConocidaODebidaConocerArrendador)

/-- Art. 1872 CC: deber de noticia del arrendatario ante acción de derecho de tercero. -/
def responsabilidadAvisoTurbacionTerceroArt1872 (omitioODilatoAvisoCulpablemente : Bool) : Bool :=
  omitioODilatoAvisoCulpablemente

/-- Art. 1873 CC: terminación por mal estado que impide uso sin culpa del arrendatario. -/
def procedeTerminacionPorMalEstadoArt1873
    (impideUsoTotal culpaArrendatario : Bool) : Bool :=
  impideUsoTotal && !culpaArrendatario

/-- Art. 1874 CC: daño emergente por causa anterior y lucro cesante si arrendador conocía/debía prever. -/
def alcanceIndemnizacionVicioArriendoArt1874
    (causaAnteriorAlContrato arrendadorConociaODebiaPrever : Bool) : Bool × Bool :=
  (causaAnteriorAlContrato, causaAnteriorAlContrato && arrendadorConociaODebiaPrever)

/-- Art. 1875 CC: pérdida de indemnización si contrató a sabiendas, negligencia grave o renuncia expresa. -/
def pierdeIndemnizacionPorVicioArriendoArt1875
    (contratoASabiendasSinSaneamiento ignoroConGraveNegligencia renuncioExpresamente : Bool) : Bool :=
  contratoASabiendasSinSaneamiento || ignoroConGraveNegligencia || renuncioExpresamente

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque17 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1766", categoria := .regla_derrotable, resumen := "Obligación de entrega inmediata o a plazo, remedios por retardo y excepción de insolvencia del comprador.", funcionesAsociadas := ["entregaCosaVendidaExigibleArt1766", "remedioRetardoEntregaArt1766"] }
  , { unidadId := "art-1767", categoria := .regla_determinista, resumen := "Mora del comprador en recibir: abono de almacenaje y responsabilidad limitada a dolo o culpa grave.", funcionesAsociadas := ["efectosMoraRecibirCompradorArt1767"] }
  , { unidadId := "art-1768", categoria := .regla_determinista, resumen := "Obligación del vendedor de entregar exactamente lo que expresa el contrato.", funcionesAsociadas := ["entregaConformeContratoArt1768"] }
  , { unidadId := "art-1769", categoria := .regla_determinista, resumen := "Venta de hembra comprende naturalmente la cría en vientre o lactante, no la autónoma.", funcionesAsociadas := ["ventaHembraComprendeCriaArt1769"] }
  , { unidadId := "art-1770", categoria := .regla_determinista, resumen := "Venta de finca comprende accesorios reputados inmuebles según Arts. 588 y ss.", funcionesAsociadas := ["ventaFincaComprendeAccesoriosArt1770"] }
  , { unidadId := "art-1771", categoria := .definicion, resumen := "Distinción entre venta de predio rústico con relación a su cabida o como cuerpo cierto.", funcionesAsociadas := ["ModalidadVentaPredioArt1771", "esVentaPorCabidaArt1771"] }
  , { unidadId := "art-1772", categoria := .regla_determinista, resumen := "Efectos de cabida mayor o menor que la declarada con umbral de la décima parte (10 %) del precio.", funcionesAsociadas := ["decimaParteCabidaBpsArt1772", "remedioDiferenciaCabidaArt1772"] }
  , { unidadId := "art-1773", categoria := .regla_derrotable, resumen := "Venta como cuerpo cierto sin ajuste de precio, salvo señalamiento de linderos.", funcionesAsociadas := ["ajustePrecioCuerpoCiertoPermitidoArt1773"] }
  , { unidadId := "art-1774", categoria := .regla_determinista, resumen := "Expiración al cabo de 1 año desde la entrega de las acciones por cabida o linderos.", funcionesAsociadas := ["aniosExpiracionAccionCabidaArt1774", "accionCabidaVigenteArt1774"] }
  , { unidadId := "art-1775", categoria := .no_operativa, resumen := "Remisión extensiva de las reglas de cabida a conjuntos de efectos o mercaderías.", funcionesAsociadas := [] }
  , { unidadId := "art-1776", categoria := .no_operativa, resumen := "Remisión a la acción de lesión enorme en concurrencia con las reglas de cabida.", funcionesAsociadas := [] }
  , { unidadId := "art-1777", categoria := .definicion, resumen := "Definición de los dos objetos de la obligación de saneamiento: evicción y vicios redhibitorios.", funcionesAsociadas := ["ObjetoSaneamientoArt1777"] }
  , { unidadId := "art-1778", categoria := .definicion, resumen := "Definición de evicción por privación total o parcial mediante sentencia judicial.", funcionesAsociadas := ["RubroSaneamientoEviccionArt1787"] }
  , { unidadId := "art-1779", categoria := .regla_derrotable, resumen := "Obligación de sanear evicciones de causa anterior a la venta, salvo estipulación contraria.", funcionesAsociadas := ["obligadoSanearEviccionArt1779"] }
  , { unidadId := "art-1780", categoria := .regla_determinista, resumen := "Indivisibilidad de la acción de amparo y divisibilidad a prorrata en indemnización pecuniaria.", funcionesAsociadas := ["accionSaneamientoDivisibleArt1780"] }
  , { unidadId := "art-1781", categoria := .regla_determinista, resumen := "Acción directa de saneamiento del comprador contra el tercero tradente de su vendedor.", funcionesAsociadas := ["puedeDemandarTerceroAnteSaneamientoArt1781"] }
  , { unidadId := "art-1782", categoria := .regla_determinista, resumen := "Nulidad del pacto de exención del saneamiento de evicción cuando medió mala fe del vendedor.", funcionesAsociadas := ["pactoExencionEviccionValidoArt1782"] }
  , { unidadId := "art-1783", categoria := .regla_determinista, resumen := "Carga de citación al vendedor y responsabilidad por evicción tras incomparecencia.", funcionesAsociadas := ["responsableEviccionTrasCitacionArt1783"] }
  , { unidadId := "art-1784", categoria := .regla_determinista, resumen := "Seguimiento contra el vendedor compareciente y facultad de intervención del comprador.", funcionesAsociadas := ["intervencionCompradorEnEviccionArt1784"] }
  , { unidadId := "art-1785", categoria := .regla_determinista, resumen := "Allanamiento del vendedor sin defensa: comprador defiende por sí sin recobrar costas ni frutos.", funcionesAsociadas := ["reembolsoCostasYFrutosTrasAllanamientoArt1785"] }
  , { unidadId := "art-1786", categoria := .regla_determinista, resumen := "Causales de cesación de la obligación de sanear por arbitraje inconsulto o culpa posesoria.", funcionesAsociadas := ["cesaSaneamientoEviccionArt1786"] }
  , { unidadId := "art-1787", categoria := .definicion, resumen := "Enumeración taxativa de los cinco rubros que comprende el saneamiento de evicción.", funcionesAsociadas := ["RubroSaneamientoEviccionArt1787", "incluyeRubroEviccionArt1787"] }
  , { unidadId := "art-1788", categoria := .regla_determinista, resumen := "Descuento en restitución del precio por deterioros aprovechados por el comprador.", funcionesAsociadas := ["restitucionPrecioConDescuentoArt1788"] }
  , { unidadId := "art-1789", categoria := .regla_determinista, resumen := "Reembolso de mejoras necesarias y útiles, y de voluptuarias si hubo mala fe del vendedor.", funcionesAsociadas := ["debeReembolsarMejorasEviccionArt1789"] }
  , { unidadId := "art-1790", categoria := .regla_determinista, resumen := "Tope de la cuarta parte (25 %) en aumento de valor natural o temporal, salvo mala fe.", funcionesAsociadas := ["cuartaParteAumentoValorBpsArt1790", "topeAbonoAumentoNaturalArt1790"] }
  , { unidadId := "art-1791", categoria := .regla_determinista, resumen := "Limitación en ventas forzadas judiciales a la sola restitución del precio producido.", funcionesAsociadas := ["indemnizacionVentaForzadaArt1791"] }
  , { unidadId := "art-1792", categoria := .regla_derrotable, resumen := "Subsistencia de restitución del precio pese a pacto de exención y rescisión por evicción parcial.", funcionesAsociadas := ["obligaRestitucionPrecioConExencionArt1792", "procedeRescisionEviccionParcialArt1792"] }
  , { unidadId := "art-1793", categoria := .regla_determinista, resumen := "Efectos de la rescisión por evicción parcial y presunción de buena fe en restitución.", funcionesAsociadas := ["efectosRescisionEviccionParcialArt1793"] }
  , { unidadId := "art-1794", categoria := .regla_determinista, resumen := "Procedencia del saneamiento parcial cuando no hay rescisión o la parte evicta es menor.", funcionesAsociadas := ["procedeSaneamientoParcialArt1794"] }
  , { unidadId := "art-1795", categoria := .regla_derrotable, resumen := "Exención de perjuicios cuando la sentencia niega evicción, salvo culpa del vendedor.", funcionesAsociadas := ["indemnizaPorDemandaSinEviccionArt1795"] }
  , { unidadId := "art-1796", categoria := .regla_determinista, resumen := "Prescripción en 4 años de la acción de saneamiento por evicción desde sentencia o restitución.", funcionesAsociadas := ["aniosPrescripcionEviccionArt1796", "accionEviccionVigenteArt1796"] }
  , { unidadId := "art-1797", categoria := .definicion, resumen := "Definición de la acción redhibitoria para rescisión o rebaja proporcional por vicios ocultos.", funcionesAsociadas := ["ObjetoAccionRedhibitoriaArt1797"] }
  , { unidadId := "art-1798", categoria := .regla_determinista, resumen := "Tres calidades copulativas constitutivas de los vicios redhibitorios.", funcionesAsociadas := ["esVicioRedhibitorioArt1798"] }
  , { unidadId := "art-1799", categoria := .regla_derrotable, resumen := "Responsabilidad por vicios ocultos conocidos y silenciados pese a pacto de exención.", funcionesAsociadas := ["saneamientoVicioConPactoExencionArt1799"] }
  , { unidadId := "art-1800", categoria := .regla_determinista, resumen := "Derecho de elección del comprador entre rescisión de venta o rebaja del precio.", funcionesAsociadas := ["eleccionCompradorRedhibitoriaArt1800"] }
  , { unidadId := "art-1801", categoria := .regla_determinista, resumen := "Indemnización de perjuicios cuando vendedor conocía o debía conocer los vicios por oficio.", funcionesAsociadas := ["indemnizacionPerjuiciosRedhibitoriaArt1801"] }
  , { unidadId := "art-1802", categoria := .regla_determinista, resumen := "Conservación del derecho a rebaja aun tras perecimiento culposo y regla si perece por el vicio.", funcionesAsociadas := ["conservaDerechoPorPerecimientoVicioArt1802"] }
  , { unidadId := "art-1803", categoria := .regla_determinista, resumen := "Facultad contractual de hacer redhibitorios vicios que naturalmente no lo son.", funcionesAsociadas := ["vicioConvencionalRedhibitorioArt1803"] }
  , { unidadId := "art-1804", categoria := .regla_derrotable, resumen := "Venta conjunta de cosas: acción limitada a la viciosa salvo indivisibilidad negocial.", funcionesAsociadas := ["alcanceRedhibitoriaConjuntaArt1804"] }
  , { unidadId := "art-1805", categoria := .regla_derrotable, resumen := "Improcedencia en ventas forzadas salvo ocultamiento a petición del comprador.", funcionesAsociadas := ["procedeRedhibitoriaVentaForzadaArt1805"] }
  , { unidadId := "art-1806", categoria := .regla_determinista, resumen := "Duración de la acción redhibitoria: 6 meses para muebles y 1 año para bienes raíces.", funcionesAsociadas := ["mesesRedhibitoriaMueblesArt1806", "mesesRedhibitoriaRaicesArt1806", "accionRedhibitoriaEnPlazoArt1806"] }
  , { unidadId := "art-1807", categoria := .regla_determinista, resumen := "Subsistencia del derecho a rebaja de precio y perjuicios tras prescribir la redhibitoria.", funcionesAsociadas := ["conservaAccionRebajaTrasPrescripcionArt1807"] }
  , { unidadId := "art-1808", categoria := .regla_determinista, resumen := "Exclusión de rescisión y limitación a rebaja de precio en vicios ocultos de menor entidad.", funcionesAsociadas := ["soloProcedeRebajaPorVicioMenorArt1808"] }
  , { unidadId := "art-1809", categoria := .regla_determinista, resumen := "Prescripción de la acción de rebaja: 1 año (12 meses) en muebles y 18 meses en raíces.", funcionesAsociadas := ["mesesRebajaMueblesArt1809", "mesesRebajaRaicesArt1809", "accionRebajaEnPlazoArt1809"] }
  , { unidadId := "art-1810", categoria := .regla_determinista, resumen := "Prescripción de 1 año más emplazamiento en compras para remesa a lugar distante.", funcionesAsociadas := ["mesesRebajaRemesaDistanteArt1810", "accionRebajaRemesaDistanteEnPlazoArt1810"] }
  , { unidadId := "art-1811", categoria := .regla_determinista, resumen := "Obligación principal del comprador de pagar el precio convenido.", funcionesAsociadas := ["obligacionPrincipalCompradorArt1811"] }
  , { unidadId := "art-1812", categoria := .regla_derrotable, resumen := "Lugar y tiempo de pago y facultad de depósito judicial del precio ante turbación o acción real.", funcionesAsociadas := ["puedeDepositarPrecioJudicialmenteArt1812"] }
  , { unidadId := "art-1813", categoria := .regla_mixta, resumen := "Mora del comprador en el pago: opción de cobro o resolución y consignación hasta causa a prueba.", funcionesAsociadas := ["remediosMoraPagoCompradorArt1813", "consignacionEnJuicioResolucionValidaArt1813"] }
  , { unidadId := "art-1814", categoria := .regla_determinista, resumen := "Alcance de la cláusula de no transferirse dominio hasta el pago respecto de terceros.", funcionesAsociadas := ["efectoClausulaReservaDominioArt1814"] }
  , { unidadId := "art-1815", categoria := .regla_derrotable, resumen := "Efectos de la resolución por falta de pago sobre arras, frutos y calificación del comprador.", funcionesAsociadas := ["efectosResolucionFaltaPagoArt1815"] }
  , { unidadId := "art-1816", categoria := .regla_determinista, resumen := "Límite contra terceros poseedores y restricción probatoria frente a escritura de pago.", funcionesAsociadas := ["accionContraTercerosConEscrituraPagadaArt1816"] }
  , { unidadId := "art-1817", categoria := .definicion, resumen := "Definición del pacto comisorio expreso por falta de pago del precio.", funcionesAsociadas := ["RemedioMoraPagoArt1813"] }
  , { unidadId := "art-1818", categoria := .regla_determinista, resumen := "Conservación de la elección alternativa de acciones del Art. 1813 pese al pacto comisorio.", funcionesAsociadas := ["pactoComisorioConservaEleccionArt1818"] }
  , { unidadId := "art-1819", categoria := .regla_determinista, resumen := "Pacto comisorio ipso facto: facultad de enervar pagando dentro de 24 horas desde notificación.", funcionesAsociadas := ["horasSubsanacionPactoComisorioArt1819", "subsisteContratoPactoComisorioArt1819"] }
  , { unidadId := "art-1820", categoria := .regla_determinista, resumen := "Prescripción del pacto comisorio en plazo prefijado con tope máximo absoluto de 4 años.", funcionesAsociadas := ["maxAniosPactoComisorioArt1820", "plazoEfectivoPactoComisorioAniosArt1820", "pactoComisorioVigenteArt1820"] }
  , { unidadId := "art-1821", categoria := .definicion, resumen := "Definición del pacto de retroventa y determinación del monto de rescate.", funcionesAsociadas := ["maxAniosRetroventaArt1825"] }
  , { unidadId := "art-1822", categoria := .no_operativa, resumen := "Remisión normativa a los Arts. 1506 y 1507 sobre efectos de la retroventa frente a terceros.", funcionesAsociadas := [] }
  , { unidadId := "art-1823", categoria := .regla_determinista, resumen := "Prestaciones mutuas en retroventa: accesiones, deterioros, expensas necesarias y consentimiento.", funcionesAsociadas := ["prestacionesMutuasRetroventaArt1823"] }
  , { unidadId := "art-1824", categoria := .regla_determinista, resumen := "Prohibición de cesión del derecho que nace del pacto de retroventa.", funcionesAsociadas := ["cesionDerechoRetroventaValidaArt1824"] }
  , { unidadId := "art-1825", categoria := .regla_determinista, resumen := "Tope de 4 años para retroventa y aviso previo mínimo de 6 meses en raíces o 15 días en muebles.", funcionesAsociadas := ["maxAniosRetroventaArt1825", "mesesAvisoRetroventaRaicesArt1825", "diasAvisoRetroventaMueblesArt1825", "retroventaEjercidaValidamenteArt1825"] }
  , { unidadId := "art-1826", categoria := .regla_derrotable, resumen := "Pacto de mejor comprador hasta 1 año con facultad del comprador de igualar la mejora.", funcionesAsociadas := ["maxAniosPactoMejorCompradorArt1826", "resuelvePorMejorCompradorArt1826"] }
  , { unidadId := "art-1827", categoria := .regla_determinista, resumen := "Admisibilidad de otros pactos accesorios lícitos en el contrato de venta.", funcionesAsociadas := ["pactoAccesorioVentaValidoArt1827"] }
  , { unidadId := "art-1828", categoria := .regla_determinista, resumen := "Procedencia general de la rescisión del contrato de compraventa por lesión enorme.", funcionesAsociadas := ["procedeRescisionLesionEnormeArt1828"] }
  , { unidadId := "art-1829", categoria := .regla_determinista, resumen := "Configuración matemática de la lesión enorme del vendedor y comprador (< 1/2 o > 2x justo precio).", funcionesAsociadas := ["sufreLesionEnormeVendedorArt1829", "sufreLesionEnormeCompradorArt1829"] }
  , { unidadId := "art-1830", categoria := .regla_determinista, resumen := "Opción de completar o restituir en lesión enorme con deducción o aumento de una décima parte (10 %).", funcionesAsociadas := ["decimaParteLesionBpsArt1830", "montoCompletarCompradorLesionArt1830", "montoRestituirVendedorLesionArt1830"] }
  , { unidadId := "art-1831", categoria := .regla_determinista, resumen := "Exclusión de la lesión enorme en bienes muebles y en ventas por ministerio de la justicia.", funcionesAsociadas := ["excluidaLesionEnormePorNaturalezaArt1831"] }
  , { unidadId := "art-1832", categoria := .regla_determinista, resumen := "Irrenunciabilidad de la acción por lesión enorme y nulidad de cláusula de donación del exceso.", funcionesAsociadas := ["clausulaRenunciaLesionValidaArt1832"] }
  , { unidadId := "art-1833", categoria := .regla_derrotable, resumen := "Extinción por pérdida o enajenación salvo reclamo de exceso de reventa hasta justo valor menos 10 %.", funcionesAsociadas := ["reclamoExcesoReventaLesionArt1833"] }
  , { unidadId := "art-1834", categoria := .regla_derrotable, resumen := "Irresponsabilidad por deterioros en lesión enorme salvo provecho obtenido por el comprador.", funcionesAsociadas := ["reclamoDeteriorosLesionArt1834"] }
  , { unidadId := "art-1835", categoria := .regla_determinista, resumen := "Obligación previa del comprador que restituye de purificar hipotecas y derechos reales.", funcionesAsociadas := ["debePurificarGravamenesArt1835"] }
  , { unidadId := "art-1836", categoria := .regla_determinista, resumen := "Expiración de la acción rescisoria por lesión enorme en 4 años desde fecha del contrato.", funcionesAsociadas := ["aniosExpiracionLesionEnormeArt1836", "accionLesionEnormeVigenteArt1836"] }
  , { unidadId := "art-1837", categoria := .definicion, resumen := "Definición del contrato de permuta o cambio entre especies o cuerpos ciertos.", funcionesAsociadas := ["permutaPerfectaArt1838"] }
  , { unidadId := "art-1838", categoria := .regla_derrotable, resumen := "Perfección consensual de la permuta salvo exigencia de escritura pública en raíces o sucesiones.", funcionesAsociadas := ["permutaPerfectaArt1838"] }
  , { unidadId := "art-1839", categoria := .regla_determinista, resumen := "Extensión de prohibiciones objetivas y subjetivas de la compraventa a la permuta.", funcionesAsociadas := ["permutaObjetoYPartesHabilesArt1839"] }
  , { unidadId := "art-1840", categoria := .regla_determinista, resumen := "Supletoriedad compatible de reglas de compraventa y consideración recíproca como vendedor.", funcionesAsociadas := ["aplicacionReglasVentaAPermutaArt1840"] }
  , { unidadId := "art-1841", categoria := .regla_determinista, resumen := "Perfección entre cedente y cesionario de crédito personal mediante entrega del título.", funcionesAsociadas := ["cesionEfectivaEntrePartesArt1841"] }
  , { unidadId := "art-1842", categoria := .regla_determinista, resumen := "Oponibilidad de la cesión al deudor y terceros condicionada a notificación o aceptación.", funcionesAsociadas := ["cesionOponibleADeudorYTercerosArt1842"] }
  , { unidadId := "art-1843", categoria := .regla_determinista, resumen := "Formalidades de exhibición del título, anotación del traspaso y firma en la notificación.", funcionesAsociadas := ["notificacionCesionFormalmenteValidaArt1843"] }
  , { unidadId := "art-1844", categoria := .regla_mixta, resumen := "Notificación notarial con exhibición por 24 horas, inscripción hipotecaria y exención en titularización COMYF.", funcionesAsociadas := ["horasExhibicionNotarialCesionArt1844", "notificacionNotarialOTitularizacionValidaArt1844"] }
  , { unidadId := "art-1845", categoria := .definicion, resumen := "Modalidades y hechos concluyentes constitutivos de aceptación de la cesión por el deudor.", funcionesAsociadas := ["TipoAceptacionCesionArt1845", "configuraAceptacionCesionArt1845"] }
  , { unidadId := "art-1846", categoria := .regla_determinista, resumen := "Validez del pago al cedente y embargabilidad del crédito mientras no medie notificación ni aceptación.", funcionesAsociadas := ["pagoAlCedenteValidoOEmbargableArt1846"] }
  , { unidadId := "art-1847", categoria := .regla_determinista, resumen := "Transmisión de fianzas, privilegios e hipotecas sin traspaso de excepciones personales.", funcionesAsociadas := ["alcanceAccesoriosCesionArt1847"] }
  , { unidadId := "art-1848", categoria := .regla_derrotable, resumen := "Garantía de existencia en cesión onerosa y exclusión de solvencia salvo pacto expreso y tope.", funcionesAsociadas := ["alcanceGarantiaCesionOnerosaArt1848"] }
  , { unidadId := "art-1849", categoria := .regla_determinista, resumen := "Exclusión de letras de cambio, pagarés a la orden, acciones al portador y títulos comerciales.", funcionesAsociadas := ["aplicaTituloCesionCivilArt1849"] }
  , { unidadId := "art-1850", categoria := .regla_determinista, resumen := "Cesión onerosa de herencia o legado sin especificar efectos limita garantía a la calidad de heredero.", funcionesAsociadas := ["responsabilidadCesionHerenciaSinDetalleArt1850"] }
  , { unidadId := "art-1851", categoria := .regla_determinista, resumen := "Reembolso de frutos/créditos, costos de herencia y extensión al derecho de acrecer salvo pacto.", funcionesAsociadas := ["prestacionesCesionHerenciaArt1851"] }
  , { unidadId := "art-1852", categoria := .definicion, resumen := "Definición de cesión de derecho litigioso desde la citación judicial de la demanda.", funcionesAsociadas := ["regimenLitigiosoAplicaPorTituloOSujetoArt1853"] }
  , { unidadId := "art-1853", categoria := .regla_determinista, resumen := "Indiferencia del título de venta o permuta y del sujeto persecutor en derecho litigioso.", funcionesAsociadas := ["regimenLitigiosoAplicaPorTituloOSujetoArt1853"] }
  , { unidadId := "art-1854", categoria := .regla_derrotable, resumen := "Derecho de retracto litigioso del deudor y sus seis excepciones legales.", funcionesAsociadas := ["ExcepcionRetractoLitigiosoArt1854", "deudorPuedeEjercerRetractoLitigiosoArt1854"] }
  , { unidadId := "art-1855", categoria := .regla_determinista, resumen := "Caducidad de 9 días desde notificación del decreto de ejecución de sentencia para oponer retracto.", funcionesAsociadas := ["diasCaducidadRetractoLitigiosoArt1855", "retractoLitigiosoEnPlazoArt1855"] }
  , { unidadId := "art-1856", categoria := .definicion, resumen := "Definición del contrato de arrendamiento de cosas, obras o servicios por precio determinado.", funcionesAsociadas := ["ObjetoArrendamientoArt1856"] }
  , { unidadId := "art-1857", categoria := .regla_derrotable, resumen := "Bienes susceptibles de arrendamiento, exclusión de consumibles/uso/habitación y arriendo de cosa ajena.", funcionesAsociadas := ["cosaSusceptibleDeArrendamientoArt1857"] }
  , { unidadId := "art-1858", categoria := .definicion, resumen := "Formas del precio en dinero o frutos naturales y definición de renta periódica.", funcionesAsociadas := ["FormaPrecioArrendamientoArt1858", "esRentaPeriodicaArt1858"] }
  , { unidadId := "art-1859", categoria := .no_operativa, resumen := "Remisión normativa a las reglas de determinación del precio en la compraventa.", funcionesAsociadas := [] }
  , { unidadId := "art-1860", categoria := .definicion, resumen := "Denominación legal de las partes del arrendamiento de cosas: arrendador y arrendatario.", funcionesAsociadas := ["RolParteArrendamientoArt1860"] }
  , { unidadId := "art-1861", categoria := .regla_determinista, resumen := "Admisibilidad de cualquier forma legal de tradición para entregar la cosa arrendada.", funcionesAsociadas := ["entregaArriendoValidaArt1861"] }
  , { unidadId := "art-1862", categoria := .regla_derrotable, resumen := "Facultad de arrepentimiento cuando se pactó escritura hasta su firma o entrega de la cosa.", funcionesAsociadas := ["puedeArrepentirseAntesEscrituraArriendoArt1862"] }
  , { unidadId := "art-1863", categoria := .regla_determinista, resumen := "Orden de preferencia entre dos arrendatarios sucesivos según entrega o anterioridad del título.", funcionesAsociadas := ["PreferenciaArrendatariosArt1863", "arrendatarioPreferidoArt1863"] }
  , { unidadId := "art-1864", categoria := .no_operativa, resumen := "Remisión al régimen de Contratación Pública para bienes nacionales, municipales y públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-1865", categoria := .definicion, resumen := "Enumeración de las tres obligaciones principales del arrendador.", funcionesAsociadas := ["ObligacionArrendadorArt1865"] }
  , { unidadId := "art-1866", categoria := .regla_derrotable, resumen := "Desistimiento e indemnización por imposibilidad culpable de entrega, salvo conocimiento o fuerza mayor.", funcionesAsociadas := ["indemnizacionImposibilidadEntregaArriendoArt1866"] }
  , { unidadId := "art-1867", categoria := .regla_derrotable, resumen := "Indemnización por mora en entregar y desistimiento por merma notable de utilidad sin fuerza mayor.", funcionesAsociadas := ["remedioMoraEntregaArriendoArt1867"] }
  , { unidadId := "art-1868", categoria := .regla_derrotable, resumen := "Distribución de reparaciones necesarias vs. locativas y traslado al arrendador por fuerza mayor o vicio.", funcionesAsociadas := ["TipoReparacionArriendoArt1868", "correspondeReparacionAlArrendadorArt1868"] }
  , { unidadId := "art-1869", categoria := .regla_mixta, resumen := "Prohibición de alterar la forma o turbar el goce y excepción de reparaciones urgentes no diferibles.", funcionesAsociadas := ["reparacionUrgenteArrendadorPermitidaArt1869"] }
  , { unidadId := "art-1870", categoria := .regla_determinista, resumen := "Indemnización por turbaciones imputables al arrendador o personas bajo su autoridad fuera del Art. 1869.", funcionesAsociadas := ["indemnizacionTurbacionArrendadorArt1870"] }
  , { unidadId := "art-1871", categoria := .regla_mixta, resumen := "Distinción entre vías de hecho de terceros y perturbación jurídica por causa anterior al contrato.", funcionesAsociadas := ["remedioTurbacionTerceroArriendoArt1871"] }
  , { unidadId := "art-1872", categoria := .regla_determinista, resumen := "Legitimación pasiva del arrendador y deber de aviso oportuno del arrendatario ante acción de terceros.", funcionesAsociadas := ["responsabilidadAvisoTurbacionTerceroArt1872"] }
  , { unidadId := "art-1873", categoria := .regla_mixta, resumen := "Terminación o rescisión por mal estado impeditivo del uso sin culpa del arrendatario.", funcionesAsociadas := ["procedeTerminacionPorMalEstadoArt1873"] }
  , { unidadId := "art-1874", categoria := .regla_determinista, resumen := "Indemnización de daño emergente por vicio anterior y de lucro cesante según conocimiento o previsibilidad.", funcionesAsociadas := ["alcanceIndemnizacionVicioArriendoArt1874"] }
  , { unidadId := "art-1875", categoria := .regla_determinista, resumen := "Exclusión de indemnización si arrendatario conoció vicio, fue gravemente negligente o renunció.", funcionesAsociadas := ["pierdeIndemnizacionPorVicioArriendoArt1875"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b17_plazo_pacto_comisorio_acotado_4_anios_art1820 :
    ∀ (estipulado : Anios),
      (plazoEfectivoPactoComisorioAniosArt1820 estipulado).valor ≤ 4 := by
  intro estipulado
  unfold plazoEfectivoPactoComisorioAniosArt1820 maxAniosPactoComisorioArt1820
  cases h : (estipulado.valor == 0)
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_right _ 4
  · simp

theorem thm_cc_b17_tope_aumento_natural_cuarta_parte_art1790 :
    ∀ (precio aum : CentavosUSD),
      (topeAbonoAumentoNaturalArt1790 precio aum false).valor ≤
        aplicarPuntosBase precio.valor cuartaParteAumentoValorBpsArt1790 := by
  intro precio aum
  unfold topeAbonoAumentoNaturalArt1790
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.min_le_right _ _

theorem thm_cc_b17_pacto_exencion_eviccion_nulo_con_mala_fe_art1782 :
    pactoExencionEviccionValidoArt1782 true = false := by
  rfl

theorem thm_cc_b17_retroventa_no_cedible_art1824 :
    cesionDerechoRetroventaValidaArt1824 true = false := by
  rfl

theorem thm_cc_b17_lesion_enorme_irrenunciable_art1832 :
    clausulaRenunciaLesionValidaArt1832 true = false := by
  rfl

theorem thm_cc_b17_reclamo_reventa_lesion_nulo_si_perdida_art1833 :
    ∀ (enaj : Bool) (p1 p2 j : CentavosUSD),
      reclamoExcesoReventaLesionArt1833 true enaj p1 p2 j = ⟨0⟩ := by
  intro enaj p1 p2 j
  rfl

theorem thm_cc_b17_muebles_excluidos_lesion_enorme_art1831 :
    ∀ (just : Bool), excluidaLesionEnormePorNaturalezaArt1831 true just = true := by
  intro just
  rfl

theorem thm_cc_b17_saneamiento_vicios_conocidos_irrenunciable_art1799 :
    saneamientoVicioConPactoExencionArt1799 true false = true := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    entregaCosaVendidaExigibleArt1766 false true true false = false ∧
    entregaCosaVendidaExigibleArt1766 false true true true = true ∧
    remedioRetardoEntregaArt1766 true true = .perseverarConPerjuicios ∧
    remedioRetardoEntregaArt1766 true false = .desistirConPerjuicios ∧
    efectosMoraRecibirCompradorArt1767 true false = (true, false) ∧
    entregaConformeContratoArt1768 true = true ∧
    ventaHembraComprendeCriaArt1769 true false = true ∧
    ventaHembraComprendeCriaArt1769 true true = false ∧
    ventaFincaComprendeAccesoriosArt1770 true = true ∧
    esVentaPorCabidaArt1771 true false = .porCabida ∧
    esVentaPorCabidaArt1771 true true = .cuerpoCierto ∧
    remedioDiferenciaCabidaArt1772 ⟨10000⟩ ⟨999⟩ true = .aumentarPrecioProporcional ∧
    remedioDiferenciaCabidaArt1772 ⟨10000⟩ ⟨1000⟩ true = .aumentarPrecioProporcional ∧
    remedioDiferenciaCabidaArt1772 ⟨10000⟩ ⟨1001⟩ true = .opcionAumentarODesistirConPerjuicios ∧
    remedioDiferenciaCabidaArt1772 ⟨10000⟩ ⟨1000⟩ false = .completarORebajarPrecio ∧
    remedioDiferenciaCabidaArt1772 ⟨10000⟩ ⟨1001⟩ false = .opcionRebajaODesistirConPerjuicios ∧
    ajustePrecioCuerpoCiertoPermitidoArt1773 true false = true ∧
    ajustePrecioCuerpoCiertoPermitidoArt1773 false false = false ∧
    accionCabidaVigenteArt1774 ⟨0⟩ = true ∧
    accionCabidaVigenteArt1774 ⟨1⟩ = true ∧
    accionCabidaVigenteArt1774 ⟨2⟩ = false ∧
    obligadoSanearEviccionArt1779 true false = true ∧
    accionSaneamientoDivisibleArt1780 true = true ∧
    puedeDemandarTerceroAnteSaneamientoArt1781 true true = true ∧
    pactoExencionEviccionValidoArt1782 false = true ∧
    responsableEviccionTrasCitacionArt1783 true false false = true ∧
    intervencionCompradorEnEviccionArt1784 false = true ∧
    reembolsoCostasYFrutosTrasAllanamientoArt1785 true = false ∧
    cesaSaneamientoEviccionArt1786 true false = true ∧
    incluyeRubroEviccionArt1787 .restitucionPrecio true = true ∧
    incluyeRubroEviccionArt1787 .costasDemandaEviccion true = false ∧
    restitucionPrecioConDescuentoArt1788 ⟨1000⟩ ⟨200⟩ = ⟨800⟩ ∧
    debeReembolsarMejorasEviccionArt1789 false true false true = true := by
  decide

example :
    topeAbonoAumentoNaturalArt1790 ⟨10000⟩ ⟨2499⟩ false = ⟨2499⟩ ∧
    topeAbonoAumentoNaturalArt1790 ⟨10000⟩ ⟨2500⟩ false = ⟨2500⟩ ∧
    topeAbonoAumentoNaturalArt1790 ⟨10000⟩ ⟨2501⟩ false = ⟨2500⟩ ∧
    topeAbonoAumentoNaturalArt1790 ⟨10000⟩ ⟨2501⟩ true = ⟨2501⟩ ∧
    indemnizacionVentaForzadaArt1791 true ⟨500⟩ ⟨900⟩ = ⟨500⟩ ∧
    obligaRestitucionPrecioConExencionArt1792 false false = true ∧
    procedeRescisionEviccionParcialArt1792 true = true ∧
    efectosRescisionEviccionParcialArt1793 true false = (true, true) ∧
    procedeSaneamientoParcialArt1794 false false = true ∧
    indemnizaPorDemandaSinEviccionArt1795 true false = false ∧
    accionEviccionVigenteArt1796 ⟨3⟩ = true ∧
    accionEviccionVigenteArt1796 ⟨4⟩ = true ∧
    accionEviccionVigenteArt1796 ⟨5⟩ = false ∧
    esVicioRedhibitorioArt1798 true true true = true ∧
    saneamientoVicioConPactoExencionArt1799 true true = false ∧
    eleccionCompradorRedhibitoriaArt1800 true = .rescisionVenta ∧
    indemnizacionPerjuiciosRedhibitoriaArt1801 false true = true ∧
    conservaDerechoPorPerecimientoVicioArt1802 true true = (true, true) ∧
    vicioConvencionalRedhibitorioArt1803 true = true ∧
    alcanceRedhibitoriaConjuntaArt1804 false = false ∧
    procedeRedhibitoriaVentaForzadaArt1805 true true = true ∧
    accionRedhibitoriaEnPlazoArt1806 .mueble ⟨5⟩ = true ∧
    accionRedhibitoriaEnPlazoArt1806 .mueble ⟨6⟩ = true ∧
    accionRedhibitoriaEnPlazoArt1806 .mueble ⟨7⟩ = false ∧
    accionRedhibitoriaEnPlazoArt1806 .bienRaiz ⟨11⟩ = true ∧
    accionRedhibitoriaEnPlazoArt1806 .bienRaiz ⟨12⟩ = true ∧
    accionRedhibitoriaEnPlazoArt1806 .bienRaiz ⟨13⟩ = false ∧
    conservaAccionRebajaTrasPrescripcionArt1807 true = true ∧
    soloProcedeRebajaPorVicioMenorArt1808 false = true ∧
    accionRebajaEnPlazoArt1809 .mueble ⟨11⟩ = true ∧
    accionRebajaEnPlazoArt1809 .mueble ⟨12⟩ = true ∧
    accionRebajaEnPlazoArt1809 .mueble ⟨13⟩ = false ∧
    accionRebajaEnPlazoArt1809 .bienRaiz ⟨17⟩ = true ∧
    accionRebajaEnPlazoArt1809 .bienRaiz ⟨18⟩ = true ∧
    accionRebajaEnPlazoArt1809 .bienRaiz ⟨19⟩ = false ∧
    accionRebajaRemesaDistanteEnPlazoArt1810 ⟨12⟩ ⟨1⟩ true = true ∧
    accionRebajaRemesaDistanteEnPlazoArt1810 ⟨13⟩ ⟨1⟩ true = true ∧
    accionRebajaRemesaDistanteEnPlazoArt1810 ⟨14⟩ ⟨1⟩ true = false := by
  decide

example :
    obligacionPrincipalCompradorArt1811 ⟨500⟩ ⟨500⟩ = true ∧
    puedeDepositarPrecioJudicialmenteArt1812 true false true = true ∧
    remediosMoraPagoCompradorArt1813 true = .resolucionVentaConPerjuicios ∧
    consignacionEnJuicioResolucionValidaArt1813 true true = true ∧
    efectoClausulaReservaDominioArt1814 true = true ∧
    efectosResolucionFaltaPagoArt1815 false = true ∧
    accionContraTercerosConEscrituraPagadaArt1816 true false = false ∧
    pactoComisorioConservaEleccionArt1818 true = true ∧
    subsisteContratoPactoComisorioArt1819 ⟨23⟩ true = true ∧
    subsisteContratoPactoComisorioArt1819 ⟨24⟩ true = true ∧
    subsisteContratoPactoComisorioArt1819 ⟨25⟩ true = false ∧
    pactoComisorioVigenteArt1820 ⟨0⟩ ⟨3⟩ = true ∧
    pactoComisorioVigenteArt1820 ⟨0⟩ ⟨4⟩ = true ∧
    pactoComisorioVigenteArt1820 ⟨0⟩ ⟨5⟩ = false ∧
    pactoComisorioVigenteArt1820 ⟨2⟩ ⟨2⟩ = true ∧
    pactoComisorioVigenteArt1820 ⟨2⟩ ⟨3⟩ = false ∧
    pactoComisorioVigenteArt1820 ⟨6⟩ ⟨4⟩ = true ∧
    pactoComisorioVigenteArt1820 ⟨6⟩ ⟨5⟩ = false ∧
    prestacionesMutuasRetroventaArt1823 true false false = true ∧
    cesionDerechoRetroventaValidaArt1824 false = true ∧
    retroventaEjercidaValidamenteArt1825 ⟨3⟩ .bienRaiz ⟨6⟩ ⟨0⟩ = true ∧
    retroventaEjercidaValidamenteArt1825 ⟨4⟩ .bienRaiz ⟨6⟩ ⟨0⟩ = true ∧
    retroventaEjercidaValidamenteArt1825 ⟨5⟩ .bienRaiz ⟨6⟩ ⟨0⟩ = false ∧
    retroventaEjercidaValidamenteArt1825 ⟨2⟩ .bienRaiz ⟨5⟩ ⟨0⟩ = false ∧
    retroventaEjercidaValidamenteArt1825 ⟨2⟩ .bienRaiz ⟨7⟩ ⟨0⟩ = true ∧
    retroventaEjercidaValidamenteArt1825 ⟨2⟩ .mueble ⟨0⟩ ⟨14⟩ = false ∧
    retroventaEjercidaValidamenteArt1825 ⟨2⟩ .mueble ⟨0⟩ ⟨15⟩ = true ∧
    retroventaEjercidaValidamenteArt1825 ⟨2⟩ .mueble ⟨0⟩ ⟨16⟩ = true ∧
    resuelvePorMejorCompradorArt1826 ⟨0⟩ true false = true ∧
    resuelvePorMejorCompradorArt1826 ⟨1⟩ true false = true ∧
    resuelvePorMejorCompradorArt1826 ⟨2⟩ true false = false ∧
    pactoAccesorioVentaValidoArt1827 true = true := by
  decide

example :
    procedeRescisionLesionEnormeArt1828 true true = true ∧
    sufreLesionEnormeVendedorArt1829 ⟨499⟩ ⟨1000⟩ = true ∧
    sufreLesionEnormeVendedorArt1829 ⟨500⟩ ⟨1000⟩ = false ∧
    sufreLesionEnormeVendedorArt1829 ⟨501⟩ ⟨1000⟩ = false ∧
    sufreLesionEnormeCompradorArt1829 ⟨2001⟩ ⟨1000⟩ = true ∧
    sufreLesionEnormeCompradorArt1829 ⟨2000⟩ ⟨1000⟩ = false ∧
    sufreLesionEnormeCompradorArt1829 ⟨1999⟩ ⟨1000⟩ = false ∧
    montoCompletarCompradorLesionArt1830 ⟨10000⟩ ⟨4000⟩ = ⟨5000⟩ ∧
    montoRestituirVendedorLesionArt1830 ⟨25000⟩ ⟨10000⟩ = ⟨14000⟩ ∧
    excluidaLesionEnormePorNaturalezaArt1831 false true = true ∧
    clausulaRenunciaLesionValidaArt1832 false = true ∧
    reclamoExcesoReventaLesionArt1833 false true ⟨4000⟩ ⟨15000⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    reclamoDeteriorosLesionArt1834 false = false ∧
    debePurificarGravamenesArt1835 true = true ∧
    accionLesionEnormeVigenteArt1836 ⟨3⟩ = true ∧
    accionLesionEnormeVigenteArt1836 ⟨4⟩ = true ∧
    accionLesionEnormeVigenteArt1836 ⟨5⟩ = false ∧
    permutaPerfectaArt1838 true true true = true ∧
    permutaObjetoYPartesHabilesArt1839 true true = true ∧
    aplicacionReglasVentaAPermutaArt1840 false = true ∧
    cesionEfectivaEntrePartesArt1841 true = true ∧
    cesionOponibleADeudorYTercerosArt1842 true false = true ∧
    notificacionCesionFormalmenteValidaArt1843 true true true true = true ∧
    notificacionNotarialOTitularizacionValidaArt1844 false true ⟨23⟩ false false = false ∧
    notificacionNotarialOTitularizacionValidaArt1844 false true ⟨24⟩ false false = true ∧
    notificacionNotarialOTitularizacionValidaArt1844 false true ⟨25⟩ false false = true ∧
    notificacionNotarialOTitularizacionValidaArt1844 true false ⟨0⟩ true true = true := by
  decide

example :
    configuraAceptacionCesionArt1845 .litisContestacionConCesionario = true ∧
    pagoAlCedenteValidoOEmbargableArt1846 false = true ∧
    alcanceAccesoriosCesionArt1847 true false = true ∧
    alcanceGarantiaCesionOnerosaArt1848 true true false = (true, true, false) ∧
    aplicaTituloCesionCivilArt1849 true = false ∧
    responsabilidadCesionHerenciaSinDetalleArt1850 true false = true ∧
    prestacionesCesionHerenciaArt1851 true false = (true, true) ∧
    regimenLitigiosoAplicaPorTituloOSujetoArt1853 true = true ∧
    deudorPuedeEjercerRetractoLitigiosoArt1854 .ninguna = true ∧
    deudorPuedeEjercerRetractoLitigiosoArt1854 .cesionGratuita = false ∧
    retractoLitigiosoEnPlazoArt1855 ⟨8⟩ = true ∧
    retractoLitigiosoEnPlazoArt1855 ⟨9⟩ = true ∧
    retractoLitigiosoEnPlazoArt1855 ⟨10⟩ = false ∧
    cosaSusceptibleDeArrendamientoArt1857 false false false = true ∧
    esRentaPeriodicaArt1858 .dinero true = true ∧
    entregaArriendoValidaArt1861 true = true ∧
    puedeArrepentirseAntesEscrituraArriendoArt1862 true false false = true ∧
    arrendatarioPreferidoArt1863 false false = .ningunoConEntregaPrevaleceTituloAnterior ∧
    indemnizacionImposibilidadEntregaArriendoArt1866 true false false = true ∧
    remedioMoraEntregaArriendoArt1867 true true false = (true, true) ∧
    correspondeReparacionAlArrendadorArt1868 .necesariaNoLocativa false = true ∧
    correspondeReparacionAlArrendadorArt1868 .locativaOrdinaria false = false ∧
    reparacionUrgenteArrendadorPermitidaArt1869 false true = true ∧
    indemnizacionTurbacionArrendadorArt1870 true false = true ∧
    remedioTurbacionTerceroArriendoArt1871 true false = (true, false) ∧
    responsabilidadAvisoTurbacionTerceroArt1872 true = true ∧
    procedeTerminacionPorMalEstadoArt1873 true false = true ∧
    alcanceIndemnizacionVicioArriendoArt1874 true false = (true, false) ∧
    pierdeIndemnizacionPorVicioArriendoArt1875 false true false = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque17
