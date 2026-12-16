import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque08

Formalización granular integral de las 105 unidades del Bloque08 del
**Código de Comercio del Ecuador** (`codigo-de-comercio`, Arts. 737–841):
- Libro VI, Capítulo II, Secciones I–IV: Seguros de daños (disposiciones comunes,
  incendio, responsabilidad civil y transporte) (Arts. 737–766)
- Libro VI, Capítulo II, Secciones V–VI: Seguros de personas, vida y asistencia médica
  (Arts. 767–788)
- Libro VI, Capítulo III: Del reaseguro (Arts. 789–794)
- Libro VII, Título I, Capítulos I–VII: Contrato de transporte terrestre de pasajeros y de
  mercancías, obligaciones del generador, transportista y consignatario (Arts. 795–841).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque08

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque08"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-737", "art-738", "art-739", "art-740", "art-741", "art-742", "art-743", "art-744"
  , "art-745", "art-746", "art-747", "art-748", "art-749", "art-750", "art-751", "art-752"
  , "art-753", "art-754", "art-755", "art-756", "art-757", "art-758", "art-759", "art-760"
  , "art-761", "art-762", "art-763", "art-764", "art-765", "art-766", "art-767", "art-768"
  , "art-769", "art-770", "art-771", "art-772", "art-773", "art-774", "art-775", "art-776"
  , "art-777", "art-778", "art-779", "art-780", "art-781", "art-782", "art-783", "art-784"
  , "art-785", "art-786", "art-787", "art-788", "art-789", "art-790", "art-791", "art-792"
  , "art-793", "art-794", "art-795", "art-796", "art-797", "art-798", "art-799", "art-800"
  , "art-801", "art-802", "art-803", "art-804", "art-805", "art-806", "art-807", "art-808"
  , "art-809", "art-810", "art-811", "art-812", "art-813", "art-814", "art-815", "art-816"
  , "art-817", "art-818", "art-819", "art-820", "art-821", "art-822", "art-823", "art-824"
  , "art-825", "art-826", "art-827", "art-828", "art-829", "art-830", "art-831", "art-832"
  , "art-833", "art-834", "art-835", "art-836", "art-837", "art-838", "art-839", "art-840"
  , "art-841"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive FormaPagoIndemnizacionArt737 where
  | dinero
  | reposicion
  | reparacion
  | reconstruccion
  deriving DecidableEq, Repr, BEq

inductive CausaDanoIncendioArt749 where
  | llamas
  | simpleCombustion
  | humoMismoIncendio
  | rayo
  | medidasEvitarPropagacion
  deriving DecidableEq, Repr, BEq

inductive EstadoSeguroProfesionalArt755 where
  | vigente
  | suspendidoConDevolucionPrima
  | terminadoConDevolucionPrima
  deriving DecidableEq, Repr, BEq

inductive ModalidadTransporteArt759 where
  | terrestre
  | maritima
  | aerea
  | multimodal
  deriving DecidableEq, Repr, BEq

inductive InteresSeguroPersonasArt767 where
  | propiaVida
  | obligadoAlimentosCodigoCivil
  | perjuicioEconomicoOMoralPorMuerte
  deriving DecidableEq, Repr, BEq

inductive TituloBeneficiarioArt770 where
  | gratuito
  | oneroso
  deriving DecidableEq, Repr, BEq

inductive DestinatarioConmorienciaArt772 where
  | conyugeYHerederosAsegurado
  | herederosBeneficiario
  deriving DecidableEq, Repr, BEq

inductive ConceptoTransporteArt795 where
  | demoraje
  | destinatarioOConsignatario
  | flete
  | flota
  | generadorCarga
  | guiaRemisionCartaPorte
  | mercancias
  | operadorTransporteTerrestre
  | pasaje
  | pasajero
  | tarifa
  | transportistaOPorteador
  | tituloHabilitante
  | tripulacion
  | vehiculoHabilitado
  deriving DecidableEq, Repr, BEq

structure DatosPasajeArt802 where
  origenYDestino : Bool
  rutaYHora : Bool
  nombrePasajero : Bool
  asientoOLocalidad : Bool
  capacidadEquipajePermitida : Bool
  deriving DecidableEq, Repr, BEq

structure DatosGuiaRemisionArt811 where
  fechadaYFirmadaDuplicado : Bool
  identificacionPartes : Bool
  descripcionCantidadPesoObjetos : Bool
  origenYEntrega : Bool
  valorFleteOPorte : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 737–794: Daños, Personas, Reaseguro)
-- ============================================================================

/-- Art. 737 CCom: pago de indemnización en dinero o mediante reposición, reparación o
    reconstrucción de la cosa asegurada, a opción del asegurador. -/
def modalidadIndemnizacionValidaArt737 (f : FormaPagoIndemnizacionArt737) (elegidaPorAsegurador : Bool) : Bool :=
  match f with
  | .dinero => elegidaPorAsegurador
  | .reposicion => elegidaPorAsegurador
  | .reparacion => elegidaPorAsegurador
  | .reconstruccion => elegidaPorAsegurador

/-- Art. 738 CCom: exceso del seguro sobre valor real obliga a reducirlo y devolver la prima
    correspondiente al importe del exceso por todo el período. -/
def primaDevolucionSobreseguroArt738
    (primaTotal valorAsegurado valorRealInteres : CentavosUSD) : CentavosUSD :=
  if valorAsegurado.valor == 0 || valorAsegurado.valor ≤ valorRealInteres.valor then ⟨0⟩
  else
    let exceso := valorAsegurado.valor - valorRealInteres.valor
    ⟨(primaTotal.valor * exceso) / valorAsegurado.valor⟩

/-- Art. 739 CCom: en coexistencia de seguros, la cuota del seguro ineficaz por liquidación
    forzosa se distribuye proporcionalmente entre los demás si hubo buena fe (aviso escrito). -/
def cuotaAsumidaPorOtrosAseguradoresArt739
    (liquidacionForzosaAsegurador dioAvisoEscritoCoexistencia : Bool) (cuotaIneficaz : CentavosUSD) : CentavosUSD :=
  if liquidacionForzosaAsegurador && dioAvisoEscritoCoexistencia then cuotaIneficaz else ⟨0⟩

/-- Art. 740 CCom: subrogación legal del asegurador hasta el monto indemnizado pagado;
    oponibilidad de excepciones del tercero responsable contra el damnificado. -/
def montoSubrogacionAseguradorArt740 (indemnizacionPagada deudaTerceroResponsable : CentavosUSD) : CentavosUSD :=
  ⟨min indemnizacionPagada.valor deudaTerceroResponsable.valor⟩

/-- Art. 741 CCom: prohibición de subrogación contra responsables dependientes del asegurado,
    cónyuge/conviviente o parientes dentro de `4`to grado de consanguinidad o `2`do de afinidad,
    salvo dolo o cobertura por contrato de seguro. -/
def maxGradoConsanguinidadInmuneArt741 : Nat := 4
def maxGradoAfinidadInmuneArt741 : Nat := 2

def procedeSubrogacionContraCausanteArt741
    (esResponsablePorLeyAsegurado esConyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat)
    (hayDolo amparadoPorSeguro : Bool) : Bool :=
  if hayDolo || amparadoPorSeguro then true
  else
    let inmuneConsang := gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadInmuneArt741
    let inmuneAfin := gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadInmuneArt741
    !esResponsablePorLeyAsegurado && !esConyugeOConviviente && !inmuneConsang && !inmuneAfin

/-- Art. 742 CCom: en infraseguro, indemnización a prorrata salvo estipulación a primer riesgo. -/
def indemnizacionInfraseguroArt742
    (montoDano sumaAsegurada valorReal : CentavosUSD) (pactoAPrimerRiesgo : Bool) : CentavosUSD :=
  if pactoAPrimerRiesgo then ⟨min montoDano.valor sumaAsegurada.valor⟩
  else if valorReal.valor == 0 then ⟨0⟩
  else ⟨(montoDano.valor * sumaAsegurada.valor) / valorReal.valor⟩

/-- Art. 743 CCom: retención judicial de indemnización de bien prendado o hipotecado en juicio
    ejecutivo hasta el valor de los créditos, salvo pagos anteriores a notificación judicial. -/
def indemnizacionRetenidaPorGravamenArt743
    (notificadoJudicialmente : Bool) (indemnizacion valorCreditos : CentavosUSD) : CentavosUSD :=
  if notificadoJudicialmente then ⟨min indemnizacion.valor valorCreditos.valor⟩
  else ⟨0⟩

/-- Art. 744 CCom: subsistencia del contrato de seguro tras transmisión a título universal con
    responsabilidad solidaria de herederos o adquirentes. -/
def contratoSubsisteTransmisionUniversalArt744 (transmisionTituloUniversal : Bool) : Bool :=
  transmisionTituloUniversal

/-- Art. 745 CCom: extinción automática en transmisión a título singular salvo subsistencia de
    interés asegurable en el asegurado y no terminación por el asegurador. -/
def contratoSubsisteTransmisionSingularArt745
    (subsisteInteresEnAsegurado aseguradorTerminaConDevolucionPrima : Bool) : Bool :=
  subsisteInteresEnAsegurado && !aseguradorTerminaConDevolucionPrima

/-- Art. 746 CCom: oponibilidad al cesionario legal o convencional de las excepciones oponibles
    al cedente. -/
def excepcionOponibleACesionarioArt746 (excepcionOponibleACedente : Bool) : Bool :=
  excepcionOponibleACedente

/-- Art. 747 CCom: prohibición de abandono de cosas aseguradas en siniestro salvo acuerdo. -/
def abandonoCosaAseguradaPermitidoArt747 (acuerdoPartesContratantes : Bool) : Bool :=
  acuerdoPartesContratantes

/-- Art. 748 CCom: franquicia deducible por cuenta del asegurado que debe superarse para pago. -/
def aplicarFranquiciaDeducibleArt748 (montoReclamacion franquiciaDeducible : CentavosUSD) : CentavosUSD :=
  ⟨montoReclamacion.valor - franquiciaDeducible.valor⟩

/-- Art. 749 CCom: cobertura del seguro de incendio por llamas, combustión, humo, rayo y
    medidas adoptadas para evitar la propagación del siniestro. -/
def danoIncendioCubiertoArt749 (c : CausaDanoIncendioArt749) : Bool :=
  match c with
  | .llamas => true
  | .simpleCombustion => true
  | .humoMismoIncendio => true
  | .rayo => true
  | .medidasEvitarPropagacion => true

/-- Art. 750 CCom: posibilidad de contratar seguros adicionales que amplíen la cobertura de incendio. -/
def ampliacionIncendioPermitidaArt750 (acordadoSeguroAdicional : Bool) : Bool :=
  acordadoSeguroAdicional

/-- Art. 751 CCom: exclusión de terremoto, temblor, erupción volcánica u otra convulsión de la
    naturaleza en seguro de incendio, salvo pacto en contrario. -/
def convulsionNaturalCubiertaIncendioArt751 (pactoEnContrario : Bool) : Bool :=
  pactoEnContrario

/-- Art. 752 CCom: asegurabilidad de la responsabilidad civil contractual, extracontractual y
    la culpa grave dentro de los límites fijados en el contrato. -/
def responsabilidadCivilAsegurableArt752 (esDolo : Bool) (indemnizacionPecuniaria montoCubierto : CentavosUSD) : Bool :=
  !esDolo && decide (indemnizacionPecuniaria.valor ≤ montoCubierto.valor)

/-- Art. 753 CCom: gastos de defensa civil a cargo del asegurador salvo dolo, exclusión o
    rechazo de abogados propuestos; prorrata si condena excede suma asegurada. -/
def gastosDefensaCivilCubiertosArt753
    (provieneDolo expresamenteExcluida rechazoAbogadosAsegurador : Bool)
    (gastosProceso sumaAsegurada condenaTotal : CentavosUSD) : CentavosUSD :=
  if provieneDolo || expresamenteExcluida || rechazoAbogadosAsegurador then ⟨0⟩
  else if condenaTotal.valor ≤ sumaAsegurada.valor || condenaTotal.valor == 0 then gastosProceso
  else ⟨(gastosProceso.valor * sumaAsegurada.valor) / condenaTotal.valor⟩

/-- Art. 754 CCom: nulidad relativa del seguro de responsabilidad profesional cuando al celebrar
    el contrato el asegurado no es legalmente hábil para ejercer la profesión. -/
def seguroResponsabilidadProfesionalValidoArt754 (habilEjercerAlCelebrar : Bool) : Bool :=
  habilEjercerAlCelebrar

/-- Art. 755 CCom: terminación del seguro de responsabilidad profesional por inhabilitación
    legal o suspensión durante suspensión profesional, con devolución proporcional de prima. -/
def estadoSeguroProfesionalArt755 (inhabilitadoLegalmente suspendidoProfesionalmente : Bool) : EstadoSeguroProfesionalArt755 :=
  if inhabilitadoLegalmente then .terminadoConDevolucionPrima
  else if suspendidoProfesionalmente then .suspendidoConDevolucionPrima
  else .vigente

/-- Art. 756 CCom: pérdida de indemnización por transacción o reconocimiento de responsabilidad
    sin aprobación previa expresa del asegurador, salvo declaración judicial bajo juramento. -/
def pierdeIndemnizacionPorArregloArt756
    (arregloSinAprobacionAsegurador compelidoBajoJuramentoJudicial : Bool) : Bool :=
  arregloSinAprobacionAsegurador && !compelidoBajoJuramentoJudicial

/-- Art. 757 CCom: carencia de acción directa exclusiva del tercero perjudicado contra el
    asegurador, sin perjuicio de demandar al asegurado pidiendo se cuente con la aseguradora. -/
def accionTerceroPerjudicadoProcedeArt757
    (demandaDirectaExclusivaAsegurador demandaAlAseguradoContandoConAseguradora : Bool) : Bool :=
  !demandaDirectaExclusivaAsegurador && demandaAlAseguradoContandoConAseguradora

/-- Art. 759 CCom: contenido específico de la póliza de seguro de transporte. -/
def polizaTransporteValidaArt759
    (claseMercaderiaYEmpaque formaMedioYLugarEntrega : Bool)
    (transportaDinero detallaSeguridadesYMaximosPorViaje : Bool)
    (_mod : ModalidadTransporteArt759) : Bool :=
  claseMercaderiaYEmpaque && formaMedioYLugarEntrega &&
  (!transportaDinero || detallaSeguridadesYMaximosPorViaje)

/-- Art. 760 CCom: vigencia de cobertura de transporte desde puesta a disposición del porteador
    hasta llegada al destino indicado (extensible de común acuerdo). -/
def transporteEnVigenciaCoberturaArt760
    (mercanciaADisposicionPorteador llegoADestino extensionAcordada : Bool) : Bool :=
  mercanciaADisposicionPorteador && (!llegoADestino || extensionAcordada)

/-- Art. 761 CCom: el asegurador gana la prima desde que los riesgos empiezan a correr por su cuenta. -/
def primaTransporteGanadaArt761 (riesgosCorriendoPorAsegurador : Bool) : Bool :=
  riesgosCorriendoPorAsegurador

/-- Art. 762 CCom: cobertura por culpa o dolo de encargados de recepción, transporte o entrega. -/
def danoPorEncargadoTransporteCubiertoArt762 (causadoPorEncargadoRecepcionTransporteEntrega : Bool) : Bool :=
  causadoPorEncargadoRecepcionTransporteEntrega

/-- Art. 763 CCom: exclusión de deterioros por transcurso del tiempo y riesgos excluidos. -/
def riesgoTransporteCubiertoArt763 (deterioroPorTiempo riesgoExpresamenteExcluido : Bool) : Bool :=
  !deterioroPorTiempo && !riesgoExpresamenteExcluido

/-- Art. 764 CCom: inclusión facultativa de porcentaje adicional por lucro cesante sobre costo en destino. -/
def montoMaximoTransporteConLucroArt764 (costoEnDestino porcentajeLucroCesante : CentavosUSD) : CentavosUSD :=
  ⟨costoEnDestino.valor + porcentajeLucroCesante.valor⟩

/-- Art. 765 CCom: legitimación para contratar seguro de transporte por propietario o responsable
    de conservación (comisionista o transportista), declarando el interés asegurado. -/
def legitimadoSeguroTransporteArt765
    (esPropietarioOResponsableConservacion interesExpresadoEnPoliza : Bool) : Bool :=
  esPropietarioOResponsableConservacion && interesExpresadoEnPoliza

/-- Art. 767 CCom: interés asegurable en seguros de personas (propia vida, alimentos o perjuicio). -/
def tieneInteresSeguroPersonasArt767 (i : InteresSeguroPersonasArt767) : Bool :=
  match i with
  | .propiaVida => true
  | .obligadoAlimentosCodigoCivil => true
  | .perjuicioEconomicoOMoralPorMuerte => true

/-- Art. 768 CCom: libre asignación contractual del valor del interés asegurable en personas. -/
def valorSeguroPersonasValidoArt768 (asignadoLibrementePorPartes : Bool) : Bool :=
  asignadoLibrementePorPartes

/-- Art. 769 CCom: amparos accesorios patrimoniales (gastos médicos/clínicos/quirúrgicos/farmacéuticos)
    son indemnizatorios y se rigen por las normas de seguros de daños. -/
def amparoAccesorioEsIndemnizatorioArt769 (esGastoMedicoOClinicoPatrimonial : Bool) : Bool :=
  esGastoMedicoOClinicoPatrimonial

/-- Art. 770 CCom: clasificación del beneficiario en gratuito (por defecto) u oneroso. -/
def clasificarTituloBeneficiarioArt770 (estipulacionOnerosa : Bool) : TituloBeneficiarioArt770 :=
  if estipulacionOnerosa then .oneroso else .gratuito

/-- Art. 771 CCom: derecho de herederos del asegurado a falta de beneficiario o en muerte simultánea. -/
def herederosTienenDerechoSeguroArt771 (faltaBeneficiario muerteSimultanea : Bool) : Bool :=
  faltaBeneficiario || muerteSimultanea

/-- Art. 772 CCom: destino del seguro ante conmoriencia asegurado-beneficiario según título. -/
def destinatarioConmorienciaSeguroArt772 (t : TituloBeneficiarioArt770) : DestinatarioConmorienciaArt772 :=
  match t with
  | .gratuito => .conyugeYHerederosAsegurado
  | .oneroso => .herederosBeneficiario

/-- Art. 773 CCom: en seguro sobre vida del deudor, el acreedor cobra únicamente el saldo impago
    de la deuda, entregándose el remanente a los demás beneficiarios. -/
def montoAcreedorSeguroDeudorArt773 (montoSeguro saldoImpagoDeuda : CentavosUSD) : CentavosUSD :=
  ⟨min montoSeguro.valor saldoImpagoDeuda.valor⟩

/-- Art. 774 CCom: facultad personalísima del asegurado de revocar beneficiario, salvo si es a
    título oneroso mientras subsista el interés y sin consentimiento expreso del beneficiario. -/
def revocacionBeneficiarioValidaArt774
    (esAsegurado : Bool) (t : TituloBeneficiarioArt770)
    (subsisteInteresLegitimo consentimientoExpresoBeneficiario : Bool) : Bool :=
  match t with
  | .gratuito => esAsegurado
  | .oneroso => esAsegurado && (!subsisteInteresLegitimo || consentimientoExpresoBeneficiario)

/-- Art. 775 CCom: disposición del derecho por el beneficiario en vida del asegurado solo si es
    a título oneroso y con consentimiento escrito del asegurado. -/
def beneficiarioPuedeDisponerDerechoArt775
    (aseguradoFallecido : Bool) (t : TituloBeneficiarioArt770) (consentimientoEscritoAsegurado : Bool) : Bool :=
  if aseguradoFallecido then true
  else match t with
    | .gratuito => false
    | .oneroso => consentimientoEscritoAsegurado

/-- Art. 776 CCom: indignidad del beneficiario autor o cómplice de muerte intencional del asegurado. -/
def beneficiarioConservaDerechoTrasMuerteArt776 (autorOCompliceMuerteIntencional : Bool) : Bool :=
  !autorOCompliceMuerteIntencional

/-- Art. 777 CCom: mera ausencia no da derecho; procedencia del reclamo tras declaratoria de
    muerte presunta por desaparecimiento. -/
def reclamacionPorDesaparicionProcedeArt777 (declaratoriaMuertePresunta : Bool) : Bool :=
  declaratoriaMuertePresunta

/-- Art. 778 CCom: oponibilidad de cesión nominativa (aceptación expresa) y de cambio de
    beneficiario (notificación escrita oportuna). -/
def cambioOCesionVidaOponibleArt778
    (esCesionContrato aceptacionExpresaAsegurador notificacionEscritaOportuna : Bool) : Bool :=
  if esCesionContrato then aceptacionExpresaAsegurador
  else notificacionEscritaOportuna

/-- Art. 779 CCom: falta de pago de la prima por más de `30` días produce caducidad en seguros
    de vida, salvo aplicación del régimen de protección del Art. 780. -/
def diasMoraCaducidadVidaArt779 : Dias := ⟨30⟩

def polizaVidaCaducadaArt779 (diasMora : Dias) (aplicaExcepcionArt780 : Bool) : Bool :=
  !aplicaExcepcionArt780 && decide (diasMora.valor > diasMoraCaducidadVidaArt779.valor)

/-- Art. 780 CCom: tras pagar primas de los `2` primeros años, hay gracia de `3` meses desde el
    último pago (no aplica a temporales de muerte ni salud prepagada); en planes de ahorro
    caduca si primas atrasadas y préstamos exceden valor de rescate. -/
def aniosPagadosProteccionCaducidadArt780 : Anios := ⟨2⟩
def mesesGraciaPagoAtrasadoArt780 : Meses := ⟨3⟩

def caducidadVidaConAntiguedadArt780
    (esSeguroTemporalMuerte esPlanAhorro : Bool)
    (aniosPagados : Anios) (mesesDesdeUltimoPago : Meses)
    (atrasosYPrestamos valorRescate : CentavosUSD) : Bool :=
  if esSeguroTemporalMuerte then true
  else if aniosPagados.valor < aniosPagadosProteccionCaducidadArt780.valor then true
  else if esPlanAhorro then decide (atrasosYPrestamos.valor > valorRescate.valor)
  else decide (mesesDesdeUltimoPago.valor > mesesGraciaPagoAtrasadoArt780.valor)

/-- Art. 781 CCom: tabla de valores garantizados a partir del `2`do año de vigencia. -/
def anioInicioTablaValoresArt781 : Anios := ⟨2⟩

def polizaRequiereValorGarantizadoArt781 (anioPoliza : Anios) : Bool :=
  decide (anioPoliza.valor ≥ anioInicioTablaValoresArt781.valor)

/-- Art. 782 CCom: en seguro de vida solo puede excluirse el suicidio ocurrido durante los `2`
    primeros años de vigencia del contrato. -/
def aniosExclusionSuicidioArt782 : Anios := ⟨2⟩

def suicidioExcluibleArt782 (aniosVigencia : Anios) : Bool :=
  decide (aniosVigencia.valor ≤ aniosExclusionSuicidioArt782.valor)

/-- Art. 783 CCom: validez de seguros conjuntos recíprocos en un mismo contrato. -/
def seguroConjuntoValidoArt783 (dosOMasPersonasReciproco : Bool) : Bool :=
  dosOMasPersonasReciproco

/-- Art. 784 CCom: prohibición de alegar nulidad por error en declaración de buena fe exenta de culpa. -/
def aseguradorPuedeAlegarNulidadErrorArt784 (buenaFeExentaDeCulpa : Bool) : Bool :=
  !buenaFeExentaDeCulpa

/-- Art. 785 CCom: indisputabilidad del seguro de vida transcurridos `2` años en vida del
    asegurado desde perfeccionamiento o rehabilitación. -/
def aniosIndisputabilidadVidaArt785 : Anios := ⟨2⟩

def seguroVidaIndisputableArt785 (aseguradoConVida : Bool) (aniosTranscurridos : Anios) : Bool :=
  aseguradoConVida && decide (aniosTranscurridos.valor ≥ aniosIndisputabilidadVidaArt785.valor)

/-- Art. 786 CCom: rehabilitación de póliza caducada dentro de los `5` años posteriores a la caducidad. -/
def aniosPlazoRehabilitacionArt786 : Anios := ⟨5⟩

def rehabilitacionPolizaProcedeArt786
    (aniosDesdeCaducidad : Anios) (cumpleRequisitosOExpresaVoluntad : Bool) : Bool :=
  cumpleRequisitosOExpresaVoluntad && decide (aniosDesdeCaducidad.valor ≤ aniosPlazoRehabilitacionArt786.valor)

/-- Art. 787 CCom: prohibición absoluta al asegurador de revocar unilateralmente el seguro de vida. -/
def aseguradorPuedeRevocarVidaArt787 (_causalInvocada : Bool) : Bool :=
  false

/-- Art. 788 CCom: error sobre edad no anula salvo fuera de límites de tarifa; ajuste matemático
    proporcional del valor del seguro según la prima efectivamente pagada. -/
def ajusteSeguroPorErrorEdadArt788
    (edadFueraLimitesTarifa : Bool) (valorSeguro primaPagada primaEdadReal : CentavosUSD) : CentavosUSD :=
  if edadFueraLimitesTarifa || primaEdadReal.valor == 0 then ⟨0⟩
  else ⟨(valorSeguro.valor * primaPagada.valor) / primaEdadReal.valor⟩

/-- Art. 789 CCom: definición de reaseguro y retrocesión; persona jurídica debidamente autorizada. -/
def esContratoReaseguroValidoArt789 (reaseguradorAutorizadoOperar : Bool) : Bool :=
  reaseguradorAutorizadoOperar

/-- Art. 790 CCom: el reasegurador sigue la suerte del cedente en sus mismas obligaciones,
    salvo mala fe comprobada del asegurador. -/
def reaseguroSurtEfectosArt790 (malaFeComprobadaAsegurador prescripcionNoInferiorAsegurado : Bool) : Bool :=
  !malaFeComprobadaAsegurador && prescripcionNoInferiorAsegurado

/-- Art. 791 CCom: legitimación exclusiva de los reasegurados para reclamar bajo póliza de reaseguro. -/
def legitimadoReclamarReaseguroArt791 (esReasegurado : Bool) : Bool :=
  esReasegurado

/-- Art. 792 CCom: el reaseguro no modifica obligaciones del asegurador ni concede acción
    directa al asegurado contra el reasegurador. -/
def aseguradoTieneAccionDirectaReaseguradorArt792 (_hayReaseguro : Bool) : Bool :=
  false

/-- Art. 793 CCom: la liquidación forzosa del reasegurado carece de influencia en el ajuste a
    cargo del reasegurador. -/
def liquidacionReduceAjusteReaseguroArt793 (_enLiquidacionForzosa : Bool) : Bool :=
  false

-- ============================================================================
-- 3. Reglas ejecutables puras y totales (Arts. 795–841: Transporte Terrestre)
-- ============================================================================

/-- Art. 795 CCom: definiciones del título de transporte terrestre y acreditación de origen lícito
    mediante guía de remisión legítima y concordante con la mercadería. -/
def guiaRemisionAcreditaOrigenLicitoArt795
    (_c : ConceptoTransporteArt795) (documentosLegitimosYValidos datosConcuerdanConMercaderia : Bool) : Bool :=
  documentosLegitimosYValidos && datosConcuerdanConMercaderia

/-- Art. 796 CCom: obligatoriedad nacional y medidas de acción afirmativa prioritaria. -/
def cumpleAmbitoYAtencionPrioritariaArt796 (adoptaMedidasAtencionPrioritaria : Bool) : Bool :=
  adoptaMedidasAtencionPrioritaria

/-- Art. 797 CCom: responsabilidad del dueño de la carga por costos y sanciones de cambios
    durante el transporte condicionados a modificación contractual. -/
def duenoCargaResponsableCambioArt797 (modificacionContractualAcordada : Bool) : Bool :=
  modificacionContractualAcordada

/-- Art. 798 CCom: suspensión unilateral del contrato de transporte por caso fortuito o fuerza mayor. -/
def suspensionUnilateralTransporteProcedeArt798 (casoFortuitoOFuerzaMayorImpideContinuar : Bool) : Bool :=
  casoFortuitoOFuerzaMayorImpideContinuar

/-- Art. 799 CCom: requisito de flota registrada y con títulos habilitantes vigentes. -/
def flotaHabilitadaParaContratoArt799 (flotaRegistrada titulosHabilitantesVigentes : Bool) : Bool :=
  flotaRegistrada && titulosHabilitantesVigentes

/-- Art. 800 CCom: definición de Contrato de Transporte Terrestre de Pasajeros (CTTP). -/
def esContratoCTTPArt800 (pagoPasaje condicionesAutorizadasYOfrecidas : Bool) : Bool :=
  pagoPasaje && condicionesAutorizadasYOfrecidas

/-- Art. 801 CCom: emisión de pasaje y exigencia de exhibición/entrega del talón para reclamar
    el equipaje en destino. -/
def puedeReclamarEquipajeConTalonArt801 (exhibeYEntregaTalon : Bool) : Bool :=
  exhibeYEntregaTalon

/-- Art. 802 CCom: valor probatorio y contenido obligatorio mínimo del pasaje. -/
def pasajeValidoArt802 (d : DatosPasajeArt802) : Bool :=
  d.origenYDestino && d.rutaYHora && d.nombrePasajero &&
  d.asientoOLocalidad && d.capacidadEquipajePermitida

/-- Art. 803 CCom: obligación de restitución del equipaje entregado al transportista y prueba
    de entrega/declaración en caso de pérdida o daño. -/
def transportistaObligadoRestituirEquipajeArt803 (equipajeEntregadoATransportista : Bool) : Bool :=
  equipajeEntregadoATransportista

/-- Art. 804 CCom: exoneración respecto a dinero, alhajas, documentos o efectos de gran valor
    cuando no se haya declarado su contenido. -/
def operadorResponsableObjetosValorArt804 (contenidoDeclarado : Bool) : Bool :=
  contenidoDeclarado

/-- Art. 805 CCom: presunción de buen estado del equipaje y facultad de rechazo si está
    deteriorado, es peligroso o de dudosa procedencia. -/
def transportistaPuedeRechazarEquipajeArt805 (deteriorado peligrosODudosaProcedencia : Bool) : Bool :=
  deteriorado || peligrosODudosaProcedencia

/-- Art. 806 CCom: responsabilidad por seguridad de pasajero y equipaje tras ingreso/consignación,
    con exoneración por caso fortuito o fuerza mayor (y obligación de póliza). -/
def transportistaResponsablePasajeroArt806
    (pasajeroOEquipajeConsignado casoFortuitoOFuerzaMayor : Bool) : Bool :=
  pasajeroOEquipajeConsignado && !casoFortuitoOFuerzaMayor

/-- Art. 807 CCom: plazo de `15` días desde entrega (o fecha debida) para reclamar directamente
    al transportista por pérdida o daño de equipaje. -/
def plazoReclamoEquipajeDiasArt807 : Dias := ⟨15⟩

def reclamoDirectoEquipajeEnPlazoArt807 (diasDesdeEntregaODebida : Dias) : Bool :=
  decide (diasDesdeEntregaODebida.valor ≤ plazoReclamoEquipajeDiasArt807.valor)

/-- Art. 808 CCom: obligatoriedad de seguro de responsabilidad civil para operadoras de pasajeros. -/
def operadoraPasajerosAseguradaArt808 (cuentaConSeguroResponsabilidad : Bool) : Bool :=
  cuentaConSeguroResponsabilidad

/-- Art. 809 CCom: definición de Contrato de Transporte Terrestre de Mercancías (CTTM). -/
def esContratoCTTMArt809 (transportistaAutorizado trasladoPorFlete : Bool) : Bool :=
  transportistaAutorizado && trasladoPorFlete

/-- Art. 810 CCom: perfeccionamiento consensual del CTTM sin escrito siempre que exista guía
    de remisión o carta de porte. -/
def contratoCTTMEficazArt810 (constaPorEscrito transportadoConGuiaRemision : Bool) : Bool :=
  constaPorEscrito || transportadoConGuiaRemision

/-- Art. 811 CCom: requisitos mínimos de la guía de remisión y exclusión de responsabilidad por
    mercancía no detallada. -/
def guiaRemisionCompletaArt811 (g : DatosGuiaRemisionArt811) (mercanciaDetallada : Bool) : Bool :=
  g.fechadaYFirmadaDuplicado && g.identificacionPartes &&
  g.descripcionCantidadPesoObjetos && g.origenYEntrega && g.valorFleteOPorte &&
  mercanciaDetallada

/-- Art. 812 CCom: deberes del generador (entrega en lugar/tiempo, embalaje, documentos y
    respeto de límites de pesos y dimensiones). -/
def generadorCumpleEntregaArt812
    (entregadaTiempoLugar embaladaYDocumentada dentroLimitesPesoYDimensiones : Bool) : Bool :=
  entregadaTiempoLugar && embaladaYDocumentada && dentroLimitesPesoYDimensiones

/-- Art. 813 CCom: presunción de entrega de carga en buenas condiciones si falta enunciación de
    estado o solo existe guía de remisión. -/
def presumeCargaBuenEstadoArt813 (sinReservaEstadoEnContratoOConSoloGuia : Bool) : Bool :=
  sinReservaEstadoEnContratoOConSoloGuia

/-- Art. 814 CCom: estipulación contractual de formas de pago y anticipos del flete. -/
def pagoFleteAcordadoValidoArt814 (formaPagoYAnticiposDefinidos : Bool) : Bool :=
  formaPagoYAnticiposDefinidos

/-- Art. 815 CCom: ante falta de entrega de carga en tiempo/lugar convenidos, el transportista
    puede terminar exigiendo la mitad (`50 %` = `5000` bps) del flete estipulado. -/
def porcentajeMitadFleteBpsArt815 : PuntosBase := ⟨5000⟩

def compensacionFaltaEntregaGeneradorArt815 (fleteEstipulado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase fleteEstipulado.valor porcentajeMitadFleteBpsArt815⟩

/-- Art. 816 CCom: demora del consignatario en recibir la carga obliga al pago de daños,
    perjuicios y gastos causados al porteador. -/
def consignatarioResponsableDemoraRecepcionArt816 (demoraEnRecepcion : Bool) : Bool :=
  demoraEnRecepcion

/-- Art. 817 CCom: responsabilidad exclusiva del generador por daños por falta de documentación,
    salvo cuando tal obligación corresponda al transportador. -/
def generadorResponsableFaltaDocumentosArt817
    (faltanDocumentosNecesarios obligacionCorrespondiaATransportador : Bool) : Bool :=
  faltanDocumentosNecesarios && !obligacionCorrespondiaATransportador

/-- Art. 818 CCom: caso fortuito/fuerza mayor soportado por generador/consignatario, salvo dolo
    o culpa del transportista/auxiliares, falta de cuidados en accidente o desacato de instrucciones. -/
def transportistaResponsableMercanciaArt818
    (doloOCulpaPropiaOAuxiliares faltoCuidadoAccidente desacatoInstrucciones : Bool) : Bool :=
  doloOCulpaPropiaOAuxiliares || faltoCuidadoAccidente || desacatoInstrucciones

/-- Art. 819 CCom: responsabilidad solidaria del generador no propietario salvo responsabilidad
    exclusiva del transportador. -/
def generadorNoPropietarioSolidarioArt819 (responsabilidadExclusivaTransportador : Bool) : Bool :=
  !responsabilidadExclusivaTransportador

/-- Art. 820 CCom: irresponsabilidad del transportista por mercancía no detallada ni calidad
    superior a la declarada. -/
def reclamoMercanciaAdmisibleArt820 (mercanciaDetallada dentroCalidadDeclarada : Bool) : Bool :=
  mercanciaDetallada && dentroCalidadDeclarada

/-- Art. 821 CCom: obligatoriedad de cambio de destino o consignatario en camino cuando el
    generador entrega nueva documentación y cubre gastos o diferencia de flete. -/
def cambioDestinoEnCaminoObligatorioArt821
    (nuevoDestinoEnCamino entregoNuevaDocumentacionYGastos : Bool) : Bool :=
  nuevoDestinoEnCamino && entregoNuevaDocumentacionYGastos

/-- Art. 822 CCom: variación de destino que exija cambio de ruta o mayor duración requiere
    mutuo acuerdo sobre costos adicionales y respaldos. -/
def variacionRutaMayorDuracionValidaArt822
    (exigeCambioRutaOMayorDuracion mutuoAcuerdoCostosYRespaldos : Bool) : Bool :=
  !exigeCambioRutaOMayorDuracion || mutuoAcuerdoCostosYRespaldos

/-- Art. 823 CCom: negativa de recepción del consignatario imputa gastos y multas al generador
    si supera plazo y la mercancía se halla en las mismas condiciones pactadas. -/
def generadorAsumeGastosNoRecepcionArt823
    (consignatarioRechaza superaPlazoConvenido mercanciaEnMismasCondiciones : Bool) : Bool :=
  consignatarioRechaza && superaPlazoConvenido && mercanciaEnMismasCondiciones

/-- Art. 824 CCom: el flete lo debe el generador; el consignatario no puede retirar mercaderías
    en destino si el porte o flete no está completamente pagado. -/
def consignatarioPuedeRetirarMercanciaArt824 (fleteCompletamentePagado : Bool) : Bool :=
  fleteCompletamentePagado

/-- Art. 825 CCom: preferencia del propietario de mercaderías sobre todos los acreedores del
    porteador respecto al valor del vehículo por indemnizaciones de retardo, pérdida o avería. -/
def propietarioTienePreferenciaVehiculoArt825 (creditoPorRetardoPerdidaOAveria : Bool) : Bool :=
  creditoPorRetardoPerdidaOAveria

/-- Art. 826 CCom: deber del transportista de recibir, cargar, transportar y entregar según lo
    convenido y dentro de límites de pesos y dimensiones autorizados. -/
def transportistaCumpleRecepcionYEntregaArt826
    (cumpleTiempoLugarRutaYPlazos dentroLimitesPesosYDimensiones : Bool) : Bool :=
  cumpleTiempoLugarRutaYPlazos && dentroLimitesPesosYDimensiones

/-- Art. 827 CCom: a falta de plazo prefijado, obligación de conducción en el primer viaje al destino. -/
def cumpleConduccionSinPlazoPrefijadoArt827 (conducidaEnPrimerViajeAlDestino : Bool) : Bool :=
  conducidaEnPrimerViajeAlDestino

/-- Art. 828 CCom: responsabilidad del porteador por variación y desviación de ruta, salvo caso
    fortuito o fuerza mayor. -/
def porteadorResponsableDesviacionRutaArt828
    (desvioRuta casoFortuitoOFuerzaMayor : Bool) : Bool :=
  desvioRuta && !casoFortuitoOFuerzaMayor

/-- Art. 829 CCom: responsabilidad del transportista por todas las infracciones de tránsito
    durante el viaje y en entradas de origen y destino. -/
def transportistaResponsableInfraccionTransitoArt829 (ocurridaEnViajeOEntradasOrigenDestino : Bool) : Bool :=
  ocurridaEnViajeOEntradasOrigenDestino

/-- Art. 830 CCom: deber de conservación y custodia del transportista en carga, traslado y
    descarga; facultad del generador o consignatario de designar guardia o custodio. -/
def transportistaCustodiaMercanciaArt830 (desdeEntregaHastaDescarga : Bool) : Bool :=
  desdeEntregaHastaDescarga

/-- Art. 831 CCom: período de responsabilidad del porteador desde disposición hasta entrega. -/
def enPeriodoResponsabilidadPorteadorArt831 (aDisposicionPorteador entregadaEnLugarSenalado : Bool) : Bool :=
  aDisposicionPorteador && !entregadaEnLugarSenalado

/-- Art. 832 CCom: obligación de entrega sin demora ni entorpecimiento bajo responsabilidad. -/
def entregaSinDemoraCumplidaArt832 (entregadaSinDemoraNiEntorpecimiento : Bool) : Bool :=
  entregadaSinDemoraNiEntorpecimiento

/-- Art. 833 CCom: procedimiento ante destinatario indeterminado o negativa de recepción:
    notificación inmediata y solicitud de orden de uso de mercancía ante falta de respuesta. -/
def procedeOrdenUsoMercanciaArt833 (notificoInmediatamente sinRespuestaSolicitante : Bool) : Bool :=
  notificoInmediatamente && sinRespuestaSolicitante

/-- Art. 834 CCom: responsabilidad por retrasos debidos a falta de equipos necesarios de carga
    y descarga recae en generador o consignatario, salvo pacto en contrario. -/
def generadorResponsableFaltaEquiposArt834 (faltaronEquiposNecesarios pactoEnContrario : Bool) : Bool :=
  faltaronEquiposNecesarios && !pactoEnContrario

/-- Art. 835 CCom: exigibilidad y deducción de multa por retardo sin acreditar perjuicios, sin
    exonerar indemnización de perjuicios directos e inmediatos. -/
def multaRetardoExigibleSinPerjuiciosArt835 (multaEstipulada huboDemora : Bool) : Bool :=
  multaEstipulada && huboDemora

/-- Art. 836 CCom: determinación contractual de valores por pérdida/daño y penalidades en CTTM. -/
def valorIndemnizacionMercanciaEstipuladoArt836 (constaEnCTTM : Bool) : Bool :=
  constaEnCTTM

/-- Art. 837 CCom: cálculo del costo de demoraje en función de los días de demora o retraso. -/
def costoDemorajeArt837 (diasDemora : Dias) (tarifaDiaria : CentavosUSD) : CentavosUSD :=
  ⟨diasDemora.valor * tarifaDiaria.valor⟩

/-- Art. 838 CCom: privilegio del porteador sobre mercancías por flete, gastos y demorajes;
    cesa tras `20` días si pasan a tercer poseedor legítimo, o tras `60` días sin reclamo. -/
def diasCesePrivilegioTercerPoseedorArt838 : Dias := ⟨20⟩
def diasCesePrivilegioSinReclamoArt838 : Dias := ⟨60⟩

def privilegioPorteadorVigenteArt838
    (pasoATercerPoseedorLegitimo : Bool) (diasDesdeEntrega : Dias) : Bool :=
  if pasoATercerPoseedorLegitimo && decide (diasDesdeEntrega.valor > diasCesePrivilegioTercerPoseedorArt838.valor) then false
  else decide (diasDesdeEntrega.valor ≤ diasCesePrivilegioSinReclamoArt838.valor)

/-- Art. 839 CCom: extinción de responsabilidad por culpa del transportista: entrega conforme,
    falta de reclamo dentro de `15` días ante averías exteriores, o `3` meses sin retiro por impago. -/
def diasReclamoAveriasExteriorArt839 : Dias := ⟨15⟩
def mesesFaltaRetiroPorImpagoArt839 : Meses := ⟨3⟩

def responsabilidadTransportistaFinalizadaArt839
    (entregaConformeSinReservas : Bool)
    (hayAveriaExteriorORobo : Bool) (diasSinReclamoTrasRecepcion : Dias)
    (impagoFlete : Bool) (mesesSinRetiro : Meses) : Bool :=
  if entregaConformeSinReservas then true
  else if hayAveriaExteriorORobo && decide (diasSinReclamoTrasRecepcion.valor > diasReclamoAveriasExteriorArt839.valor) then true
  else impagoFlete && decide (mesesSinRetiro.valor ≥ mesesFaltaRetiroPorImpagoArt839.valor)

/-- Art. 840 CCom: exclusión de caducidades del Art. 839 respecto a infracciones constitutivas
    de delito, sujetas a los plazos de prescripción del COIP. -/
def aplicaExtincionArt839Art840 (constituyeInfraccionPenal : Bool) : Bool :=
  !constituyeInfraccionPenal

/-- Art. 841 CCom: requisitos para que el consignatario pueda exigir el retiro de mercaderías
    (entrega de documentos acreditativos y pago de porte, demorajes y gastos). -/
def consignatarioHabilitadoRetirarArt841
    (entregoDocumentosAcreditativos pagoPorteDemorajesYGastos : Bool) : Bool :=
  entregoDocumentosAcreditativos && pagoPorteDemorajesYGastos

-- ============================================================================
-- 4. Clasificación 100 % exhaustiva del Bloque08 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-737", categoria := .regla_determinista, resumen := "Pago de indemnización en dinero o reposición/reparación a opción del asegurador.", funcionesAsociadas := ["FormaPagoIndemnizacionArt737", "modalidadIndemnizacionValidaArt737"] }
  , { unidadId := "art-738", categoria := .regla_determinista, resumen := "Reducción por sobreseguro y devolución de prima del exceso.", funcionesAsociadas := ["primaDevolucionSobreseguroArt738"] }
  , { unidadId := "art-739", categoria := .regla_determinista, resumen := "Reparto proporcional entre coaseguradores ante liquidación forzosa con buena fe.", funcionesAsociadas := ["cuotaAsumidaPorOtrosAseguradoresArt739"] }
  , { unidadId := "art-740", categoria := .regla_determinista, resumen := "Subrogación legal del asegurador hasta el monto indemnizado pagado.", funcionesAsociadas := ["montoSubrogacionAseguradorArt740"] }
  , { unidadId := "art-741", categoria := .regla_derrotable, resumen := "Inmunidad de subrogación para dependientes, cónyuge y parientes hasta 4to/2do grado salvo dolo o seguro.", funcionesAsociadas := ["maxGradoConsanguinidadInmuneArt741", "maxGradoAfinidadInmuneArt741", "procedeSubrogacionContraCausanteArt741"] }
  , { unidadId := "art-742", categoria := .regla_derrotable, resumen := "Indemnización a prorrata en infraseguro salvo estipulación a primer riesgo.", funcionesAsociadas := ["indemnizacionInfraseguroArt742"] }
  , { unidadId := "art-743", categoria := .regla_determinista, resumen := "Retención judicial de indemnización en juicio ejecutivo sobre bien gravado.", funcionesAsociadas := ["indemnizacionRetenidaPorGravamenArt743"] }
  , { unidadId := "art-744", categoria := .regla_determinista, resumen := "Subsistencia del seguro y solidaridad de herederos en transmisión universal.", funcionesAsociadas := ["contratoSubsisteTransmisionUniversalArt744"] }
  , { unidadId := "art-745", categoria := .regla_derrotable, resumen := "Extinción automática en transmisión singular salvo interés subsistente.", funcionesAsociadas := ["contratoSubsisteTransmisionSingularArt745"] }
  , { unidadId := "art-746", categoria := .regla_determinista, resumen := "Oponibilidad al cesionario de excepciones oponibles al cedente.", funcionesAsociadas := ["excepcionOponibleACesionarioArt746"] }
  , { unidadId := "art-747", categoria := .regla_derrotable, resumen := "Prohibición de abandono de cosas aseguradas salvo acuerdo.", funcionesAsociadas := ["abandonoCosaAseguradaPermitidoArt747"] }
  , { unidadId := "art-748", categoria := .definicion, resumen := "Definición de franquicia deducible en dinero o tiempo.", funcionesAsociadas := ["aplicarFranquiciaDeducibleArt748"] }
  , { unidadId := "art-749", categoria := .regla_determinista, resumen := "Alcance material de la cobertura del seguro de incendio.", funcionesAsociadas := ["CausaDanoIncendioArt749", "danoIncendioCubiertoArt749"] }
  , { unidadId := "art-750", categoria := .regla_determinista, resumen := "Contratación de seguros adicionales ampliatorios en incendio.", funcionesAsociadas := ["ampliacionIncendioPermitidaArt750"] }
  , { unidadId := "art-751", categoria := .regla_derrotable, resumen := "Exclusión de terremotos y convulsiones naturales salvo pacto en contrario.", funcionesAsociadas := ["convulsionNaturalCubiertaIncendioArt751"] }
  , { unidadId := "art-752", categoria := .regla_determinista, resumen := "Asegurabilidad de responsabilidad contractual, extracontractual y culpa grave.", funcionesAsociadas := ["responsabilidadCivilAsegurableArt752"] }
  , { unidadId := "art-753", categoria := .regla_derrotable, resumen := "Cobertura y prorrateo de gastos de defensa civil salvo dolo o rechazo.", funcionesAsociadas := ["gastosDefensaCivilCubiertosArt753"] }
  , { unidadId := "art-754", categoria := .regla_determinista, resumen := "Nulidad relativa del seguro profesional sin habilitación legal al contratar.", funcionesAsociadas := ["seguroResponsabilidadProfesionalValidoArt754"] }
  , { unidadId := "art-755", categoria := .regla_determinista, resumen := "Terminación o suspensión por inhabilitación o suspensión profesional.", funcionesAsociadas := ["EstadoSeguroProfesionalArt755", "estadoSeguroProfesionalArt755"] }
  , { unidadId := "art-756", categoria := .regla_derrotable, resumen := "Pérdida de indemnización por transacción no autorizada salvo juramento judicial.", funcionesAsociadas := ["pierdeIndemnizacionPorArregloArt756"] }
  , { unidadId := "art-757", categoria := .regla_determinista, resumen := "Inexistencia de acción directa exclusiva del tercero perjudicado.", funcionesAsociadas := ["accionTerceroPerjudicadoProcedeArt757"] }
  , { unidadId := "art-758", categoria := .no_operativa, resumen := "Remisión asimilatoria pura de riesgos del trabajo a responsabilidad civil.", funcionesAsociadas := [] }
  , { unidadId := "art-759", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio de la póliza de seguro de transporte.", funcionesAsociadas := ["ModalidadTransporteArt759", "polizaTransporteValidaArt759"] }
  , { unidadId := "art-760", categoria := .regla_determinista, resumen := "Inicio y conclusión temporal de cobertura en seguro de transporte.", funcionesAsociadas := ["transporteEnVigenciaCoberturaArt760"] }
  , { unidadId := "art-761", categoria := .regla_determinista, resumen := "Devengamiento de la prima desde el inicio de los riesgos.", funcionesAsociadas := ["primaTransporteGanadaArt761"] }
  , { unidadId := "art-762", categoria := .regla_determinista, resumen := "Responsabilidad por culpa o dolo de encargados del transporte.", funcionesAsociadas := ["danoPorEncargadoTransporteCubiertoArt762"] }
  , { unidadId := "art-763", categoria := .regla_determinista, resumen := "Exclusión de deterioro por transcurso del tiempo y riesgos excluidos.", funcionesAsociadas := ["riesgoTransporteCubiertoArt763"] }
  , { unidadId := "art-764", categoria := .regla_determinista, resumen := "Inclusión facultativa de porcentaje adicional por lucro cesante.", funcionesAsociadas := ["montoMaximoTransporteConLucroArt764"] }
  , { unidadId := "art-765", categoria := .regla_determinista, resumen := "Legitimación del propietario, comisionista o transportista para contratar seguro.", funcionesAsociadas := ["legitimadoSeguroTransporteArt765"] }
  , { unidadId := "art-766", categoria := .no_operativa, resumen := "Remisión supletoria pura a las disposiciones sobre seguro marítimo.", funcionesAsociadas := [] }
  , { unidadId := "art-767", categoria := .definicion, resumen := "Fuentes del interés asegurable en seguros de personas.", funcionesAsociadas := ["InteresSeguroPersonasArt767", "tieneInteresSeguroPersonasArt767"] }
  , { unidadId := "art-768", categoria := .regla_determinista, resumen := "Libre estipulación del valor del interés asegurable en seguros de personas.", funcionesAsociadas := ["valorSeguroPersonasValidoArt768"] }
  , { unidadId := "art-769", categoria := .regla_determinista, resumen := "Régimen indemnizatorio de daños para amparos accesorios médicos y clínicos.", funcionesAsociadas := ["amparoAccesorioEsIndemnizatorioArt769"] }
  , { unidadId := "art-770", categoria := .definicion, resumen := "Distinción entre beneficiario a título gratuito y oneroso.", funcionesAsociadas := ["TituloBeneficiarioArt770", "clasificarTituloBeneficiarioArt770"] }
  , { unidadId := "art-771", categoria := .regla_determinista, resumen := "Derecho subsidiario de herederos del asegurado.", funcionesAsociadas := ["herederosTienenDerechoSeguroArt771"] }
  , { unidadId := "art-772", categoria := .regla_determinista, resumen := "Regla de conmoriencia entre asegurado y beneficiario según título.", funcionesAsociadas := ["DestinatarioConmorienciaArt772", "destinatarioConmorienciaSeguroArt772"] }
  , { unidadId := "art-773", categoria := .regla_determinista, resumen := "Límite del cobro del acreedor en seguro sobre vida del deudor al saldo impago.", funcionesAsociadas := ["montoAcreedorSeguroDeudorArt773"] }
  , { unidadId := "art-774", categoria := .regla_derrotable, resumen := "Carácter personalísimo de designación y límites de revocación de beneficiario oneroso.", funcionesAsociadas := ["revocacionBeneficiarioValidaArt774"] }
  , { unidadId := "art-775", categoria := .regla_determinista, resumen := "Disposición del derecho por beneficiario oneroso con consentimiento escrito.", funcionesAsociadas := ["beneficiarioPuedeDisponerDerechoArt775"] }
  , { unidadId := "art-776", categoria := .regla_determinista, resumen := "Pérdida del derecho del beneficiario autor o cómplice de muerte intencional.", funcionesAsociadas := ["beneficiarioConservaDerechoTrasMuerteArt776"] }
  , { unidadId := "art-777", categoria := .regla_determinista, resumen := "Exigencia de declaratoria de muerte presunta frente a mera desaparición.", funcionesAsociadas := ["reclamacionPorDesaparicionProcedeArt777"] }
  , { unidadId := "art-778", categoria := .regla_determinista, resumen := "Oponibilidad de cesión nominativa y cambio de beneficiario en vida.", funcionesAsociadas := ["cambioOCesionVidaOponibleArt778"] }
  , { unidadId := "art-779", categoria := .regla_derrotable, resumen := "Caducidad por falta de pago de prima superior a 30 días salvo Art. 780.", funcionesAsociadas := ["diasMoraCaducidadVidaArt779", "polizaVidaCaducadaArt779"] }
  , { unidadId := "art-780", categoria := .regla_derrotable, resumen := "Gracia de 3 meses tras 2 años pagados y regla de valor de rescate en ahorro.", funcionesAsociadas := ["aniosPagadosProteccionCaducidadArt780", "mesesGraciaPagoAtrasadoArt780", "caducidadVidaConAntiguedadArt780"] }
  , { unidadId := "art-781", categoria := .regla_determinista, resumen := "Tabla de valores garantizados a partir del segundo año de póliza.", funcionesAsociadas := ["anioInicioTablaValoresArt781", "polizaRequiereValorGarantizadoArt781"] }
  , { unidadId := "art-782", categoria := .regla_determinista, resumen := "Exclusión de suicidio limitada a los 2 primeros años de vigencia.", funcionesAsociadas := ["aniosExclusionSuicidioArt782", "suicidioExcluibleArt782"] }
  , { unidadId := "art-783", categoria := .regla_determinista, resumen := "Validez de los seguros conjuntos recíprocos.", funcionesAsociadas := ["seguroConjuntoValidoArt783"] }
  , { unidadId := "art-784", categoria := .regla_determinista, resumen := "Inoponibilidad de nulidad por error en declaración de buena fe exenta de culpa.", funcionesAsociadas := ["aseguradorPuedeAlegarNulidadErrorArt784"] }
  , { unidadId := "art-785", categoria := .regla_determinista, resumen := "Indisputabilidad del seguro de vida transcurridos 2 años en vida.", funcionesAsociadas := ["aniosIndisputabilidadVidaArt785", "seguroVidaIndisputableArt785"] }
  , { unidadId := "art-786", categoria := .regla_determinista, resumen := "Rehabilitación de póliza caducada dentro de los 5 años posteriores.", funcionesAsociadas := ["aniosPlazoRehabilitacionArt786", "rehabilitacionPolizaProcedeArt786"] }
  , { unidadId := "art-787", categoria := .regla_determinista, resumen := "Prohibición absoluta de revocación unilateral por el asegurador en vida.", funcionesAsociadas := ["aseguradorPuedeRevocarVidaArt787"] }
  , { unidadId := "art-788", categoria := .regla_derrotable, resumen := "Ajuste matemático proporcional por error en edad dentro de límites de tarifa.", funcionesAsociadas := ["ajusteSeguroPorErrorEdadArt788"] }
  , { unidadId := "art-789", categoria := .definicion, resumen := "Definición de reaseguro y retrocesión y exigencia de autorización.", funcionesAsociadas := ["esContratoReaseguroValidoArt789"] }
  , { unidadId := "art-790", categoria := .regla_derrotable, resumen := "Principio de seguir la suerte del cedente, ineficacia por mala fe y prescripción.", funcionesAsociadas := ["reaseguroSurtEfectosArt790"] }
  , { unidadId := "art-791", categoria := .regla_determinista, resumen := "Legitimación exclusiva de reasegurados en póliza de reaseguro.", funcionesAsociadas := ["legitimadoReclamarReaseguroArt791"] }
  , { unidadId := "art-792", categoria := .regla_determinista, resumen := "Carencia de acción directa del asegurado contra el reasegurador.", funcionesAsociadas := ["aseguradoTieneAccionDirectaReaseguradorArt792"] }
  , { unidadId := "art-793", categoria := .regla_determinista, resumen := "Irrelevancia de liquidación forzosa del reasegurado en el ajuste.", funcionesAsociadas := ["liquidacionReduceAjusteReaseguroArt793"] }
  , { unidadId := "art-794", categoria := .no_operativa, resumen := "Remisión supletoria pura a preceptos del contrato de seguro.", funcionesAsociadas := [] }
  , { unidadId := "art-795", categoria := .definicion, resumen := "Glosario del transporte terrestre y acreditación de origen lícito en guía.", funcionesAsociadas := ["ConceptoTransporteArt795", "guiaRemisionAcreditaOrigenLicitoArt795"] }
  , { unidadId := "art-796", categoria := .regla_determinista, resumen := "Ámbito obligatorio comercial y medidas de acción afirmativa prioritaria.", funcionesAsociadas := ["cumpleAmbitoYAtencionPrioritariaArt796"] }
  , { unidadId := "art-797", categoria := .regla_determinista, resumen := "Responsabilidad del dueño de carga por cambios condicionados a modificación.", funcionesAsociadas := ["duenoCargaResponsableCambioArt797"] }
  , { unidadId := "art-798", categoria := .regla_determinista, resumen := "Suspensión unilateral del transporte por caso fortuito o fuerza mayor.", funcionesAsociadas := ["suspensionUnilateralTransporteProcedeArt798"] }
  , { unidadId := "art-799", categoria := .regla_determinista, resumen := "Requisito previo de flota registrada con títulos habilitantes vigentes.", funcionesAsociadas := ["flotaHabilitadaParaContratoArt799"] }
  , { unidadId := "art-800", categoria := .definicion, resumen := "Definición del Contrato de Transporte Terrestre de Pasajeros (CTTP).", funcionesAsociadas := ["esContratoCTTPArt800"] }
  , { unidadId := "art-801", categoria := .regla_determinista, resumen := "Emisión de pasaje y exhibición de talón para retiro de equipaje.", funcionesAsociadas := ["puedeReclamarEquipajeConTalonArt801"] }
  , { unidadId := "art-802", categoria := .regla_determinista, resumen := "Valor probatorio y menciones obligatorias del pasaje.", funcionesAsociadas := ["DatosPasajeArt802", "pasajeValidoArt802"] }
  , { unidadId := "art-803", categoria := .regla_determinista, resumen := "Restitución de equipaje entregado sin porte y carga probatoria.", funcionesAsociadas := ["transportistaObligadoRestituirEquipajeArt803"] }
  , { unidadId := "art-804", categoria := .regla_determinista, resumen := "Exoneración por dinero, alhajas o efectos de valor no declarados.", funcionesAsociadas := ["operadorResponsableObjetosValorArt804"] }
  , { unidadId := "art-805", categoria := .regla_derrotable, resumen := "Presunción de buen estado del equipaje y causales de rechazo.", funcionesAsociadas := ["transportistaPuedeRechazarEquipajeArt805"] }
  , { unidadId := "art-806", categoria := .regla_derrotable, resumen := "Responsabilidad de seguridad de pasajero/equipaje salvo caso fortuito.", funcionesAsociadas := ["transportistaResponsablePasajeroArt806"] }
  , { unidadId := "art-807", categoria := .regla_determinista, resumen := "Plazo de 15 días para reclamo directo por pérdida o daño de equipaje.", funcionesAsociadas := ["plazoReclamoEquipajeDiasArt807", "reclamoDirectoEquipajeEnPlazoArt807"] }
  , { unidadId := "art-808", categoria := .regla_determinista, resumen := "Seguro obligatorio de responsabilidad civil para operadoras de pasajeros.", funcionesAsociadas := ["operadoraPasajerosAseguradaArt808"] }
  , { unidadId := "art-809", categoria := .definicion, resumen := "Definición del Contrato de Transporte Terrestre de Mercancías (CTTM).", funcionesAsociadas := ["esContratoCTTMArt809"] }
  , { unidadId := "art-810", categoria := .regla_determinista, resumen := "Consensualidad del CTTM con guía de remisión o carta de porte.", funcionesAsociadas := ["contratoCTTMEficazArt810"] }
  , { unidadId := "art-811", categoria := .regla_determinista, resumen := "Contenido mínimo de la guía de remisión y detalle obligatorio de carga.", funcionesAsociadas := ["DatosGuiaRemisionArt811", "guiaRemisionCompletaArt811"] }
  , { unidadId := "art-812", categoria := .regla_determinista, resumen := "Deberes del generador de embalaje, documentación y pesos autorizados.", funcionesAsociadas := ["generadorCumpleEntregaArt812"] }
  , { unidadId := "art-813", categoria := .regla_determinista, resumen := "Presunción de entrega en buen estado sin reserva o con sola guía.", funcionesAsociadas := ["presumeCargaBuenEstadoArt813"] }
  , { unidadId := "art-814", categoria := .regla_determinista, resumen := "Estipulación contractual de formas de pago y anticipos del flete.", funcionesAsociadas := ["pagoFleteAcordadoValidoArt814"] }
  , { unidadId := "art-815", categoria := .regla_determinista, resumen := "Terminación por falta de entrega de carga con pago de la mitad del flete.", funcionesAsociadas := ["porcentajeMitadFleteBpsArt815", "compensacionFaltaEntregaGeneradorArt815"] }
  , { unidadId := "art-816", categoria := .regla_determinista, resumen := "Responsabilidad del consignatario por demora en recepción de carga.", funcionesAsociadas := ["consignatarioResponsableDemoraRecepcionArt816"] }
  , { unidadId := "art-817", categoria := .regla_derrotable, resumen := "Responsabilidad del generador por falta de documentos necesarios salvo pacto.", funcionesAsociadas := ["generadorResponsableFaltaDocumentosArt817"] }
  , { unidadId := "art-818", categoria := .regla_derrotable, resumen := "Caso fortuito del generador salvo culpa, descuido o desacato del transportista.", funcionesAsociadas := ["transportistaResponsableMercanciaArt818"] }
  , { unidadId := "art-819", categoria := .regla_derrotable, resumen := "Solidaridad del generador no propietario salvo culpa exclusiva del porteador.", funcionesAsociadas := ["generadorNoPropietarioSolidarioArt819"] }
  , { unidadId := "art-820", categoria := .regla_determinista, resumen := "Límite de reclamos a mercancía detallada y calidad declarada.", funcionesAsociadas := ["reclamoMercanciaAdmisibleArt820"] }
  , { unidadId := "art-821", categoria := .regla_determinista, resumen := "Cambio de destino o consignatario en camino con nueva documentación.", funcionesAsociadas := ["cambioDestinoEnCaminoObligatorioArt821"] }
  , { unidadId := "art-822", categoria := .regla_determinista, resumen := "Mutuo acuerdo exigido cuando variación de destino altera ruta o duración.", funcionesAsociadas := ["variacionRutaMayorDuracionValidaArt822"] }
  , { unidadId := "art-823", categoria := .regla_determinista, resumen := "Imputación al generador de gastos por no recepción injustificada.", funcionesAsociadas := ["generadorAsumeGastosNoRecepcionArt823"] }
  , { unidadId := "art-824", categoria := .regla_determinista, resumen := "Obligación de pago del flete y retención en destino hasta pago total.", funcionesAsociadas := ["consignatarioPuedeRetirarMercanciaArt824"] }
  , { unidadId := "art-825", categoria := .regla_determinista, resumen := "Preferencia del propietario de mercaderías sobre el valor del vehículo.", funcionesAsociadas := ["propietarioTienePreferenciaVehiculoArt825"] }
  , { unidadId := "art-826", categoria := .regla_determinista, resumen := "Obligación de recepción, transporte y entrega conforme plazos y límites.", funcionesAsociadas := ["transportistaCumpleRecepcionYEntregaArt826"] }
  , { unidadId := "art-827", categoria := .regla_determinista, resumen := "Conducción en el primer viaje cuando no existe plazo prefijado.", funcionesAsociadas := ["cumpleConduccionSinPlazoPrefijadoArt827"] }
  , { unidadId := "art-828", categoria := .regla_derrotable, resumen := "Responsabilidad por desviación de ruta salvo caso fortuito o fuerza mayor.", funcionesAsociadas := ["porteadorResponsableDesviacionRutaArt828"] }
  , { unidadId := "art-829", categoria := .regla_determinista, resumen := "Responsabilidad del transportista por infracciones de tránsito del viaje.", funcionesAsociadas := ["transportistaResponsableInfraccionTransitoArt829"] }
  , { unidadId := "art-830", categoria := .regla_determinista, resumen := "Conservación y custodia de mercancías en carga, traslado y descarga.", funcionesAsociadas := ["transportistaCustodiaMercanciaArt830"] }
  , { unidadId := "art-831", categoria := .regla_determinista, resumen := "Inicio y terminación temporal de la responsabilidad del porteador.", funcionesAsociadas := ["enPeriodoResponsabilidadPorteadorArt831"] }
  , { unidadId := "art-832", categoria := .regla_determinista, resumen := "Entrega sin demora ni entorpecimiento al consignatario.", funcionesAsociadas := ["entregaSinDemoraCumplidaArt832"] }
  , { unidadId := "art-833", categoria := .regla_determinista, resumen := "Notificación y orden de uso ante consignatario indeterminado o renuente.", funcionesAsociadas := ["procedeOrdenUsoMercanciaArt833"] }
  , { unidadId := "art-834", categoria := .regla_derrotable, resumen := "Responsabilidad por retraso por falta de equipos de estiba salvo pacto.", funcionesAsociadas := ["generadorResponsableFaltaEquiposArt834"] }
  , { unidadId := "art-835", categoria := .regla_determinista, resumen := "Exigibilidad automática de multa por retardo sin perjuicio de daños.", funcionesAsociadas := ["multaRetardoExigibleSinPerjuiciosArt835"] }
  , { unidadId := "art-836", categoria := .regla_determinista, resumen := "Determinación en CTTM de valores de pérdida y cálculo de penalidades.", funcionesAsociadas := ["valorIndemnizacionMercanciaEstipuladoArt836"] }
  , { unidadId := "art-837", categoria := .regla_determinista, resumen := "Cálculo diario del costo de demoraje con privilegio de flete.", funcionesAsociadas := ["costoDemorajeArt837"] }
  , { unidadId := "art-838", categoria := .regla_determinista, resumen := "Privilegio del porteador y caducidad a los 20 días frente a terceros o 60 días.", funcionesAsociadas := ["diasCesePrivilegioTercerPoseedorArt838", "diasCesePrivilegioSinReclamoArt838", "privilegioPorteadorVigenteArt838"] }
  , { unidadId := "art-839", categoria := .regla_determinista, resumen := "Finalización de responsabilidad por entrega, 15 días sin reclamo o 3 meses impago.", funcionesAsociadas := ["diasReclamoAveriasExteriorArt839", "mesesFaltaRetiroPorImpagoArt839", "responsabilidadTransportistaFinalizadaArt839"] }
  , { unidadId := "art-840", categoria := .regla_determinista, resumen := "Exclusión de extinción del Art. 839 en infracciones penales sujetas al COIP.", funcionesAsociadas := ["aplicaExtincionArt839Art840"] }
  , { unidadId := "art-841", categoria := .regla_determinista, resumen := "Obligación del consignatario de entregar documentos y pagar para retirar carga.", funcionesAsociadas := ["consignatarioHabilitadoRetirarArt841"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b8_asegurador_no_revoca_seguro_vida_art787 :
    ∀ (c : Bool), aseguradorPuedeRevocarVidaArt787 c = false := by
  intro c
  rfl

theorem thm_ccom_b8_asegurado_sin_accion_directa_reasegurador_art792 :
    ∀ (r : Bool), aseguradoTieneAccionDirectaReaseguradorArt792 r = false := by
  intro r
  rfl

theorem thm_ccom_b8_liquidacion_reasegurado_no_reduce_ajuste_art793 :
    ∀ (l : Bool), liquidacionReduceAjusteReaseguroArt793 l = false := by
  intro l
  rfl

theorem thm_ccom_b8_suicidio_no_excluible_pasados_dos_anios_art782 :
    ∀ (a : Anios), a.valor > 2 → suicidioExcluibleArt782 a = false := by
  intro a ha
  unfold suicidioExcluibleArt782 aniosExclusionSuicidioArt782
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_ccom_b8_seguro_vida_indisputable_desde_dos_anios_art785 :
    ∀ (a : Anios), a.valor ≥ 2 → seguroVidaIndisputableArt785 true a = true := by
  intro a ha
  unfold seguroVidaIndisputableArt785 aniosIndisputabilidadVidaArt785
  simp only [Bool.true_and, decide_eq_true_eq]
  exact ha

theorem thm_ccom_b8_privilegio_porteador_cesa_despues_60_dias_art838 :
    ∀ (p : Bool) (d : Dias), d.valor > 60 →
      privilegioPorteadorVigenteArt838 p d = false := by
  intro p d hd
  unfold privilegioPorteadorVigenteArt838 diasCesePrivilegioSinReclamoArt838
  split
  · rfl
  · simp only [decide_eq_false_iff_not]; omega

theorem thm_ccom_b8_delito_no_extingue_responsabilidad_por_art839_art840 :
    aplicaExtincionArt839Art840 true = false := by
  rfl

theorem thm_ccom_b8_acreedor_seguro_deudor_acotado_por_saldo_art773 :
    ∀ (seguro saldo : CentavosUSD),
      (montoAcreedorSeguroDeudorArt773 seguro saldo).valor ≤ saldo.valor := by
  intro seguro saldo
  unfold montoAcreedorSeguroDeudorArt773
  exact Nat.min_le_right _ _

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    modalidadIndemnizacionValidaArt737 .dinero true = true ∧
    primaDevolucionSobreseguroArt738 ⟨1000⟩ ⟨2000⟩ ⟨1500⟩ = ⟨250⟩ ∧
    cuotaAsumidaPorOtrosAseguradoresArt739 true true ⟨400⟩ = ⟨400⟩ ∧
    montoSubrogacionAseguradorArt740 ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    procedeSubrogacionContraCausanteArt741 false false 0 0 false false = true ∧
    procedeSubrogacionContraCausanteArt741 false false 1 0 false false = false ∧
    procedeSubrogacionContraCausanteArt741 false false 3 0 false false = false ∧
    procedeSubrogacionContraCausanteArt741 false false 4 0 false false = false ∧
    procedeSubrogacionContraCausanteArt741 false false 5 0 false false = true ∧
    procedeSubrogacionContraCausanteArt741 false false 0 1 false false = false ∧
    procedeSubrogacionContraCausanteArt741 false false 0 2 false false = false ∧
    procedeSubrogacionContraCausanteArt741 false false 0 3 false false = true ∧
    indemnizacionInfraseguroArt742 ⟨400⟩ ⟨500⟩ ⟨1000⟩ false = ⟨200⟩ ∧
    indemnizacionRetenidaPorGravamenArt743 true ⟨600⟩ ⟨450⟩ = ⟨450⟩ ∧
    contratoSubsisteTransmisionUniversalArt744 true = true ∧
    contratoSubsisteTransmisionSingularArt745 true false = true ∧
    excepcionOponibleACesionarioArt746 true = true ∧
    abandonoCosaAseguradaPermitidoArt747 false = false ∧
    aplicarFranquiciaDeducibleArt748 ⟨1000⟩ ⟨150⟩ = ⟨850⟩ ∧
    danoIncendioCubiertoArt749 .rayo = true ∧
    ampliacionIncendioPermitidaArt750 true = true ∧
    convulsionNaturalCubiertaIncendioArt751 false = false ∧
    responsabilidadCivilAsegurableArt752 false ⟨500⟩ ⟨500⟩ = true ∧
    gastosDefensaCivilCubiertosArt753 false false false ⟨200⟩ ⟨1000⟩ ⟨1000⟩ = ⟨200⟩ ∧
    seguroResponsabilidadProfesionalValidoArt754 true = true ∧
    estadoSeguroProfesionalArt755 false true = .suspendidoConDevolucionPrima ∧
    pierdeIndemnizacionPorArregloArt756 true false = true ∧
    accionTerceroPerjudicadoProcedeArt757 false true = true := by
  decide

example :
    polizaTransporteValidaArt759 true true false false .terrestre = true ∧
    transporteEnVigenciaCoberturaArt760 true false false = true ∧
    primaTransporteGanadaArt761 true = true ∧
    danoPorEncargadoTransporteCubiertoArt762 true = true ∧
    riesgoTransporteCubiertoArt763 false false = true ∧
    montoMaximoTransporteConLucroArt764 ⟨1000⟩ ⟨100⟩ = ⟨1100⟩ ∧
    legitimadoSeguroTransporteArt765 true true = true ∧
    tieneInteresSeguroPersonasArt767 .propiaVida = true ∧
    valorSeguroPersonasValidoArt768 true = true ∧
    amparoAccesorioEsIndemnizatorioArt769 true = true ∧
    clasificarTituloBeneficiarioArt770 false = .gratuito ∧
    herederosTienenDerechoSeguroArt771 false true = true ∧
    destinatarioConmorienciaSeguroArt772 .oneroso = .herederosBeneficiario ∧
    montoAcreedorSeguroDeudorArt773 ⟨1000⟩ ⟨400⟩ = ⟨400⟩ ∧
    revocacionBeneficiarioValidaArt774 true .oneroso true false = false ∧
    beneficiarioPuedeDisponerDerechoArt775 false .oneroso true = true ∧
    beneficiarioConservaDerechoTrasMuerteArt776 true = false ∧
    reclamacionPorDesaparicionProcedeArt777 true = true ∧
    cambioOCesionVidaOponibleArt778 true true false = true ∧
    polizaVidaCaducadaArt779 ⟨29⟩ false = false ∧
    polizaVidaCaducadaArt779 ⟨30⟩ false = false ∧
    polizaVidaCaducadaArt779 ⟨31⟩ false = true := by
  decide

example :
    caducidadVidaConAntiguedadArt780 false false ⟨1⟩ ⟨1⟩ ⟨0⟩ ⟨0⟩ = true ∧
    caducidadVidaConAntiguedadArt780 false false ⟨2⟩ ⟨2⟩ ⟨0⟩ ⟨0⟩ = false ∧
    caducidadVidaConAntiguedadArt780 false false ⟨2⟩ ⟨3⟩ ⟨0⟩ ⟨0⟩ = false ∧
    caducidadVidaConAntiguedadArt780 false false ⟨2⟩ ⟨4⟩ ⟨0⟩ ⟨0⟩ = true ∧
    caducidadVidaConAntiguedadArt780 false false ⟨3⟩ ⟨1⟩ ⟨0⟩ ⟨0⟩ = false ∧
    polizaRequiereValorGarantizadoArt781 ⟨1⟩ = false ∧
    polizaRequiereValorGarantizadoArt781 ⟨2⟩ = true ∧
    polizaRequiereValorGarantizadoArt781 ⟨3⟩ = true ∧
    suicidioExcluibleArt782 ⟨1⟩ = true ∧
    suicidioExcluibleArt782 ⟨2⟩ = true ∧
    suicidioExcluibleArt782 ⟨3⟩ = false ∧
    seguroConjuntoValidoArt783 true = true ∧
    aseguradorPuedeAlegarNulidadErrorArt784 true = false ∧
    seguroVidaIndisputableArt785 true ⟨1⟩ = false ∧
    seguroVidaIndisputableArt785 true ⟨2⟩ = true ∧
    seguroVidaIndisputableArt785 true ⟨3⟩ = true ∧
    rehabilitacionPolizaProcedeArt786 ⟨4⟩ true = true ∧
    rehabilitacionPolizaProcedeArt786 ⟨5⟩ true = true ∧
    rehabilitacionPolizaProcedeArt786 ⟨6⟩ true = false ∧
    aseguradorPuedeRevocarVidaArt787 true = false ∧
    ajusteSeguroPorErrorEdadArt788 false ⟨1000⟩ ⟨80⟩ ⟨100⟩ = ⟨800⟩ ∧
    esContratoReaseguroValidoArt789 true = true ∧
    reaseguroSurtEfectosArt790 false true = true ∧
    legitimadoReclamarReaseguroArt791 true = true ∧
    aseguradoTieneAccionDirectaReaseguradorArt792 true = false ∧
    liquidacionReduceAjusteReaseguroArt793 true = false := by
  decide

example :
    guiaRemisionAcreditaOrigenLicitoArt795 .guiaRemisionCartaPorte true true = true ∧
    cumpleAmbitoYAtencionPrioritariaArt796 true = true ∧
    duenoCargaResponsableCambioArt797 true = true ∧
    suspensionUnilateralTransporteProcedeArt798 true = true ∧
    flotaHabilitadaParaContratoArt799 true true = true ∧
    esContratoCTTPArt800 true true = true ∧
    puedeReclamarEquipajeConTalonArt801 true = true ∧
    pasajeValidoArt802 ⟨true, true, true, true, true⟩ = true ∧
    transportistaObligadoRestituirEquipajeArt803 true = true ∧
    operadorResponsableObjetosValorArt804 false = false ∧
    transportistaPuedeRechazarEquipajeArt805 true false = true ∧
    transportistaResponsablePasajeroArt806 true false = true ∧
    reclamoDirectoEquipajeEnPlazoArt807 ⟨14⟩ = true ∧
    reclamoDirectoEquipajeEnPlazoArt807 ⟨15⟩ = true ∧
    reclamoDirectoEquipajeEnPlazoArt807 ⟨16⟩ = false ∧
    operadoraPasajerosAseguradaArt808 true = true ∧
    esContratoCTTMArt809 true true = true ∧
    contratoCTTMEficazArt810 false true = true ∧
    guiaRemisionCompletaArt811 ⟨true, true, true, true, true⟩ true = true ∧
    generadorCumpleEntregaArt812 true true true = true ∧
    presumeCargaBuenEstadoArt813 true = true ∧
    pagoFleteAcordadoValidoArt814 true = true ∧
    compensacionFaltaEntregaGeneradorArt815 ⟨10000⟩ = ⟨5000⟩ ∧
    consignatarioResponsableDemoraRecepcionArt816 true = true ∧
    generadorResponsableFaltaDocumentosArt817 true false = true ∧
    transportistaResponsableMercanciaArt818 false true false = true ∧
    generadorNoPropietarioSolidarioArt819 false = true := by
  decide

example :
    reclamoMercanciaAdmisibleArt820 true true = true ∧
    cambioDestinoEnCaminoObligatorioArt821 true true = true ∧
    variacionRutaMayorDuracionValidaArt822 true true = true ∧
    generadorAsumeGastosNoRecepcionArt823 true true true = true ∧
    consignatarioPuedeRetirarMercanciaArt824 true = true ∧
    propietarioTienePreferenciaVehiculoArt825 true = true ∧
    transportistaCumpleRecepcionYEntregaArt826 true true = true ∧
    cumpleConduccionSinPlazoPrefijadoArt827 true = true ∧
    porteadorResponsableDesviacionRutaArt828 true false = true ∧
    transportistaResponsableInfraccionTransitoArt829 true = true ∧
    transportistaCustodiaMercanciaArt830 true = true ∧
    enPeriodoResponsabilidadPorteadorArt831 true false = true ∧
    entregaSinDemoraCumplidaArt832 true = true ∧
    procedeOrdenUsoMercanciaArt833 true true = true ∧
    generadorResponsableFaltaEquiposArt834 true false = true ∧
    multaRetardoExigibleSinPerjuiciosArt835 true true = true ∧
    valorIndemnizacionMercanciaEstipuladoArt836 true = true ∧
    costoDemorajeArt837 ⟨3⟩ ⟨500⟩ = ⟨1500⟩ ∧
    privilegioPorteadorVigenteArt838 true ⟨19⟩ = true ∧
    privilegioPorteadorVigenteArt838 true ⟨20⟩ = true ∧
    privilegioPorteadorVigenteArt838 true ⟨21⟩ = false ∧
    privilegioPorteadorVigenteArt838 false ⟨59⟩ = true ∧
    privilegioPorteadorVigenteArt838 false ⟨60⟩ = true ∧
    privilegioPorteadorVigenteArt838 false ⟨61⟩ = false ∧
    responsabilidadTransportistaFinalizadaArt839 true false ⟨0⟩ false ⟨0⟩ = true ∧
    responsabilidadTransportistaFinalizadaArt839 false true ⟨14⟩ false ⟨0⟩ = false ∧
    responsabilidadTransportistaFinalizadaArt839 false true ⟨15⟩ false ⟨0⟩ = false ∧
    responsabilidadTransportistaFinalizadaArt839 false true ⟨16⟩ false ⟨0⟩ = true ∧
    responsabilidadTransportistaFinalizadaArt839 false false ⟨0⟩ true ⟨2⟩ = false ∧
    responsabilidadTransportistaFinalizadaArt839 false false ⟨0⟩ true ⟨3⟩ = true ∧
    responsabilidadTransportistaFinalizadaArt839 false false ⟨0⟩ true ⟨4⟩ = true ∧
    aplicaExtincionArt839Art840 false = true ∧
    consignatarioHabilitadoRetirarArt841 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque08
