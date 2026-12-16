import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque16

Formalización granular integral de las 110 unidades del Bloque16 del
**Código Civil** (`codigo-civil`, Arts. 1656–1765):
- Efectos de la novación sobre intereses, privilegios, prendas, hipotecas y codeudores (Arts. 1656–1667)
- Remisión o condonación de deudas (Arts. 1668–1670)
- Compensación legal y excepciones (Arts. 1671–1680)
- Confusión (Arts. 1681–1685)
- Pérdida de la cosa que se debe (Arts. 1686–1696)
- Nulidad absoluta, nulidad relativa, restitución, cuadrienio de 4 años, tope de 15 años y ratificación (Arts. 1697–1714)
- Prueba de las obligaciones, instrumento público/privado, umbral de 80 USD y confesión (Arts. 1715–1731; Art. 1716 derogado)
- Compraventa: capacidad, perfeccionamiento, arras (2x y 2 meses), precio, objeto, riesgo y costos de entrega (Arts. 1732–1765)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque16

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque16"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1656", "art-1657", "art-1658", "art-1659", "art-1660", "art-1661"
  , "art-1662", "art-1663", "art-1664", "art-1665", "art-1666", "art-1667"
  , "art-1668", "art-1669", "art-1670", "art-1671", "art-1672", "art-1673"
  , "art-1674", "art-1675", "art-1676", "art-1677", "art-1678", "art-1679"
  , "art-1680", "art-1681", "art-1682", "art-1683", "art-1684", "art-1685"
  , "art-1686", "art-1687", "art-1688", "art-1689", "art-1690", "art-1691"
  , "art-1692", "art-1693", "art-1694", "art-1695", "art-1696", "art-1697"
  , "art-1698", "art-1699", "art-1700", "art-1701", "art-1702", "art-1703"
  , "art-1704", "art-1705", "art-1706", "art-1707", "art-1708", "art-1709"
  , "art-1710", "art-1711", "art-1712", "art-1713", "art-1714", "art-1715"
  , "art-1716", "art-1717", "art-1718", "art-1719", "art-1720", "art-1721"
  , "art-1722", "art-1723", "art-1724", "art-1725", "art-1726", "art-1727"
  , "art-1728", "art-1729", "art-1730", "art-1731", "art-1732", "art-1733"
  , "art-1734", "art-1735", "art-1736", "art-1737", "art-1738", "art-1739"
  , "art-1740", "art-1741", "art-1742", "art-1743", "art-1744", "art-1745"
  , "art-1746", "art-1747", "art-1748", "art-1749", "art-1750", "art-1751"
  , "art-1752", "art-1753", "art-1754", "art-1755", "art-1756", "art-1757"
  , "art-1758", "art-1759", "art-1760", "art-1761", "art-1762", "art-1763"
  , "art-1764", "art-1765"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure CompensacionDefinicionArt1671 where
  deudoresReciprocos : Bool
  extingueAmbasDeudasHastaConcurrencia : Bool
  deriving DecidableEq, Repr, BEq

inductive CreditoIncompensableArt1678 where
  | restitucionDespojoInjusto
  | restitucionDeposito
  | restitucionComodato
  | indemnizacionViolenciaOFraude
  | alimentosNoEmbargables
  | creditoOrdinario
  deriving DecidableEq, Repr, BEq

inductive TipoNulidadArt1697Art1698 where
  | absoluta
  | relativa
  deriving DecidableEq, Repr, BEq

inductive CausalVicioNulidadArt1698 where
  | objetoIlicito
  | causaIlicita
  | omisionSolemnidadPorNaturalezaActo
  | incapacidadAbsoluta
  | otroVicio
  deriving DecidableEq, Repr, BEq

inductive CausalInicioCuadrienioArt1708 where
  | violencia (cesada : Bool)
  | errorODolo
  | incapacidadLegal (cesada : Bool)
  | personaJuridicaAsimilada
  deriving DecidableEq, Repr, BEq

inductive FormaRatificacionArt1710Art1712 where
  | expresa
  | tacitaEjecucionVoluntaria
  deriving DecidableEq, Repr, BEq

inductive CausalFechaCiertaPrivadoArt1720 where
  | fallecimientoFirmante
  | copiaRegistroPublico
  | presentacionEnJuicio
  | tomaRazonOInventarioCompetente
  deriving DecidableEq, Repr, BEq

inductive TipoPresuncionArt1729 where
  | legal
  | judicial
  deriving DecidableEq, Repr, BEq

structure CompraventaDefinicionArt1732 where
  obligacionDarCosa : Bool
  obligacionPagarPrecioDinero : Bool
  deriving DecidableEq, Repr, BEq

inductive CalificacionMixtaArt1733 where
  | compraventa
  | permuta
  deriving DecidableEq, Repr, BEq

inductive ModalidadCompraventaArt1746 where
  | puraYSimple
  | condicionSuspensiva
  | condicionResolutoria
  | aPlazoEntregaOCancelacion
  | cosasAlternativas
  deriving DecidableEq, Repr, BEq

inductive ObligacionVendedorArt1764 where
  | entregaOTradicion
  | saneamientoCosaVendida
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 1656 CC: la novación extingue los intereses de la primera deuda salvo pacto contrario. -/
def interesesPrimeraDeudaExtinguidosArt1656 (pactoExpresoContrario : Bool) : Bool :=
  !pactoExpresoContrario

/-- Art. 1657 CC: la novación extingue siempre los privilegios de la primera deuda. -/
def privilegiosPrimeraDeudaExtinguidosArt1657 : Bool := true

/-- Art. 1658 CC: prendas e hipotecas pasan solo con reserva expresa, salvo bienes de terceros sin
    accesión expresa o en el exceso de la segunda obligación sobre la primera. -/
def reservaPrendaHipotecaValidaArt1658
    (convenioExpresoReserva bienDeTercero terceroAccedioExpresamente dentroMontoOriginal : Bool) : Bool :=
  convenioExpresoReserva &&
  (!bienDeTercero || terceroAccedioExpresamente) &&
  dentroMontoOriginal

/-- Art. 1659 CC: en novación por nuevo deudor la reserva no grava bienes del nuevo deudor ni
    subsisten garantías de codeudores solidarios salvo accesión expresa de éstos. -/
def reservaSobreBienesNuevoDeudorOCodeudorValidaArt1659
    (sobreBienesNuevoDeudor codeudorAccedioExpresamente : Bool) : Bool :=
  !sobreBienesNuevoDeudor && codeudorAccedioExpresamente

/-- Art. 1660 CC: renovación de prendas e hipotecas con nuevas formalidades y fecha de renovación. -/
def renovacionGarantiaValidaArt1660 (cumpleFormalidadesNuevas : Bool) : Bool :=
  cumpleFormalidadesNuevas

/-- Art. 1661 CC: la novación liberta a los codeudores solidarios o subsidiarios que no accedieron. -/
def codeudorSolidarioOSubsidiarioLiberadoArt1661 (accedioANovacion : Bool) : Bool :=
  !accedioANovacion

/-- Art. 1662 CC: si la segunda obligación solo añade o quita especie, género o cantidad, los
    codeudores solidarios y subsidiarios siguen obligados hasta la porción coincidente. -/
def montoObligacionCodeudoresCoincidenteArt1662
    (montoPrimera montoSegunda : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min montoPrimera.valor montoSegunda.valor⟩

/-- Art. 1663 CC: nueva obligación penal: si ambas son exigibles, garantías subsisten hasta deuda
    principal; si solo la pena es exigible, hay novación y se extinguen garantías y codeudores. -/
def garantiasSubsistenTrasPenaArt1663 (ambasExigibles : Bool) : Bool :=
  ambasExigibles

/-- Art. 1664 CC: simple mutación del lugar de pago mantiene garantías y codeudores sin nuevo gravamen. -/
def mutacionLugarPagoMantieneGarantiasArt1664 : Bool := true

/-- Art. 1665 CC: mera ampliación de plazo no es novación, pero libera a fiadores y garantías de
    terceros salvo su accesión expresa. -/
def fiadorOGarantiaTerceroSubsisteEnAmpliacionArt1665 (accedioExpresamente : Bool) : Bool :=
  accedioExpresamente

/-- Art. 1666 CC: mera reducción de plazo no es novación, pero no permite reconvenir a solidarios o
    subsidiarios antes de expirar el plazo primitivo. -/
def puedeReconvenirseCodeudorTrasReduccionPlazoArt1666 (expiroPlazoPrimitivo : Bool) : Bool :=
  expiroPlazoPrimitivo

/-- Art. 1667 CC: novación condicionada a la accesión de codeudores se tiene por no hecha si faltan. -/
def novacionCondicionadaEfectivaArt1667 (codeudoresAccedieron : Bool) : Bool :=
  codeudoresAccedieron

/-- Art. 1668 CC: la remisión solo vale si el acreedor es hábil para disponer de la cosa. -/
def remisionDeudaValidaArt1668 (acreedorHabilDisponerCosa : Bool) : Bool :=
  acreedorHabilDisponerCosa

/-- Art. 1669 CC: remisión por mera liberalidad sigue reglas e insinuación de donación entre vivos. -/
def remisionPorLiberalidadValidaArt1669
    (requiereInsinuacion cuentaConInsinuacionYReglasDonacion : Bool) : Bool :=
  !requiereInsinuacion || cuentaConInsinuacionYReglasDonacion

/-- Art. 1670 CC: remisión tácita presunta por entrega voluntaria, destrucción o cancelación del título,
    salvo prueba contraria; remisión de prenda/hipoteca no hace presumir remisión de deuda. -/
def presumeRemisionTacitaArt1670
    (entregoDestruyoOCanceloTitulo pruebaFaltaVoluntadOAnimo soloRemitioGarantiaReal : Bool) : Bool :=
  !soloRemitioGarantiaReal && entregoDestruyoOCanceloTitulo && !pruebaFaltaVoluntadOAnimo

/-- Art. 1672 CC: requisitos copulativos de la compensación por ministerio de la ley; las esperas
    impiden compensación, no así el mero plazo de gracia. -/
def compensacionLegalOperaArt1672
    (dineroOFungiblesMismoGeneroYCalidad ambasLiquidas ambasExigibles existenEsperasConcedidas : Bool) : Bool :=
  dineroOFungiblesMismoGeneroYCalidad && ambasLiquidas && ambasExigibles && !existenEsperasConcedidas

/-- Art. 1673 CC: reciprocidad personal en compensación (excluye crédito de fiador, tutor o codeudor
    solidario no cedido). -/
def puedeOponerCompensacionReciprocaArt1673
    (esDeudaReciprocaPropia esCreditoCodeudorSolidarioCedido : Bool) : Bool :=
  esDeudaReciprocaPropia || esCreditoCodeudorSolidarioCedido

/-- Art. 1674 CC: compensación por mandatario con créditos del mandante o propios bajo caución; prohibida
    respecto de deuda propia contra crédito del mandante salvo voluntad del mandante. -/
def mandatarioPuedeCompensarArt1674
    (usaCreditoMandante prestaCaucionPorCreditoPropio esDeudaPropiaMandatario voluntadMandante : Bool) : Bool :=
  if esDeudaPropiaMandatario then voluntadMandante
  else usaCreditoMandante || prestaCaucionPorCreditoPropio

/-- Art. 1675 CC: oponibilidad de compensación al cesionario según aceptación sin reserva o notificación. -/
def puedeOponerCreditoAlCesionarioArt1675
    (aceptoCesionSinReserva creditoAdquiridoAntesNotificacion : Bool) : Bool :=
  !aceptoCesionSinReserva && creditoAdquiridoAntesNotificacion

/-- Art. 1676 CC: el deudor que ignora un crédito compensable y no lo alega conserva sus garantías. -/
def conservaGarantiasCreditoIgnoradoArt1676 (ignorabaCreditoYNoAlegoCompensacion : Bool) : Bool :=
  ignorabaCreditoYNoAlegoCompensacion

/-- Art. 1677 CC: embargo de crédito impide compensación en perjuicio del embargante con crédito posterior. -/
def puedeCompensarCreditoEmbargadoArt1677 (adquiridoDespuesDelEmbargo : Bool) : Bool :=
  !adquiridoDespuesDelEmbargo

/-- Art. 1678 CC: créditos incompensables por mandato legal. -/
def creditoEsCompensableArt1678 (tipo : CreditoIncompensableArt1678) : Bool :=
  match tipo with
  | .creditoOrdinario => true
  | _ => false

/-- Art. 1679 CC: pluralidad de deudas compensables sigue las reglas de imputación del pago. -/
def aplicaImputacionPagoACompensacionArt1679 (multiplesDeudasCompensables : Bool) : Bool :=
  multiplesDeudasCompensables

/-- Art. 1680 CC: deudas pagaderas en distinto lugar solo compensables si son de dinero y asumiendo
    costos de remesa. -/
def compensacionDistintoLugarValidaArt1680
    (mismoLugar ambasDeDinero asumeCostosRemesa : Bool) : Bool :=
  mismoLugar || (ambasDeDinero && asumeCostosRemesa)

/-- Art. 1681 CC: concurrencia de calidades de acreedor y deudor en una misma persona extingue deuda. -/
def confusionExtingueDeudaArt1681 (mismaPersonaAcreedorYDeudor : Bool) : Bool :=
  mismaPersonaAcreedorYDeudor

/-- Art. 1682 CC: confusión en obligación principal extingue fianza, no a la inversa. -/
def confusionExtingueObligacionPrincipalArt1682 (confusionEnPrincipal : Bool) : Bool :=
  confusionEnPrincipal

/-- Art. 1683 CC: confusión parcial solo extingue la porción concurrente de la deuda. -/
def montoExtinguidoConfusionParcialArt1683 (deudaTotal parteConcurrente : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min deudaTotal.valor parteConcurrente.valor⟩

/-- Art. 1684 CC: confusión en solidaridad da derecho/deber de repetición por la cuota de cada cual. -/
def procedeRepeticionPorCuotasSolidariasArt1684 (confusionEnSolidaridad : Bool) : Bool :=
  confusionEnSolidaridad

/-- Art. 1685 CC: el beneficio de inventario evita la confusión de créditos y deudas hereditarios. -/
def existeConfusionHerederoBeneficiarioArt1685 : Bool := false

/-- Art. 1686 CC: pérdida de cuerpo cierto extingue obligación salvo excepciones legales. -/
def obligacionExtinguidaPorPerdidaCuerpoCiertoArt1686
    (cuerpoCiertoPerecio aplicaExcepcionLegal : Bool) : Bool :=
  cuerpoCiertoPerecio && !aplicaExcepcionLegal

/-- Art. 1687 CC: presunción legal de culpa del deudor cuando la cosa perece en su poder. -/
def presumeCulpaDeudorPorPerdidaEnSuPoderArt1687 (perecioEnPoderDeudor : Bool) : Bool :=
  perecioEnPoderDeudor

/-- Art. 1688 CC: pérdida por culpa o en mora obliga al precio e indemnización, salvo que en mora el
    caso fortuito habría destruido igual la cosa en poder del acreedor (solo perjuicios moratorios). -/
def debePrecioPorPerdidaArt1688
    (culpaDeudor enMora casoFortuitoHabriaSobrevividoIgualEnAcreedor : Bool) : Bool :=
  culpaDeudor || (enMora && !casoFortuitoHabriaSobrevividoIgualEnAcreedor)

/-- Art. 1689 CC: pacto de asunción de caso fortuito por el deudor es obligatorio. -/
def deudorAsumeCasoFortuitoPactadoArt1689 (pactoResponsabilidadFortuito : Bool) : Bool :=
  pactoResponsabilidadFortuito

/-- Art. 1690 CC: carga de prueba del caso fortuito y su equivalencia en poder del acreedor incumbe al deudor. -/
def deudorPruebaCasoFortuitoArt1690 (alegaCasoFortuito : Bool) : Bool :=
  alegaCasoFortuito

/-- Art. 1691 CC: reaparición de la cosa perdida faculta al acreedor a reclamarla restituyendo el precio. -/
def acreedorPuedeReclamarCosaReaparecidaArt1691 (reaparecioCosa restituyePrecioRecibido : Bool) : Bool :=
  reaparecioCosa && restituyePrecioRecibido

/-- Art. 1692 CC: autor de hurto o robo de cuerpo cierto no puede alegar caso fortuito alguno. -/
def ladronPuedeAlegarCasoFortuitoArt1692 : Bool := false

/-- Art. 1693 CC: extinción por pérdida permite al acreedor exigir cesión de acciones contra terceros. -/
def acreedorPuedeExigirCesionAccionesArt1693 (perecioPorHechoOCulpaTercero : Bool) : Bool :=
  perecioPorHechoOCulpaTercero

/-- Art. 1694 CC: destrucción voluntaria ignorando inculpablemente la obligación solo obliga al precio. -/
def debeSoloPrecioSinPerjuiciosArt1694 (destruccionVoluntaria ignorabaInculpablementeObligacion : Bool) : Bool :=
  destruccionVoluntaria && ignorabaInculpablementeObligacion

/-- Art. 1695 CC: culpa del deudor incluye la de personas por quienes sea civilmente responsable. -/
def imputablePorDependientesArt1695 (culpaPersonaPorQuienResponde : Bool) : Bool :=
  culpaPersonaPorQuienResponde

/-- Art. 1696 CC: durante mora del acreedor en recibir, deudor solo responde por culpa grave o dolo. -/
def respondeTrasOfertaYRetardoAcreedorArt1696 (culpaGraveODolo : Bool) : Bool :=
  culpaGraveODolo

/-- Art. 1698 CC: distinción entre causales de nulidad absoluta y nulidad relativa (rescisión). -/
def clasificarNulidadArt1698 (c : CausalVicioNulidadArt1698) : TipoNulidadArt1697Art1698 :=
  match c with
  | .otroVicio => .relativa
  | _ => .absoluta

/-- Art. 1699 CC: nulidad absoluta declarable de oficio si manifiesta; no ratificable; saneable solo
    cuando transcurre un lapso mayor a `15` años ("que no pase de quince años"). -/
def aniosSaneamientoNulidadAbsolutaArt1699 : Anios := ⟨15⟩

def nulidadAbsolutaAlegableYSaneadaArt1699
    (manifiestaEnActo sabiendoODebiendoSaberVicio aniosTranscurridos : Nat) : Bool × Bool :=
  let puedeAlegar := sabiendoODebiendoSaberVicio == 0 || manifiestaEnActo > 0
  let saneada := decide (aniosTranscurridos > aniosSaneamientoNulidadAbsolutaArt1699.valor)
  (puedeAlegar, saneada)

/-- Art. 1700 CC: nulidad relativa solo a petición de parte beneficiada, incluyendo actos sin
    consentimiento conyugal sobre sociedad conyugal o bienes propios del otro cónyuge. -/
def legitimadoNulidadRelativaArt1700
    (esBeneficiadoHerederoOCesionario actoSinConsentimientoConyugeNecesario : Bool) : Bool :=
  esBeneficiadoHerederoOCesionario || actoSinConsentimientoConyugeNecesario

/-- Art. 1701 CC: dolo del incapaz inhabilita para alegar nulidad, salvo mera aserción de capacidad. -/
def incapazInhabilitadoPorDoloArt1701 (huboDoloInductor soloAsercionCapacidad : Bool) : Bool :=
  huboDoloInductor && !soloAsercionCapacidad

/-- Art. 1702 CC: actos de incapaces con formalidades cumplidas solo se anulan por causas ordinarias. -/
def anulableActoIncapazConFormalidadesArt1702 (aplicaCausalPersonasCapaces : Bool) : Bool :=
  aplicaCausalPersonasCapaces

/-- Art. 1703 CC: asimilación de entidades públicas (Estado, consejos, municipios, etc.) a pupilos. -/
def entidadPublicaAsimiladaATutelaNulidadArt1703 (esEntidadPublicaRegulada : Bool) : Bool :=
  esEntidadPublicaRegulada

/-- Art. 1704 CC: nulidad con fuerza de cosa juzgada restituye al estado anterior salvo objeto/causa ilícita. -/
def procedeRestitucionMutuaNulidadArt1704
    (sentenciaCosaJuzgada objetoOCausaIlicitaSabida : Bool) : Bool :=
  sentenciaCosaJuzgada && !objetoOCausaIlicitaSabida

/-- Art. 1705 CC: contra incapaz solo cabe restitución en lo que se probare haberse hecho más rico. -/
def incapazDebeRestituirArt1705 (cosasFueronNecesarias cosasSubsistenYQuiereRetener : Bool) : Bool :=
  cosasFueronNecesarias || cosasSubsistenYQuiereRetener

/-- Art. 1706 CC: nulidad declarada da acción reivindicatoria contra terceros poseedores salvo excepción. -/
def procedeReivindicatoriaContraTerceroArt1706 (nulidadDeclarada aplicaExcepcionLegal : Bool) : Bool :=
  nulidadDeclarada && !aplicaExcepcionLegal

/-- Art. 1707 CC: nulidad declarada a favor de un contratante no aprovecha a los demás coobligados. -/
def nulidadAprovechaAOtrosContratantesArt1707 : Bool := false

/-- Art. 1708 CC: plazo de `4` años para pedir rescisión y su momento de inicio según causal. -/
def aniosPlazoRescisionArt1708 : Anios := ⟨4⟩

def rescisionEnPlazoArt1708 (causal : CausalInicioCuadrienioArt1708) (aniosDesdeHito : Anios) : Bool :=
  let iniciado := match causal with
    | .violencia cesada => cesada
    | .incapacidadLegal cesada => cesada
    | .errorODolo => true
    | .personaJuridicaAsimilada => true
  iniciado && decide (aniosDesdeHito.valor ≤ aniosPlazoRescisionArt1708.valor)

/-- Art. 1709 CC: herederos menores gozan de cuadrienio (`4` años) desde mayor edad con límite absoluto
    de `15` años desde la celebración del acto o contrato. -/
def topeAniosNulidadHerederosMenoresArt1709 : Anios := ⟨15⟩

def nulidadHerederoMenorEnPlazoArt1709
    (aniosDesdeMayorEdad aniosDesdeCelebracion : Anios) : Bool :=
  decide (aniosDesdeMayorEdad.valor ≤ aniosPlazoRescisionArt1708.valor) &&
  decide (aniosDesdeCelebracion.valor ≤ topeAniosNulidadHerederosMenoresArt1709.valor)

/-- Art. 1711 CC: ratificación expresa requiere las mismas solemnidades del acto ratificado. -/
def ratificacionExpresaValidaArt1711 (cumpleSolemnidadesActoOriginal : Bool) : Bool :=
  cumpleSolemnidadesActoOriginal

/-- Art. 1713 CC: solo puede ratificar la parte con derecho a alegar la nulidad. -/
def ratificanteLegitimadoArt1713 (tieneDerechoAlegarNulidad : Bool) : Bool :=
  tieneDerechoAlegarNulidad

/-- Art. 1714 CC: quien ratifica expresa o tácitamente debe ser capaz de contratar. -/
def ratificanteCapazArt1714 (capazDeContratar : Bool) : Bool :=
  capazDeContratar

/-- Art. 1715 CC: carga de probar obligaciones o su extinción incumbe a quien las alega. -/
def cargaPruebaCorrespondeAArt1715 (alegaObligacionOExtincion : Bool) : Bool :=
  alegaObligacionOExtincion

/-- Art. 1717 CC: plena fe del instrumento público en otorgamiento, fecha y obligaciones entre partes. -/
def instrumentoPublicoHacePlenaFeArt1717 (sobreOtorgamientoOFecha entreOtorgantesOSucesores : Bool) : Bool :=
  sobreOtorgamientoOFecha || entreOtorgantesOSucesores

/-- Art. 1718 CC: falta de instrumento público exigido por ley torna inexistente el acto (ni cláusula penal);
    instrumento defectuoso por forma/incompetencia vale como privado si está firmado por las partes. -/
def valeComoInstrumentoPrivadoArt1718
    (leyExigeInstrumentoPublicoComoSolemnidad firmadoPorLasPartes : Bool) : Bool :=
  !leyExigeInstrumentoPublicoComoSolemnidad && firmadoPorLasPartes

/-- Art. 1719 CC: instrumento privado reconocido tiene valor de escritura pública entre suscriptores. -/
def instrumentoPrivadoTieneValorPublicoArt1719 (reconocidoOMandadoTenerPorReconocido : Bool) : Bool :=
  reconocidoOMandadoTenerPorReconocido

/-- Art. 1720 CC: causales de fecha cierta de instrumento privado respecto de terceros. -/
def fechaCiertaRespectoTercerosArt1720 (_causal : CausalFechaCiertaPrivadoArt1720) (acreditada : Bool) : Bool :=
  acreditada

/-- Art. 1721 CC: asientos y papeles domésticos hacen fe solo contra quien los escribió en lo indivisible. -/
def papelDomesticoHaceFeContraAutorArt1721 (apareceClaridad aceptaTodoInclusoDesfavorable : Bool) : Bool :=
  apareceClaridad && aceptaTodoInclusoDesfavorable

/-- Art. 1722 CC: nota del acreedor en escritura propia o duplicado del deudor hace fe indivisible. -/
def notaAcreedorFavoreceDeudorArt1722
    (escritaOFirmadaPorAcreedor enPoderAcreedorODuplicadoDeudor aceptaLoDesfavorable : Bool) : Bool :=
  escritaOFirmadaPorAcreedor && enPoderAcreedorODuplicadoDeudor && aceptaLoDesfavorable

/-- Art. 1723 CC: lo meramente enunciativo hace fe entre partes si tiene relación directa con lo dispositivo. -/
def enunciativoHaceFeEntrePartesArt1723 (relacionDirectaConDispositivo : Bool) : Bool :=
  relacionDirectaConDispositivo

/-- Art. 1724 CC: contraescritura contra terceros exige escritura pública anotada al margen de matriz y traslado. -/
def contraescrituraSurteEfectoContraTercerosArt1724
    (esEscrituraPublica tomaRazonMargenMatrizYTraslado : Bool) : Bool :=
  esEscrituraPublica && tomaRazonMargenMatrizYTraslado

/-- Art. 1725 CC: inadmisibilidad de prueba de testigos respecto de obligación que debió constar por escrito. -/
def admiteTestigosObligacionEscritaArt1725 (debioConsignarsePorEscrito : Bool) : Bool :=
  !debioConsignarsePorEscrito

/-- Art. 1726 CC: actos o contratos que excedan de `80` dólares deben constar por escrito; sin
    testigos para adicionar o alterar su contenido. -/
def umbralEscrituraDolaresArt1726 : DolaresUSD := ⟨80⟩

def actoRequiereConstanciaEscritaArt1726 (valorSinAccesorios : DolaresUSD) : Bool :=
  decide (valorSinAccesorios.valor > umbralEscrituraDolaresArt1726.valor)

/-- Art. 1727 CC: inadmisible prueba de testigos en demanda superior a `80` USD o resto de crédito > `80` USD. -/
def admiteTestigosDemandaArt1727
    (valorDemandado creditoOriginal : DolaresUSD) (esRestoDeCreditoNoConsignado : Bool) : Bool :=
  !decide (valorDemandado.valor > umbralEscrituraDolaresArt1726.valor) &&
  !(esRestoDeCreditoNoConsignado && decide (creditoOriginal.valor > umbralEscrituraDolaresArt1726.valor))

/-- Art. 1728 CC: excepciones a la prohibición de testigos (principio de prueba por escrito, imposibilidad, ley). -/
def admiteTestigosPorExcepcionArt1728
    (principioPruebaPorEscrito imposibilidadPruebaEscrita excepcionLegalExpresa : Bool) : Bool :=
  principioPruebaPorEscrito || imposibilidadPruebaEscrita || excepcionLegalExpresa

/-- Art. 1729 CC: validez de presunciones judiciales (graves, precisas y concordantes). -/
def presuncionJudicialValidaArt1729
    (tipo : TipoPresuncionArt1729) (grave precisa concordante : Bool) : Bool :=
  match tipo with
  | .legal => true
  | .judicial => grave && precisa && concordante

/-- Art. 1730 CC: confesión judicial hace plena fe salvo solemnidad Art. 1718 inc. 1; revocable solo por error de hecho. -/
def confesionJudicialPlenaFeArt1730 (sobreHechoPersonal requiereSolemnidadArt1718 errorDeHechoProbado : Bool) : Bool :=
  sobreHechoPersonal && !requiereSolemnidadArt1718 && !errorDeHechoProbado

/-- Art. 1733 CC: calificación entre compraventa y permuta cuando precio combina dinero y cosa. -/
def calificarContratoPrecioMixtoArt1733 (valorCosa valorDinero : CentavosUSD) : CalificacionMixtaArt1733 :=
  if valorCosa.valor > valorDinero.valor then .permuta else .compraventa

/-- Art. 1734 CC: habilidad general para celebrar compraventa salvo incapacidad declarada por ley. -/
def habilParaCompraventaArt1734 (inhabilidadLegal : Bool) : Bool :=
  !inhabilidadLegal

/-- Art. 1735 CC: nulidad absoluta de compraventa entre cónyuges y entre padres e hijos incapaces. -/
def compraventaPermitidaEntreFamiliaresArt1735 (entreConyuges entrePadreEHijoIncapaz : Bool) : Bool :=
  !entreConyuges && !entrePadreEHijoIncapaz

/-- Art. 1736 CC: prohibición a administradores públicos de vender fuera de facultades ordinarias sin autorización. -/
def ventaAdministradorPublicoValidaArt1736
    (enFacultadesOrdinarias autorizacionCompetente : Bool) : Bool :=
  enFacultadesOrdinarias || autorizacionCompetente

/-- Art. 1737 CC: prohibición de compra a empleados públicos y auxiliares de justicia sobre bienes vinculados. -/
def compraPorFuncionarioOJudicialProhibidaArt1737
    (empleadoPublicoSobreVentaPorSuMinisterio operadorJusticiaEnLitigio : Bool) : Bool :=
  empleadoPublicoSobreVentaPorSuMinisterio || operadorJusticiaEnLitigio

/-- Art. 1738 CC: restricción de tutores y curadores para comprar bienes de sus pupilos. -/
def tutorPuedeComprarBienesPupiloArt1738 (conformeTituloAdministracionTutelar : Bool) : Bool :=
  conformeTituloAdministracionTutelar

/-- Art. 1740 CC: perfeccionamiento consensual, salvo escritura pública para inmuebles, servidumbres y
    sucesión hereditaria (excepto frutos/árboles/materiales/minerales). -/
def ventaPerfectaArt1740
    (convinieronCosaYPrecio esInmuebleServidumbreOSucesion esFrutoOMaterialSeparable tieneEscrituraPublicaOSubasta : Bool) : Bool :=
  convinieronCosaYPrecio &&
  (!esInmuebleServidumbreOSucesion || esFrutoOMaterialSeparable || tieneEscrituraPublicaOSubasta)

/-- Art. 1741 CC: pacto de solemnidad voluntaria habilita retracto antes de escritura o entrega. -/
def puedeRetractarsePorSolemnidadPactadaArt1741
    (escrituraOtorgada entregaPrincipiada : Bool) : Bool :=
  !escrituraOtorgada && !entregaPrincipiada

/-- Art. 1742 CC: arras penitenciales: quien dio arras las pierde; quien las recibió las restituye dobladas (`2x`). -/
def factorDevolucionArrasArt1742 : Nat := 2

def montoRestitucionArrasRetractoArt1742
    (esQuienRecibioArras : Bool) (montoArras : CentavosUSD) : CentavosUSD :=
  if esQuienRecibioArras then ⟨montoArras.valor * factorDevolucionArrasArt1742⟩
  else ⟨0⟩

/-- Art. 1743 CC: plazo supletorio máximo de `2` meses para retractarse con arras antes de escritura o entrega. -/
def mesesRetractacionArrasArt1743 : Meses := ⟨2⟩

def puedeRetractarseConArrasEnTiempoArt1743
    (mesesTranscurridos : Meses) (escrituraOtorgada entregaPrincipiada : Bool) : Bool :=
  !escrituraOtorgada && !entregaPrincipiada &&
  decide (mesesTranscurridos.valor ≤ mesesRetractacionArrasArt1743.valor)

/-- Art. 1744 CC: arras confirmatorias perfeccionan venta si consta expresamente por escrito. -/
def arrasPerfeccionanVentaArt1744 (expresoPorEscritoPartePrecioOSenal : Bool) : Bool :=
  expresoPorEscritoPartePrecioOSenal

/-- Art. 1745 CC: impuestos y costas de escritura a cargo del vendedor salvo pacto en contrario. -/
def costosEscrituraCargoVendedorArt1745 (pactoContrario : Bool) : Bool :=
  !pactoContrario

/-- Art. 1747 CC: determinación del precio por partes o corriente de plaza en fungibles al día de entrega. -/
def precioDeterminadoValidoArt1747 (fijadoPorPartesOCorrientePlazaFungible : Bool) : Bool :=
  fijadoPorPartesOCorrientePlazaFungible

/-- Art. 1748 CC: determinación del precio por tercero o sustituto convenido; prohibido al arbitrio de una parte. -/
def determinacionPrecioPorTerceroValidaArt1748
    (arbitrioUnaSolaParte terceroDetermino sustitutoConvenidoDetermino : Bool) : Bool :=
  !arbitrioUnaSolaParte && (terceroDetermino || sustitutoConvenidoDetermino)

/-- Art. 1749 CC: cosas vendibles: corporales o incorporales cuya enajenación no esté prohibida por ley. -/
def cosaPuedeVenderseArt1749 (enajenacionProhibidaPorLey : Bool) : Bool :=
  !enajenacionProhibidaPorLey

/-- Art. 1750 CC: nulidad de venta universal de bienes presentes/futuros salvo designación específica por
    escritura pública sin objetos ilícitos. -/
def ventaBienesDesignadosValidaArt1750
    (designacionEspeciesGenerosPorEscrituraPublica comprendeObjetosIlicitos : Bool) : Bool :=
  designacionEspeciesGenerosPorEscrituraPublica && !comprendeObjetosIlicitos

/-- Art. 1751 CC: comunero proindiviso (sin sociedad) puede vender su cuota sin consentimiento de los otros. -/
def comuneroPuedeVenderCuotaSinConsensoArt1751 (existeContratoSociedad : Bool) : Bool :=
  !existeContratoSociedad

/-- Art. 1752 CC: venta de cosa futura se entiende sujeta a condición de existir salvo compra de la suerte. -/
def ventaCosaFuturaSurteEfectoArt1752 (cosaLlegoAExistir seComproLaSuerte : Bool) : Bool :=
  cosaLlegoAExistir || seComproLaSuerte

/-- Art. 1753 CC: inexistencia total invalida venta; falta considerable faculta desistimiento o tasación. -/
def ventaCosaExistenteEfectivaArt1753 (faltaTotalmente : Bool) : Bool :=
  !faltaTotalmente

/-- Art. 1754 CC: la venta de cosa ajena es válida sin perjuicio de los derechos del dueño. -/
def ventaCosaAjenaValidaArt1754 : Bool := true

/-- Art. 1755 CC: compra de cosa propia no vale y da derecho a restitución del precio pagado. -/
def compraCosaPropiaValidaArt1755 : Bool := false

/-- Art. 1756 CC: frutos pendientes y futuros pertenecen al comprador salvo plazo, condición o pacto expreso. -/
def frutosPertenecenACompradorArt1756
    (hayPlazoOCondicionPendiente estipulacionExpresaContraria : Bool) : Bool :=
  !hayPlazoOCondicionPendiente && !estipulacionExpresaContraria

/-- Art. 1757 CC: doble venta: preferencia por posesión actual, luego primera entrega, luego título más antiguo. -/
def compradorPreferidoDobleVentaArt1757
    (entroEnPosesion primeroEnEntrega tituloMasAntiguo otroEntroEnPosesion otroPrimeroEntrega : Bool) : Bool :=
  (entroEnPosesion && !otroEntroEnPosesion) ||
  (!otroEntroEnPosesion && primeroEnEntrega && !otroPrimeroEntrega) ||
  (!otroEntroEnPosesion && !otroPrimeroEntrega && tituloMasAntiguo)

/-- Art. 1758 CC: ratificación por el dueño valida derechos del comprador desde la fecha de la venta. -/
def ratificacionDuenoConvalidaVentaAjenaArt1758 (ratificadaPorDueno : Bool) : Bool :=
  ratificadaPorDueno

/-- Art. 1759 CC: adquisición posterior del dominio por vendedor consolida dominio en primer comprador. -/
def primerCompradorConsolidadoArt1759 (vendedorAdquirioDominioPosteriormente : Bool) : Bool :=
  vendedorAdquirioDominioPosteriormente

/-- Art. 1760 CC: riesgo de especie o cuerpo cierto es del comprador desde perfección salvo pérdida total
    bajo condición suspensiva cumplida. -/
def riesgoEspecieVendidaEsDelCompradorArt1760
    (bajoCondicionSuspensivaCumplida perecioTotalmentePendienteCondicion : Bool) : Bool :=
  !(bajoCondicionSuspensivaCumplida && perecioTotalmentePendienteCondicion)

/-- Art. 1761 CC: riesgo en venta a peso, cuenta o medida según sea bloque señalado o parte indeterminada. -/
def riesgoPesoCuentaMedidaEsDelCompradorArt1761
    (esBloqueSenaladoInconfundible precioAjustado pesadoContadoOMedido : Bool) : Bool :=
  precioAjustado && (esBloqueSenaladoInconfundible || pesadoContadoOMedido)

/-- Art. 1762 CC: incomparecencia al peso/cuenta/medida genera perjuicios y facultad de desistir. -/
def puedeDesistirPorIncomparecenciaArt1762 (otraParteNoComparecio : Bool) : Bool :=
  otraParteNoComparecio

/-- Art. 1763 CC: venta a prueba no perfecciona contrato hasta declaración de agrado del comprador. -/
def contratoVentaAPruebaPerfeccionadoArt1763 (compradorDeclaroAgrado : Bool) : Bool :=
  compradorDeclaroAgrado

/-- Art. 1765 CC: vendedor asume costos hasta poner en disposición de entrega; comprador los de transporte. -/
def costosPuestaDisposicionCargoVendedorArt1765 (esCostoTransportePosterior : Bool) : Bool :=
  !esCostoTransportePosterior

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque16 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1656", categoria := .regla_derrotable, resumen := "Novación extingue intereses de la primera deuda salvo pacto contrario.", funcionesAsociadas := ["interesesPrimeraDeudaExtinguidosArt1656"] }
  , { unidadId := "art-1657", categoria := .regla_determinista, resumen := "Extinción de privilegios de la primera deuda por novación.", funcionesAsociadas := ["privilegiosPrimeraDeudaExtinguidosArt1657"] }
  , { unidadId := "art-1658", categoria := .regla_derrotable, resumen := "Reserva expresa de prendas e hipotecas y límites sobre bienes de terceros o exceso.", funcionesAsociadas := ["reservaPrendaHipotecaValidaArt1658"] }
  , { unidadId := "art-1659", categoria := .regla_derrotable, resumen := "Límites de la reserva sobre bienes del nuevo deudor y codeudores solidarios.", funcionesAsociadas := ["reservaSobreBienesNuevoDeudorOCodeudorValidaArt1659"] }
  , { unidadId := "art-1660", categoria := .regla_determinista, resumen := "Renovación de prendas e hipotecas con formalidades y fecha propias.", funcionesAsociadas := ["renovacionGarantiaValidaArt1660"] }
  , { unidadId := "art-1661", categoria := .regla_determinista, resumen := "Liberación de codeudores solidarios y subsidiarios que no acceden a la novación.", funcionesAsociadas := ["codeudorSolidarioOSubsidiarioLiberadoArt1661"] }
  , { unidadId := "art-1662", categoria := .regla_determinista, resumen := "Obligación de codeudores hasta porción coincidente al añadir o quitar cantidad.", funcionesAsociadas := ["montoObligacionCodeudoresCoincidenteArt1662"] }
  , { unidadId := "art-1663", categoria := .regla_determinista, resumen := "Efecto de nueva obligación penal sobre garantías y codeudores.", funcionesAsociadas := ["garantiasSubsistenTrasPenaArt1663"] }
  , { unidadId := "art-1664", categoria := .regla_determinista, resumen := "Mutación de lugar de pago mantiene garantías y codeudores sin nuevo gravamen.", funcionesAsociadas := ["mutacionLugarPagoMantieneGarantiasArt1664"] }
  , { unidadId := "art-1665", categoria := .regla_derrotable, resumen := "Ampliación de plazo libera a fiadores y garantías de terceros salvo accesión.", funcionesAsociadas := ["fiadorOGarantiaTerceroSubsisteEnAmpliacionArt1665"] }
  , { unidadId := "art-1666", categoria := .regla_determinista, resumen := "Reducción de plazo no habilita reconvención anticipada a codeudores.", funcionesAsociadas := ["puedeReconvenirseCodeudorTrasReduccionPlazoArt1666"] }
  , { unidadId := "art-1667", categoria := .regla_determinista, resumen := "Novación condicionada a accesión de codeudores se tiene por no hecha si faltan.", funcionesAsociadas := ["novacionCondicionadaEfectivaArt1667"] }
  , { unidadId := "art-1668", categoria := .regla_determinista, resumen := "Capacidad dispositiva del acreedor para remitir deuda.", funcionesAsociadas := ["remisionDeudaValidaArt1668"] }
  , { unidadId := "art-1669", categoria := .regla_determinista, resumen := "Sujeción de remisión gratuita a reglas e insinuación de donación entre vivos.", funcionesAsociadas := ["remisionPorLiberalidadValidaArt1669"] }
  , { unidadId := "art-1670", categoria := .regla_derrotable, resumen := "Presunción refutable de remisión tácita por entrega o destrucción del título.", funcionesAsociadas := ["presumeRemisionTacitaArt1670"] }
  , { unidadId := "art-1671", categoria := .definicion, resumen := "Definición general de compensación recíproca.", funcionesAsociadas := ["CompensacionDefinicionArt1671"] }
  , { unidadId := "art-1672", categoria := .regla_derrotable, resumen := "Requisitos copulativos de la compensación legal y efecto de esperas.", funcionesAsociadas := ["compensacionLegalOperaArt1672"] }
  , { unidadId := "art-1673", categoria := .regla_derrotable, resumen := "Exigencia de reciprocidad personal para oponer compensación.", funcionesAsociadas := ["puedeOponerCompensacionReciprocaArt1673"] }
  , { unidadId := "art-1674", categoria := .regla_derrotable, resumen := "Reglas de compensación ejercida por mandatario.", funcionesAsociadas := ["mandatarioPuedeCompensarArt1674"] }
  , { unidadId := "art-1675", categoria := .regla_determinista, resumen := "Oponibilidad de compensación frente al cesionario del crédito.", funcionesAsociadas := ["puedeOponerCreditoAlCesionarioArt1675"] }
  , { unidadId := "art-1676", categoria := .regla_determinista, resumen := "Conservación de garantías cuando se ignora crédito compensable.", funcionesAsociadas := ["conservaGarantiasCreditoIgnoradoArt1676"] }
  , { unidadId := "art-1677", categoria := .regla_determinista, resumen := "Inoponibilidad de compensación en perjuicio de tercero embargante.", funcionesAsociadas := ["puedeCompensarCreditoEmbargadoArt1677"] }
  , { unidadId := "art-1678", categoria := .regla_determinista, resumen := "Créditos excluidos de compensación (despojo, depósito, comodato, alimentos).", funcionesAsociadas := ["CreditoIncompensableArt1678", "creditoEsCompensableArt1678"] }
  , { unidadId := "art-1679", categoria := .regla_determinista, resumen := "Aplicación de reglas de imputación de pago a deudas compensables.", funcionesAsociadas := ["aplicaImputacionPagoACompensacionArt1679"] }
  , { unidadId := "art-1680", categoria := .regla_derrotable, resumen := "Compensación de deudas dinerarias en distinto lugar asumiendo costos de remesa.", funcionesAsociadas := ["compensacionDistintoLugarValidaArt1680"] }
  , { unidadId := "art-1681", categoria := .regla_determinista, resumen := "Extinción de deuda por confusión de acreedor y deudor en una persona.", funcionesAsociadas := ["confusionExtingueDeudaArt1681"] }
  , { unidadId := "art-1682", categoria := .regla_determinista, resumen := "Confusión en obligación principal extingue fianza, no al contrario.", funcionesAsociadas := ["confusionExtingueObligacionPrincipalArt1682"] }
  , { unidadId := "art-1683", categoria := .regla_determinista, resumen := "Alcance parcial de la confusión a la cuota concurrente.", funcionesAsociadas := ["montoExtinguidoConfusionParcialArt1683"] }
  , { unidadId := "art-1684", categoria := .regla_determinista, resumen := "Repetición por cuotas ante confusión en solidaridad activa o pasiva.", funcionesAsociadas := ["procedeRepeticionPorCuotasSolidariasArt1684"] }
  , { unidadId := "art-1685", categoria := .regla_determinista, resumen := "Exclusión de confusión hereditaria bajo beneficio de inventario.", funcionesAsociadas := ["existeConfusionHerederoBeneficiarioArt1685"] }
  , { unidadId := "art-1686", categoria := .regla_derrotable, resumen := "Extinción por pérdida de cuerpo cierto salvo excepciones legales.", funcionesAsociadas := ["obligacionExtinguidaPorPerdidaCuerpoCiertoArt1686"] }
  , { unidadId := "art-1687", categoria := .regla_determinista, resumen := "Presunción de culpa del deudor ante pérdida en su poder.", funcionesAsociadas := ["presumeCulpaDeudorPorPerdidaEnSuPoderArt1687"] }
  , { unidadId := "art-1688", categoria := .regla_derrotable, resumen := "Pérdida por culpa o en mora obliga al precio e indemnización.", funcionesAsociadas := ["debePrecioPorPerdidaArt1688"] }
  , { unidadId := "art-1689", categoria := .regla_determinista, resumen := "Eficacia del pacto de asunción de caso fortuito.", funcionesAsociadas := ["deudorAsumeCasoFortuitoPactadoArt1689"] }
  , { unidadId := "art-1690", categoria := .regla_determinista, resumen := "Carga de prueba del caso fortuito y su equivalencia por el deudor.", funcionesAsociadas := ["deudorPruebaCasoFortuitoArt1690"] }
  , { unidadId := "art-1691", categoria := .regla_determinista, resumen := "Reclamación de cosa perdida reaparecida restituyendo precio.", funcionesAsociadas := ["acreedorPuedeReclamarCosaReaparecidaArt1691"] }
  , { unidadId := "art-1692", categoria := .regla_determinista, resumen := "Prohibición al autor de hurto o robo de alegar caso fortuito.", funcionesAsociadas := ["ladronPuedeAlegarCasoFortuitoArt1692"] }
  , { unidadId := "art-1693", categoria := .regla_determinista, resumen := "Cesión de acciones contra terceros responsables por pérdida de cosa.", funcionesAsociadas := ["acreedorPuedeExigirCesionAccionesArt1693"] }
  , { unidadId := "art-1694", categoria := .regla_determinista, resumen := "Destrucción voluntaria con ignorancia inculpable obliga solo al precio.", funcionesAsociadas := ["debeSoloPrecioSinPerjuiciosArt1694"] }
  , { unidadId := "art-1695", categoria := .regla_determinista, resumen := "Responsabilidad por hechos o culpa de dependientes y representados.", funcionesAsociadas := ["imputablePorDependientesArt1695"] }
  , { unidadId := "art-1696", categoria := .regla_determinista, resumen := "Responsabilidad limitada a culpa grave o dolo tras oferta y retardo del acreedor.", funcionesAsociadas := ["respondeTrasOfertaYRetardoAcreedorArt1696"] }
  , { unidadId := "art-1697", categoria := .definicion, resumen := "Definición de nulidad por falta de requisitos y clasificación absoluta/relativa.", funcionesAsociadas := ["TipoNulidadArt1697Art1698"] }
  , { unidadId := "art-1698", categoria := .regla_determinista, resumen := "Clasificación de causales en nulidad absoluta y nulidad relativa.", funcionesAsociadas := ["CausalVicioNulidadArt1698", "clasificarNulidadArt1698"] }
  , { unidadId := "art-1699", categoria := .regla_determinista, resumen := "Declaración de oficio, exclusión del infractor y saneamiento tras 15 años.", funcionesAsociadas := ["aniosSaneamientoNulidadAbsolutaArt1699", "nulidadAbsolutaAlegableYSaneadaArt1699"] }
  , { unidadId := "art-1700", categoria := .regla_determinista, resumen := "Legitimación de nulidad relativa incluyendo protección conyugal.", funcionesAsociadas := ["legitimadoNulidadRelativaArt1700"] }
  , { unidadId := "art-1701", categoria := .regla_derrotable, resumen := "Inhabilidad por dolo del incapaz salvo mera aserción de capacidad.", funcionesAsociadas := ["incapazInhabilitadoPorDoloArt1701"] }
  , { unidadId := "art-1702", categoria := .regla_determinista, resumen := "Actos de incapaces con formalidades solo anulables por causas ordinarias.", funcionesAsociadas := ["anulableActoIncapazConFormalidadesArt1702"] }
  , { unidadId := "art-1703", categoria := .regla_determinista, resumen := "Asimilación de entidades públicas a tutelados en régimen de nulidad.", funcionesAsociadas := ["entidadPublicaAsimiladaATutelaNulidadArt1703"] }
  , { unidadId := "art-1704", categoria := .regla_determinista, resumen := "Restitución al estado anterior y restituciones mutuas por nulidad declarada.", funcionesAsociadas := ["procedeRestitucionMutuaNulidadArt1704"] }
  , { unidadId := "art-1705", categoria := .regla_derrotable, resumen := "Límite de restitución contra incapaz al enriquecimiento efectivo.", funcionesAsociadas := ["incapazDebeRestituirArt1705"] }
  , { unidadId := "art-1706", categoria := .regla_derrotable, resumen := "Acción reivindicatoria contra terceros poseedores salvo excepciones.", funcionesAsociadas := ["procedeReivindicatoriaContraTerceroArt1706"] }
  , { unidadId := "art-1707", categoria := .regla_determinista, resumen := "Relatividad subjetiva de la nulidad declarada entre coobligados.", funcionesAsociadas := ["nulidadAprovechaAOtrosContratantesArt1707"] }
  , { unidadId := "art-1708", categoria := .regla_determinista, resumen := "Cuadrienio de 4 años para pedir rescisión y reglas de cómputo.", funcionesAsociadas := ["CausalInicioCuadrienioArt1708", "aniosPlazoRescisionArt1708", "rescisionEnPlazoArt1708"] }
  , { unidadId := "art-1709", categoria := .regla_determinista, resumen := "Cómputo de rescisión para herederos menores y tope absoluto de 15 años.", funcionesAsociadas := ["topeAniosNulidadHerederosMenoresArt1709", "nulidadHerederoMenorEnPlazoArt1709"] }
  , { unidadId := "art-1710", categoria := .definicion, resumen := "Modalidades expresa y tácita de ratificación.", funcionesAsociadas := ["FormaRatificacionArt1710Art1712"] }
  , { unidadId := "art-1711", categoria := .regla_determinista, resumen := "Sujeción de ratificación expresa a solemnidades del acto ratificado.", funcionesAsociadas := ["ratificacionExpresaValidaArt1711"] }
  , { unidadId := "art-1712", categoria := .definicion, resumen := "Definición de ratificación tácita por ejecución voluntaria.", funcionesAsociadas := ["FormaRatificacionArt1710Art1712"] }
  , { unidadId := "art-1713", categoria := .regla_determinista, resumen := "Legitimación para ratificar reservada a quien puede alegar nulidad.", funcionesAsociadas := ["ratificanteLegitimadoArt1713"] }
  , { unidadId := "art-1714", categoria := .regla_determinista, resumen := "Exigencia de capacidad de contratar en el ratificante.", funcionesAsociadas := ["ratificanteCapazArt1714"] }
  , { unidadId := "art-1715", categoria := .regla_determinista, resumen := "Carga de la prueba de obligaciones y de su extinción.", funcionesAsociadas := ["cargaPruebaCorrespondeAArt1715"] }
  , { unidadId := "art-1716", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-1717", categoria := .regla_determinista, resumen := "Plena fe probatoria del instrumento público.", funcionesAsociadas := ["instrumentoPublicoHacePlenaFeArt1717"] }
  , { unidadId := "art-1718", categoria := .regla_derrotable, resumen := "Insustituibilidad de solemnidad pública y conversión en instrumento privado.", funcionesAsociadas := ["valeComoInstrumentoPrivadoArt1718"] }
  , { unidadId := "art-1719", categoria := .regla_determinista, resumen := "Equivalencia probatoria del instrumento privado reconocido.", funcionesAsociadas := ["instrumentoPrivadoTieneValorPublicoArt1719"] }
  , { unidadId := "art-1720", categoria := .regla_determinista, resumen := "Cómputo de fecha cierta del instrumento privado frente a terceros.", funcionesAsociadas := ["CausalFechaCiertaPrivadoArt1720", "fechaCiertaRespectoTercerosArt1720"] }
  , { unidadId := "art-1721", categoria := .regla_determinista, resumen := "Valor probatorio e indivisibilidad de asientos y papeles domésticos.", funcionesAsociadas := ["papelDomesticoHaceFeContraAutorArt1721"] }
  , { unidadId := "art-1722", categoria := .regla_determinista, resumen := "Valor probatorio indivisible de notas del acreedor en escritura o duplicado.", funcionesAsociadas := ["notaAcreedorFavoreceDeudorArt1722"] }
  , { unidadId := "art-1723", categoria := .regla_determinista, resumen := "Fuerza probatoria de lo enunciativo ligado directamente a lo dispositivo.", funcionesAsociadas := ["enunciativoHaceFeEntrePartesArt1723"] }
  , { unidadId := "art-1724", categoria := .regla_determinista, resumen := "Ineficacia frente a terceros de contraescrituras privadas o no anotadas.", funcionesAsociadas := ["contraescrituraSurteEfectoContraTercerosArt1724"] }
  , { unidadId := "art-1725", categoria := .regla_determinista, resumen := "Inadmisibilidad de prueba testimonial para obligaciones que requieren escrito.", funcionesAsociadas := ["admiteTestigosObligacionEscritaArt1725"] }
  , { unidadId := "art-1726", categoria := .regla_determinista, resumen := "Umbral de 80 dólares para constancia escrita obligatoria y prohibición de testigos.", funcionesAsociadas := ["umbralEscrituraDolaresArt1726", "actoRequiereConstanciaEscritaArt1726"] }
  , { unidadId := "art-1727", categoria := .regla_determinista, resumen := "Prohibición de testigos en demandas sobre 80 dólares o restos de créditos mayores.", funcionesAsociadas := ["admiteTestigosDemandaArt1727"] }
  , { unidadId := "art-1728", categoria := .regla_derrotable, resumen := "Excepciones por principio de prueba por escrito e imposibilidad.", funcionesAsociadas := ["admiteTestigosPorExcepcionArt1728"] }
  , { unidadId := "art-1729", categoria := .regla_determinista, resumen := "Presunciones legales y exigencia de gravedad, precisión y concordancia judicial.", funcionesAsociadas := ["TipoPresuncionArt1729", "presuncionJudicialValidaArt1729"] }
  , { unidadId := "art-1730", categoria := .regla_derrotable, resumen := "Plena fe de confesión judicial sobre hecho personal e irrevocabilidad salvo error de hecho.", funcionesAsociadas := ["confesionJudicialPlenaFeArt1730"] }
  , { unidadId := "art-1731", categoria := .no_operativa, resumen := "Remisión pura al Código Orgánico General de Procesos sobre juramento e inspección.", funcionesAsociadas := [] }
  , { unidadId := "art-1732", categoria := .definicion, resumen := "Definición de compraventa, vendedor, comprador y precio.", funcionesAsociadas := ["CompraventaDefinicionArt1732"] }
  , { unidadId := "art-1733", categoria := .regla_determinista, resumen := "Criterio de preponderancia pecuniaria entre venta y permuta.", funcionesAsociadas := ["CalificacionMixtaArt1733", "calificarContratoPrecioMixtoArt1733"] }
  , { unidadId := "art-1734", categoria := .regla_determinista, resumen := "Regla general de capacidad para celebrar compraventa.", funcionesAsociadas := ["habilParaCompraventaArt1734"] }
  , { unidadId := "art-1735", categoria := .regla_determinista, resumen := "Nulidad de venta entre cónyuges y padres e hijos incapaces.", funcionesAsociadas := ["compraventaPermitidaEntreFamiliaresArt1735"] }
  , { unidadId := "art-1736", categoria := .regla_derrotable, resumen := "Restricción de venta por administradores de establecimientos públicos.", funcionesAsociadas := ["ventaAdministradorPublicoValidaArt1736"] }
  , { unidadId := "art-1737", categoria := .regla_determinista, resumen := "Prohibición de compra a empleados públicos y operadores de justicia en litigio.", funcionesAsociadas := ["compraPorFuncionarioOJudicialProhibidaArt1737"] }
  , { unidadId := "art-1738", categoria := .regla_derrotable, resumen := "Limitación de tutores y curadores para comprar bienes de pupilos.", funcionesAsociadas := ["tutorPuedeComprarBienesPupiloArt1738"] }
  , { unidadId := "art-1739", categoria := .no_operativa, resumen := "Remisión normativa pura al Art. 2048 del Código Civil.", funcionesAsociadas := [] }
  , { unidadId := "art-1740", categoria := .regla_derrotable, resumen := "Perfeccionamiento consensual y solemnidad de escritura pública para inmuebles.", funcionesAsociadas := ["ventaPerfectaArt1740"] }
  , { unidadId := "art-1741", categoria := .regla_determinista, resumen := "Retracto ante solemnidad voluntaria pactada antes de escritura o entrega.", funcionesAsociadas := ["puedeRetractarsePorSolemnidadPactadaArt1741"] }
  , { unidadId := "art-1742", categoria := .regla_determinista, resumen := "Régimen de arras penitenciales con restitución doblada (2x) por quien las recibió.", funcionesAsociadas := ["factorDevolucionArrasArt1742", "montoRestitucionArrasRetractoArt1742"] }
  , { unidadId := "art-1743", categoria := .regla_determinista, resumen := "Plazo supletorio máximo de 2 meses para retractación con arras.", funcionesAsociadas := ["mesesRetractacionArrasArt1743", "puedeRetractarseConArrasEnTiempoArt1743"] }
  , { unidadId := "art-1744", categoria := .regla_determinista, resumen := "Arras confirmatorias expresas por escrito y presunción de derecho contraria.", funcionesAsociadas := ["arrasPerfeccionanVentaArt1744"] }
  , { unidadId := "art-1745", categoria := .regla_derrotable, resumen := "Impuestos y costas de escritura a cargo del vendedor salvo pacto.", funcionesAsociadas := ["costosEscrituraCargoVendedorArt1745"] }
  , { unidadId := "art-1746", categoria := .definicion, resumen := "Modalidades puras, condicionales, a plazo y alternativas de la compraventa.", funcionesAsociadas := ["ModalidadCompraventaArt1746"] }
  , { unidadId := "art-1747", categoria := .regla_determinista, resumen := "Determinación del precio por partes o corriente de plaza en fungibles.", funcionesAsociadas := ["precioDeterminadoValidoArt1747"] }
  , { unidadId := "art-1748", categoria := .regla_determinista, resumen := "Fijación del precio por tercero y prohibición al arbitrio de un contratante.", funcionesAsociadas := ["determinacionPrecioPorTerceroValidaArt1748"] }
  , { unidadId := "art-1749", categoria := .regla_determinista, resumen := "Vendibilidad general de cosas corporales e incorporales no prohibidas.", funcionesAsociadas := ["cosaPuedeVenderseArt1749"] }
  , { unidadId := "art-1750", categoria := .regla_derrotable, resumen := "Nulidad de venta universal salvo designación por escritura pública sin ilícitos.", funcionesAsociadas := ["ventaBienesDesignadosValidaArt1750"] }
  , { unidadId := "art-1751", categoria := .regla_determinista, resumen := "Venta autónoma de cuota proindiviso sin contrato de sociedad.", funcionesAsociadas := ["comuneroPuedeVenderCuotaSinConsensoArt1751"] }
  , { unidadId := "art-1752", categoria := .regla_derrotable, resumen := "Venta de cosa futura condicionada a existir salvo compra de la suerte.", funcionesAsociadas := ["ventaCosaFuturaSurteEfectoArt1752"] }
  , { unidadId := "art-1753", categoria := .regla_determinista, resumen := "Efectos de la inexistencia total o parcial de la cosa vendida.", funcionesAsociadas := ["ventaCosaExistenteEfectivaArt1753"] }
  , { unidadId := "art-1754", categoria := .regla_determinista, resumen := "Validez de la venta de cosa ajena dejando a salvo derechos del dueño.", funcionesAsociadas := ["ventaCosaAjenaValidaArt1754"] }
  , { unidadId := "art-1755", categoria := .regla_determinista, resumen := "Nulidad de compra de cosa propia y restitución del precio.", funcionesAsociadas := ["compraCosaPropiaValidaArt1755"] }
  , { unidadId := "art-1756", categoria := .regla_derrotable, resumen := "Atribución de frutos al comprador salvo plazo, condición o pacto.", funcionesAsociadas := ["frutosPertenecenACompradorArt1756"] }
  , { unidadId := "art-1757", categoria := .regla_determinista, resumen := "Orden de prelación en doble venta separada.", funcionesAsociadas := ["compradorPreferidoDobleVentaArt1757"] }
  , { unidadId := "art-1758", categoria := .regla_determinista, resumen := "Efecto retroactivo de la ratificación del dueño en venta ajena.", funcionesAsociadas := ["ratificacionDuenoConvalidaVentaAjenaArt1758"] }
  , { unidadId := "art-1759", categoria := .regla_determinista, resumen := "Consolidación del dominio al adquirir el vendedor posteriormente la cosa.", funcionesAsociadas := ["primerCompradorConsolidadoArt1759"] }
  , { unidadId := "art-1760", categoria := .regla_derrotable, resumen := "Riesgo del comprador desde perfección salvo pérdida total bajo condición suspensiva.", funcionesAsociadas := ["riesgoEspecieVendidaEsDelCompradorArt1760"] }
  , { unidadId := "art-1761", categoria := .regla_determinista, resumen := "Traslado de riesgo en ventas a peso, cuenta o medida.", funcionesAsociadas := ["riesgoPesoCuentaMedidaEsDelCompradorArt1761"] }
  , { unidadId := "art-1762", categoria := .regla_determinista, resumen := "Perjuicios y desistimiento por incomparecencia a pesar, contar o medir.", funcionesAsociadas := ["puedeDesistirPorIncomparecenciaArt1762"] }
  , { unidadId := "art-1763", categoria := .regla_determinista, resumen := "Perfección supeditada al agrado en venta a prueba.", funcionesAsociadas := ["contratoVentaAPruebaPerfeccionadoArt1763"] }
  , { unidadId := "art-1764", categoria := .definicion, resumen := "Obligaciones generales del vendedor: entrega o tradición y saneamiento.", funcionesAsociadas := ["ObligacionVendedorArt1764"] }
  , { unidadId := "art-1765", categoria := .regla_determinista, resumen := "Distribución de costos de puesta a disposición y transporte posterior.", funcionesAsociadas := ["costosPuestaDisposicionCargoVendedorArt1765"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b16_confusion_parcial_acotada_art1683 :
    ∀ (total parte : CentavosUSD),
      (montoExtinguidoConfusionParcialArt1683 total parte).valor ≤ total.valor ∧
      (montoExtinguidoConfusionParcialArt1683 total parte).valor ≤ parte.valor := by
  intro total parte
  unfold montoExtinguidoConfusionParcialArt1683
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_cc_b16_arras_vendedor_devuelve_duplo_art1742 :
    ∀ (arras : CentavosUSD),
      (montoRestitucionArrasRetractoArt1742 true arras).valor = 2 * arras.valor := by
  intro arras
  unfold montoRestitucionArrasRetractoArt1742 factorDevolucionArrasArt1742
  simp only [↓reduceIte]
  omega

theorem thm_cc_b16_privilegios_extinguidos_en_novacion_art1657 :
    privilegiosPrimeraDeudaExtinguidosArt1657 = true := by
  rfl

theorem thm_cc_b16_ladron_nunca_alega_caso_fortuito_art1692 :
    ladronPuedeAlegarCasoFortuitoArt1692 = false := by
  rfl

theorem thm_cc_b16_compra_cosa_propia_nula_art1755 :
    compraCosaPropiaValidaArt1755 = false := by
  rfl

theorem thm_cc_b16_venta_cosa_ajena_valida_art1754 :
    ventaCosaAjenaValidaArt1754 = true := by
  rfl

theorem thm_cc_b16_nulidad_absoluta_no_sanea_en_15_anios_art1699 :
    ∀ (m s n : Nat),
      n ≤ 15 → (nulidadAbsolutaAlegableYSaneadaArt1699 m s n).2 = false := by
  intro m s n hn
  unfold nulidadAbsolutaAlegableYSaneadaArt1699 aniosSaneamientoNulidadAbsolutaArt1699
  dsimp only
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    interesesPrimeraDeudaExtinguidosArt1656 false = true ∧
    privilegiosPrimeraDeudaExtinguidosArt1657 = true ∧
    reservaPrendaHipotecaValidaArt1658 true false false true = true ∧
    reservaSobreBienesNuevoDeudorOCodeudorValidaArt1659 false true = true ∧
    renovacionGarantiaValidaArt1660 true = true ∧
    codeudorSolidarioOSubsidiarioLiberadoArt1661 false = true ∧
    montoObligacionCodeudoresCoincidenteArt1662 ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    garantiasSubsistenTrasPenaArt1663 true = true ∧
    mutacionLugarPagoMantieneGarantiasArt1664 = true ∧
    fiadorOGarantiaTerceroSubsisteEnAmpliacionArt1665 false = false ∧
    puedeReconvenirseCodeudorTrasReduccionPlazoArt1666 false = false ∧
    novacionCondicionadaEfectivaArt1667 true = true ∧
    remisionDeudaValidaArt1668 true = true ∧
    remisionPorLiberalidadValidaArt1669 true false = false ∧
    presumeRemisionTacitaArt1670 true false false = true ∧
    compensacionLegalOperaArt1672 true true true false = true ∧
    puedeOponerCompensacionReciprocaArt1673 true false = true ∧
    mandatarioPuedeCompensarArt1674 true false false false = true ∧
    puedeOponerCreditoAlCesionarioArt1675 false true = true ∧
    conservaGarantiasCreditoIgnoradoArt1676 true = true ∧
    puedeCompensarCreditoEmbargadoArt1677 true = false ∧
    creditoEsCompensableArt1678 .creditoOrdinario = true ∧
    creditoEsCompensableArt1678 .alimentosNoEmbargables = false ∧
    aplicaImputacionPagoACompensacionArt1679 true = true ∧
    compensacionDistintoLugarValidaArt1680 false true true = true := by
  decide

example :
    confusionExtingueDeudaArt1681 true = true ∧
    confusionExtingueObligacionPrincipalArt1682 false = false ∧
    montoExtinguidoConfusionParcialArt1683 ⟨1000⟩ ⟨400⟩ = ⟨400⟩ ∧
    procedeRepeticionPorCuotasSolidariasArt1684 true = true ∧
    existeConfusionHerederoBeneficiarioArt1685 = false ∧
    obligacionExtinguidaPorPerdidaCuerpoCiertoArt1686 true false = true ∧
    presumeCulpaDeudorPorPerdidaEnSuPoderArt1687 true = true ∧
    debePrecioPorPerdidaArt1688 false true true = false ∧
    debePrecioPorPerdidaArt1688 false true false = true ∧
    deudorAsumeCasoFortuitoPactadoArt1689 true = true ∧
    deudorPruebaCasoFortuitoArt1690 true = true ∧
    acreedorPuedeReclamarCosaReaparecidaArt1691 true true = true ∧
    ladronPuedeAlegarCasoFortuitoArt1692 = false ∧
    acreedorPuedeExigirCesionAccionesArt1693 true = true ∧
    debeSoloPrecioSinPerjuiciosArt1694 true true = true ∧
    imputablePorDependientesArt1695 true = true ∧
    respondeTrasOfertaYRetardoAcreedorArt1696 true = true ∧
    clasificarNulidadArt1698 .objetoIlicito = .absoluta ∧
    clasificarNulidadArt1698 .otroVicio = .relativa ∧
    nulidadAbsolutaAlegableYSaneadaArt1699 0 0 14 = (true, false) ∧
    nulidadAbsolutaAlegableYSaneadaArt1699 0 0 15 = (true, false) ∧
    nulidadAbsolutaAlegableYSaneadaArt1699 0 0 16 = (true, true) ∧
    legitimadoNulidadRelativaArt1700 false true = true ∧
    incapazInhabilitadoPorDoloArt1701 true true = false := by
  decide

example :
    anulableActoIncapazConFormalidadesArt1702 true = true ∧
    entidadPublicaAsimiladaATutelaNulidadArt1703 true = true ∧
    procedeRestitucionMutuaNulidadArt1704 true false = true ∧
    incapazDebeRestituirArt1705 true false = true ∧
    procedeReivindicatoriaContraTerceroArt1706 true false = true ∧
    nulidadAprovechaAOtrosContratantesArt1707 = false ∧
    rescisionEnPlazoArt1708 .errorODolo ⟨3⟩ = true ∧
    rescisionEnPlazoArt1708 .errorODolo ⟨4⟩ = true ∧
    rescisionEnPlazoArt1708 .errorODolo ⟨5⟩ = false ∧
    nulidadHerederoMenorEnPlazoArt1709 ⟨3⟩ ⟨14⟩ = true ∧
    nulidadHerederoMenorEnPlazoArt1709 ⟨4⟩ ⟨15⟩ = true ∧
    nulidadHerederoMenorEnPlazoArt1709 ⟨5⟩ ⟨15⟩ = false ∧
    nulidadHerederoMenorEnPlazoArt1709 ⟨4⟩ ⟨16⟩ = false ∧
    ratificacionExpresaValidaArt1711 true = true ∧
    ratificanteLegitimadoArt1713 true = true ∧
    ratificanteCapazArt1714 true = true ∧
    cargaPruebaCorrespondeAArt1715 true = true ∧
    instrumentoPublicoHacePlenaFeArt1717 true false = true ∧
    valeComoInstrumentoPrivadoArt1718 false true = true ∧
    instrumentoPrivadoTieneValorPublicoArt1719 true = true ∧
    fechaCiertaRespectoTercerosArt1720 .copiaRegistroPublico true = true ∧
    papelDomesticoHaceFeContraAutorArt1721 true true = true ∧
    notaAcreedorFavoreceDeudorArt1722 true true true = true ∧
    enunciativoHaceFeEntrePartesArt1723 true = true ∧
    contraescrituraSurteEfectoContraTercerosArt1724 true true = true := by
  decide

example :
    admiteTestigosObligacionEscritaArt1725 true = false ∧
    actoRequiereConstanciaEscritaArt1726 ⟨79⟩ = false ∧
    actoRequiereConstanciaEscritaArt1726 ⟨80⟩ = false ∧
    actoRequiereConstanciaEscritaArt1726 ⟨81⟩ = true ∧
    admiteTestigosDemandaArt1727 ⟨80⟩ ⟨80⟩ false = true ∧
    admiteTestigosDemandaArt1727 ⟨81⟩ ⟨81⟩ false = false ∧
    admiteTestigosDemandaArt1727 ⟨50⟩ ⟨81⟩ true = false ∧
    admiteTestigosPorExcepcionArt1728 true false false = true ∧
    presuncionJudicialValidaArt1729 .judicial true true true = true ∧
    confesionJudicialPlenaFeArt1730 true false false = true ∧
    calificarContratoPrecioMixtoArt1733 ⟨600⟩ ⟨400⟩ = .permuta ∧
    calificarContratoPrecioMixtoArt1733 ⟨400⟩ ⟨600⟩ = .compraventa ∧
    habilParaCompraventaArt1734 false = true ∧
    compraventaPermitidaEntreFamiliaresArt1735 true false = false ∧
    ventaAdministradorPublicoValidaArt1736 false true = true ∧
    compraPorFuncionarioOJudicialProhibidaArt1737 true false = true ∧
    tutorPuedeComprarBienesPupiloArt1738 true = true ∧
    ventaPerfectaArt1740 true true false true = true ∧
    puedeRetractarsePorSolemnidadPactadaArt1741 false false = true := by
  decide

example :
    montoRestitucionArrasRetractoArt1742 true ⟨100⟩ = ⟨200⟩ ∧
    montoRestitucionArrasRetractoArt1742 false ⟨100⟩ = ⟨0⟩ ∧
    puedeRetractarseConArrasEnTiempoArt1743 ⟨1⟩ false false = true ∧
    puedeRetractarseConArrasEnTiempoArt1743 ⟨2⟩ false false = true ∧
    puedeRetractarseConArrasEnTiempoArt1743 ⟨3⟩ false false = false ∧
    arrasPerfeccionanVentaArt1744 true = true ∧
    costosEscrituraCargoVendedorArt1745 false = true ∧
    precioDeterminadoValidoArt1747 true = true ∧
    determinacionPrecioPorTerceroValidaArt1748 false true false = true ∧
    cosaPuedeVenderseArt1749 false = true ∧
    ventaBienesDesignadosValidaArt1750 true false = true ∧
    comuneroPuedeVenderCuotaSinConsensoArt1751 false = true ∧
    ventaCosaFuturaSurteEfectoArt1752 false true = true ∧
    ventaCosaExistenteEfectivaArt1753 false = true ∧
    ventaCosaAjenaValidaArt1754 = true ∧
    compraCosaPropiaValidaArt1755 = false ∧
    frutosPertenecenACompradorArt1756 false false = true ∧
    compradorPreferidoDobleVentaArt1757 true false false false false = true ∧
    ratificacionDuenoConvalidaVentaAjenaArt1758 true = true ∧
    primerCompradorConsolidadoArt1759 true = true ∧
    riesgoEspecieVendidaEsDelCompradorArt1760 true true = false ∧
    riesgoPesoCuentaMedidaEsDelCompradorArt1761 false true true = true ∧
    puedeDesistirPorIncomparecenciaArt1762 true = true ∧
    contratoVentaAPruebaPerfeccionadoArt1763 true = true ∧
    costosPuestaDisposicionCargoVendedorArt1765 false = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque16
