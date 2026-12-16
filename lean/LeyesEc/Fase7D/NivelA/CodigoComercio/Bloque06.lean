import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque06

Formalización granular integral de las 105 unidades del Bloque06 del
**Código de Comercio** (`codigo-de-comercio`, Arts. 533–631):
- Libro V, Título VII, Cap. II (cont.): Distribución o concesión mercantil (información,
  abastecimiento, venta directa y por internet, garantías, remuneración, cesión, preaviso
  de 90 días, subsanación de 15 días, inversiones no amortizadas, tope de clientela de 5 años
  + 15 % laboral y prescripción de 1 año, Arts. 533–557)
- Libro V, Título VII, Cap. III: Franchising o contrato sobre franquicias (tipos, franquicia
  maestra, confidencialidad, contenido mínimo, licencias de uso, manuales operativos y fidelidad
  al modelo de negocio, Arts. 558–576)
- Libro V, Título VII, Cap. IV: Contrato de permiso de usar conocimiento o know-how (objeto,
  protección de información no divulgada, exclusiones y deberes de partes, Arts. 577–584)
- Libro V, Título VIII, Cap. I–III: Colaboración empresarial — Joint-venture (solidaridad,
  mandatario, liquidación), Consorcio mercantil (escritura pública, solidaridad, régimen
  tributario) y Asociación o cuentas de participación (límite de 1 SBU en prueba testimonial,
  Arts. 585–607-6)
- Libro V, Título IX: Créditos comerciales, crédito revolvente y cuenta corriente mercantil
  (cierre anual, denuncia con 30 días, certificación CPA como título ejecutivo, envío en 15 días,
  oposición en 10 días y caducidad de 1 año para errores, Arts. 608–622)
- Libro V, Título X, Cap. I: Prendas y prenda comercial ordinaria (escritura con reconocimiento de
  firmas, endoso/inscripción/entrega de títulos, privilegio, duplicados y parcialidades,
  Arts. 623–631).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-533", "art-534", "art-535", "art-536", "art-537", "art-538", "art-539", "art-540"
  , "art-541", "art-542", "art-543", "art-544", "art-545", "art-546", "art-547", "art-548"
  , "art-549", "art-550", "art-551", "art-552", "art-553", "art-554", "art-555", "art-556"
  , "art-557", "art-558", "art-559", "art-560", "art-561", "art-562", "art-563", "art-564"
  , "art-565", "art-566", "art-567", "art-568", "art-569", "art-570", "art-571", "art-572"
  , "art-573", "art-574", "art-575", "art-576", "art-577", "art-578", "art-579", "art-580"
  , "art-581", "art-582", "art-583", "art-584", "art-585", "art-586", "art-587", "art-588"
  , "art-589", "art-590", "art-591", "art-592", "art-593", "art-594", "art-595", "art-596"
  , "art-597", "art-598", "art-599", "art-600", "art-601", "art-602", "art-603", "art-604"
  , "art-605", "art-606", "art-607", "art-607-1", "art-607-2", "art-607-3", "art-607-4"
  , "art-607-5", "art-607-6", "art-608", "art-609", "art-610", "art-611", "art-612", "art-613"
  , "art-614", "art-615", "art-616", "art-617", "art-618", "art-619", "art-620", "art-621"
  , "art-622", "art-623", "art-624", "art-625", "art-626", "art-627", "art-628", "art-629"
  , "art-630", "art-631"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ParteFranquiciaArt558 where
  | franquicianteOtorgante
  | franquiciadoTomador
  deriving DecidableEq, Repr, BEq

inductive ModalidadFranquiciaArt559 where
  | productoFabricacionYComercializacion
  | productoSoloComercializacion
  | servicioBajoNombreYPracticas
  | unidadCompletaExplotacion
  deriving DecidableEq, Repr, BEq

inductive AmbitoKnowHowArt578 where
  | fabricacionProducto
  | procedimientoServicioOAtencion
  | solucionTecnicoEmpresarial
  | infoComplementariaDePatente
  | invencionPatentableNoPatentada
  deriving DecidableEq, Repr, BEq

inductive NaturalezaJointVentureArt585 where
  | asociativoTiempoDeterminadoConParticipacion
  | sociedadPersoneriaPropia
  deriving DecidableEq, Repr, BEq

inductive PosicionCuentaCorrienteArt614 where
  | indeterminadaAntesDeLiquidacion
  | acreedorPorSaldo
  | deudorPorSaldo
  | saldoEquilibradoCero
  deriving DecidableEq, Repr, BEq

inductive CausalFinCuentaCorrienteArt616 where
  | vencimientoPlazoEstipulado
  | consentimientoPartes
  | quiebraDeCualquiera
  | denunciaUnilateralSinPlazoCon30Dias
  deriving DecidableEq, Repr, BEq

inductive ClasePrendaArt623 where
  | prendaComercialOrdinaria
  | prendaAgricolaEIndustrial
  deriving DecidableEq, Repr, BEq

inductive TipoTituloPrendaArt625 where
  | efectoALaOrden
  | tituloNominativoAccion
  | tituloAlPortador
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 533–631)
-- ============================================================================

/-- Art. 533 CCom: obligación del proveedor de suministrar información comercial y técnica precisa. -/
def proveedorCumpleInfoArt533 (suministroInfoComercialYTecnicaPrecisa : Bool) : Bool :=
  suministroInfoComercialYTecnicaPrecisa

/-- Art. 534 CCom: obligación recíproca de comunicar con la mayor antelación hechos sustanciales
    de abastecimiento/daños/variaciones y de imagen/propiedad intelectual. -/
def cumpleDeberAvisoAnticipadoArt534
    (proveedorComunicoHechosSustanciales distribuidorComunicoAfectacionPI : Bool) : Bool :=
  proveedorComunicoHechosSustanciales && distribuidorComunicoAfectacionPI

/-- Art. 536 CCom: prohibición de imponer lotes no requeridos o volúmenes superiores a la demanda real. -/
def imposicionAbastecimientoPermitidaArt536
    (productosNoRequeridos desbordaDemandaReal : Bool) : Bool :=
  !productosNoRequeridos && !desbordaDemandaReal

/-- Art. 537 CCom: en régimen estimatorio o recompra, plazo de devolución adaptado a caducidad
    comercial o técnica del producto suministrado. -/
def plazoDevolucionEstimatoriaValidoArt537 (plazoDevolucionDias caducidadProductoDias : Dias) : Bool :=
  decide (plazoDevolucionDias.valor ≤ caducidadProductoDias.valor)

/-- Art. 538 CCom: facultad de venta directa del proveedor salvo pacto en contrario; prohibición
    de impedir venta por internet salvo salud pública, seguridad de consumidores o prohibición legal. -/
def ventaDirectaProveedorPermitidaArt538 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

def prohibicionVentaInternetValidaArt538
    (saludPublica seguridadConsumidores prohibicionLegal : Bool) : Bool :=
  saludPublica || seguridadConsumidores || prohibicionLegal

/-- Art. 539 CCom: autorización expresa del proveedor/fabricante para trasladar garantías de fábrica. -/
def trasladoGarantiaFabricaValidoArt539 (autorizacionExpresaProveedor : Bool) : Bool :=
  autorizacionExpresaProveedor

/-- Art. 541 CCom: detalle contractual de remuneración o remisión expresa a comunicaciones posteriores. -/
def remuneracionPorComunicacionPosteriorValidaArt541
    (constaExpresamenteEnContrato : Bool) : Bool :=
  constaExpresamenteEnContrato

/-- Art. 542 CCom: falta de determinación conlleva terminación, pero subsistiendo obligación del
    proveedor de viabilizar ventas concretadas y pagar comisión aceptable. -/
def debeViabilizarYComisionarVentasArt542
    (remuneracionDeterminadaEnContrato distribuidorConcretoVentas : Bool) : Bool :=
  !remuneracionDeterminadaEnContrato && distribuidorConcretoVentas

/-- Art. 543 CCom: descuentos y bonificaciones previos, en factura y respetando Control del Poder
    de Mercado. -/
def descuentoDistribucionValidoArt543
    (previoAAplicacion constaEnFactura respetaControlPoderMercado : Bool) : Bool :=
  previoAAplicacion && constaEnFactura && respetaControlPoderMercado

/-- Art. 544 CCom: cesión total o parcial requiere consentimiento de proveedor y distribuidor. -/
def cesionContratoDistribucionValidaArt544
    (consentimientoProveedor consentimientoDistribuidor : Bool) : Bool :=
  consentimientoProveedor && consentimientoDistribuidor

/-- Art. 545 CCom: prohibición contractual de cesión convierte cualquier cambio en la persona del
    distribuidor en incumplimiento. -/
def cambioPersonaDistribuidorEsIncumplimientoArt545
    (cesionProhibidaPorProveedor cambioPersonaDistribuidor : Bool) : Bool :=
  cesionProhibidaPorProveedor && cambioPersonaDistribuidor

/-- Art. 546 CCom: prohibición de subcontratar la distribución salvo disposición contractual contraria. -/
def subcontratacionDistribucionPermitidaArt546 (disposicionContractualAutoriza : Bool) : Bool :=
  disposicionContractualAutoriza

/-- Art. 547 CCom: contrato sin duración determinada se presume indefinido y requiere preaviso de
    `90` días para terminación unilateral. -/
def plazoPreavisoDistribucionDiasArt547 : Dias := ⟨90⟩

def preavisoDistribucionValidoArt547 (esTiempoIndefinido diasPreaviso : Dias) (indefinido : Bool) : Bool :=
  let _ := esTiempoIndefinido
  !indefinido || decide (diasPreaviso.valor ≥ plazoPreavisoDistribucionDiasArt547.valor)

/-- Art. 548 CCom: actos y contratos durante el período de preaviso de `90` días deben consultarse
    previamente al proveedor salvo pacto en contrario. -/
def plazoConsultaPreviaTerminacionDiasArt548 : Dias := ⟨90⟩

def actoDurantePreavisoValidoArt548
    (diasDesdeAviso consultaPreviaProveedor pactoEnContrario : Bool) (diasRestantes : Dias) : Bool :=
  let _ := diasDesdeAviso
  if pactoEnContrario then true
  else if diasRestantes.valor ≤ plazoConsultaPreviaTerminacionDiasArt548.valor then consultaPreviaProveedor
  else true

/-- Art. 549 CCom: contrato a plazo fijo continúa ejecutándose tras vencimiento por ambas partes se
    transforma en contrato de duración indefinida. -/
def contratoTransformadoEnIndefinidoArt549
    (plazoInicialVencido continuaEjecucionPorAmbasPartes : Bool) : Bool :=
  plazoInicialVencido && continuaEjecucionPorAmbasPartes

/-- Art. 550 CCom: resolución inmediata sin preaviso por incumplimiento grave o reiterado no
    subsanado en el plazo contractual o en `15` días supletorios. -/
def plazoSubsanacionSupletorioDiasArt550 : Dias := ⟨15⟩

def resolucionSinPreavisoProcedenteArt550
    (incumplimientoGraveOReiterado diasTranscurridosDesdeRequerimiento : Dias)
    (graveOReiterado subsanadoFehacientemente : Bool) : Bool :=
  let _ := incumplimientoGraveOReiterado
  graveOReiterado && !subsanadoFehacientemente &&
  decide (diasTranscurridosDesdeRequerimiento.valor > plazoSubsanacionSupletorioDiasArt550.valor)

/-- Art. 551 CCom: indemnización por terminación anticipada injustificada en contrato a plazo fijo
    comprende inversiones no amortizadas más daño laboral del rubro. -/
def indemnizacionTerminacionAnticipadaFijaArt551
    (injustificada : Bool) (inversionesNoAmortizadas danosLaboralesRubro : CentavosUSD) :
    CentavosUSD :=
  if injustificada then ⟨inversionesNoAmortizadas.valor + danosLaboralesRubro.valor⟩
  else ⟨0⟩

/-- Art. 552 CCom: en terminación indefinida sin preaviso ni plazo razonable de amortización, cubre
    inversiones no amortizadas, negocios concretados y en negociación perfeccionados dentro de `30` días. -/
def plazoPerfeccionamientoNegociacionDiasArt552 : Dias := ⟨30⟩

def negocioEnNegociacionIndemnizableArt552
    (diasDesdeAvisoTerminacion : Dias) : Bool :=
  decide (diasDesdeAvisoTerminacion.valor ≤ plazoPerfeccionamientoNegociacionDiasArt552.valor)

/-- Art. 553 CCom: inversiones no amortizadas indemnizables excluyen las genéricas y las ya
    amortizadas o que debieron estarlo conforme a escalas fiscales vigentes. -/
def inversionEsIndemnizableArt553
    (instruidaConConocimientoPrincipal sinUsoAlternativoOReventaSinGravePerdida
      yaAmortizadaSegunEscalaFiscal inversionGenerica : Bool) : Bool :=
  instruidaConConocimientoPrincipal && sinUsoAlternativoOReventaSinGravePerdida &&
  !yaAmortizadaSegunEscalaFiscal && !inversionGenerica

/-- Art. 554 CCom: salvo pacto en contrario, no existe obligación de indemnizar por clientela. -/
def indemnizacionClientelaObligatoriaArt554 (pactoExpresoClientela : Bool) : Bool :=
  pactoExpresoClientela

/-- Art. 555 CCom: tope de indemnización por clientela equivalente al promedio anual de utilidades
    antes de impuestos más `15 %` (`1500` bps) de trabajadores en últimos `5` años (o duración menor),
    multiplicado por los años de duración. -/
def aniosCalculoClientelaMaxArt555 : Anios := ⟨5⟩
def bpsParticipacionTrabajadoresArt555 : PuntosBase := ⟨1500⟩

def aniosComputablesClientelaArt555 (aniosDuracion : Anios) : Anios :=
  ⟨Nat.min aniosDuracion.valor aniosCalculoClientelaMaxArt555.valor⟩

def topeIndemnizacionClientelaCentavosArt555
    (promedioAnualUtilidadCentavos : CentavosUSD) (aniosDuracion : Anios) : CentavosUSD :=
  let recargoTrabajadores := aplicarPuntosBase promedioAnualUtilidadCentavos.valor bpsParticipacionTrabajadoresArt555
  let baseAnual := promedioAnualUtilidadCentavos.valor + recargoTrabajadores
  ⟨baseAnual * aniosDuracion.valor⟩

/-- Art. 556 CCom: prescripción de `1` año para reclamar indemnización por clientela desde la
    terminación del contrato. -/
def prescripcionIndemnizacionClientelaAniosArt556 : Anios := ⟨1⟩

def accionClientelaPrescritaArt556 (aniosDesdeTerminacion : Anios) : Bool :=
  decide (aniosDesdeTerminacion.valor ≥ prescripcionIndemnizacionClientelaAniosArt556.valor)

/-- Art. 557 CCom: exclusión de indemnizaciones cuando el principal termina por incumplimiento grave
    o cuando existió cesión consentida a un tercero. -/
def procedeIndemnizacionDistribucionArt557
    (incumplimientoGraveOtraParte cesionConsentidaATercero : Bool) : Bool :=
  !incumplimientoGraveOtraParte && !cesionConsentidaATercero

/-- Art. 560 CCom: franquicia maestra habilita al franquiciado principal a celebrar acuerdos de
    subfranquicia con terceros en un mercado determinado. -/
def esFranquiciaMaestraValidaArt560
    (autorizaConcluirConTerceros apruebaTerminosPartes : Bool) : Bool :=
  autorizaConcluirConTerceros && apruebaTerminosPartes

/-- Art. 561 CCom: contrato escrito de franquicia y confidencialidad de sus términos salvo
    requerimiento de autoridades en cumplimiento de sus fines o procesos judiciales/arbitrales. -/
def divulgacionTerminosFranquiciaPermitidaArt561
    (requerimientoAutoridadCompetente procesoJudicialOArbitral : Bool) : Bool :=
  requerimientoAutoridadCompetente || procesoJudicialOArbitral

/-- Art. 562 CCom: determinación de la retribución económica al franquiciante como elemento esencial. -/
def franquiciaTieneElementoEsencialRetribucionArt562
    (retribucionEconomicaDeterminada : Bool) : Bool :=
  retribucionEconomicaDeterminada

/-- Art. 563 CCom: contenido mínimo obligatorio del contrato de franquicia (a–j) y nulidad de
    cláusulas restrictivas de la competencia de manera injustificada. -/
def contratoFranquiciaValidoArt563
    (contenidoMinimoCompletoAJ restringeCompetenciaInjustificadamente : Bool) : Bool :=
  contenidoMinimoCompletoAJ && !restringeCompetenciaInjustificadamente

/-- Art. 564 CCom: remisión supletoria a distribución en plazos y extinción salvo regulación pactada. -/
def aplicaReglasDistribucionEnFranquiciaArt564 (reguladoPorLasPartes : Bool) : Bool :=
  !reguladoPorLasPartes

/-- Art. 565 CCom: deber implícito de confidencialidad precontractual, contractual y postcontractual. -/
def deberConfidencialidadFranquiciaVigenteArt565 (enEtapaPreContractualOContratoOFin : Bool) : Bool :=
  enEtapaPreContractualOContratoOFin

/-- Art. 566 CCom: autorización de signos/marco de relaciones salvo pacto y nulidad de controles
    anticompetitivos injustificados. -/
def controlFranquiciaValidoArt566
    (autorizadoONecesario restringeCompetenciaInjustificadamente : Bool) : Bool :=
  autorizadoONecesario && !restringeCompetenciaInjustificadamente

/-- Art. 567 CCom: requisitos operativos de uniformidad, saber hacer propio/sustancial/singular,
    no competencia lícita y asistencia continua. -/
def contenidoOperativoFranquiciaValidoArt567
    (saberHacerPropioSustancialYSingular respetaControlPoderMercado : Bool) : Bool :=
  saberHacerPropioSustancialYSingular && respetaControlPoderMercado

/-- Art. 568 CCom: inclusión obligatoria de licencia de uso en los supuestos de rótulo, presentación
    uniforme y comunicación de saber hacer. -/
def incluyeLicenciaUsoFranquiciaArt568 (comprendeRotuloUniformidadOSaberHacer : Bool) : Bool :=
  comprendeRotuloUniformidadOSaberHacer

/-- Art. 569 CCom: derechos exigibles del franquiciante (explotación según método, pago, supervisión
    e indemnización por mal uso). -/
def derechoFranquicianteExigibleArt569
    (incumpleMetodosRetribucionOCorrecciones : Bool) : Bool :=
  incumpleMetodosRetribucionOCorrecciones

/-- Art. 570 CCom: obligación del franquiciante de transmitir claramente aspectos principales de
    implementación. -/
def franquicianteCumpleTransmisionArt570 (transmitioConClaridadAspectosPrincipales : Bool) : Bool :=
  transmitioConClaridadAspectosPrincipales

/-- Art. 571 CCom: deberes del franquiciado (métodos, materias primas, secreto, imagen, publicidad,
    fidelidad e indemnización). -/
def franquiciadoCumpleObligacionesArt571
    (cumpleMetodosYCalidad guardaSecreto mantieneImagenYFidelidad atiendeCorrecciones : Bool) : Bool :=
  cumpleMetodosYCalidad && guardaSecreto && mantieneImagenYFidelidad && atiendeCorrecciones

/-- Art. 572 CCom: derechos correlativos del franquiciado (conocimiento, asistencia, suministro
    periódico y cumplimiento general). -/
def derechosFranquiciadoRespetadosArt572
    (recibeConocimientoYAsistencia suministroEnPlazo cumpleCompromisos : Bool) : Bool :=
  recibeConocimientoYAsistencia && suministroEnPlazo && cumpleCompromisos

/-- Art. 574 CCom: obligación de entregar manuales operativos cuando se pacta asistencia inicial
    o durante el contrato. -/
def debeEntregarManualesOperativosArt574 (contratoPreveAsistencia : Bool) : Bool :=
  contratoPreveAsistencia

/-- Art. 575 CCom: prohibición al franquiciado de modificar el modelo de negocio sin autorización
    expresa y por escrito del franquiciante. -/
def modificacionModeloFranquiciaPermitidaArt575
    (autorizacionExpresaPorEscritoFranquiciante : Bool) : Bool :=
  autorizacionExpresaPorEscritoFranquiciante

/-- Art. 577 CCom: requisitos acumulativos del objeto del contrato de licencia de know-how. -/
def esKnowHowLicenciableArt577
    (noPatentado indoleIndustrial confidencialNoDivulgado individualizado valorPatrimonial : Bool) : Bool :=
  noPatentado && indoleIndustrial && confidencialNoDivulgado && individualizado && valorPatrimonial

/-- Art. 579 CCom: información no divulgada protegible exige soporte documental, electrónico o
    análogo y adquisición conforme a usos comerciales honestos. -/
def informacionNoDivulgadaProtegibleArt579
    (constaEnSoporteDocumentalOElectronico controladaLegitimamente : Bool) : Bool :=
  constaEnSoporteDocumentalOElectronico && controladaLegitimamente

/-- Art. 580 CCom: causales de exclusión de protección del know-how (dominio público, evidente
    para técnico versado o divulgación por ley/orden judicial). -/
def informacionExcluidaProteccionKnowHowArt580
    (dominioPublico evidenteParaTecnicoVersado divulgacionLegalUOrdenJudicial : Bool) : Bool :=
  dominioPublico || evidenteParaTecnicoVersado || divulgacionLegalUOrdenJudicial

/-- Art. 581 CCom: prohibición de divulgación por licenciatario salvo pacto en contrario. -/
def licenciatarioPuedeDivulgarKnowHowArt581 (pactoEnContrarioConTitular : Bool) : Bool :=
  pactoEnContrarioConTitular

/-- Art. 582 CCom: responsabilidad por uso, adquisición o divulgación sin autorización y por
    beneficio económico obtenido de tales prácticas deshonestas. -/
def responsableApropiacionIndebidaKnowHowArt582
    (usoAdquisicionODivulgacionSinAutorizacion obtuvoBeneficioEconomicoDeEllo : Bool) : Bool :=
  usoAdquisicionODivulgacionSinAutorizacion || obtuvoBeneficioEconomicoDeEllo

/-- Art. 583 CCom: obligaciones del licenciante (conocimiento, documentación, capacitación, medios
    y deber correlativo de no divulgar). -/
def licencianteCumpleObligacionesKnowHowArt583
    (entregoConocimientoYDoc dioAsistenciaYMedios mantieneNoDivulgacion : Bool) : Bool :=
  entregoConocimientoYDoc && dioAsistenciaYMedios && mantieneNoDivulgacion

/-- Art. 584 CCom: obligaciones del licenciatario (calidad, reserva, no sublicenciar/ceder sin
    permiso, regalías y abstención/restitución al finalizar). -/
def licenciatarioCumpleObligacionesKnowHowArt584
    (cumpleCalidad mantieneReservaYNoCede pagaRegalias restituyeYSeAbstieneAlFin : Bool) : Bool :=
  cumpleCalidad && mantieneReservaYNoCede && pagaRegalias && restituyeYSeAbstieneAlFin

/-- Art. 586 CCom: terminación de joint-venture exige notificar a quienes tengan obligaciones o
    créditos pendientes. -/
def terminacionJointVentureNotificadaArt586
    (existenObligacionesOCreditosPendientes notificoAInteresados : Bool) : Bool :=
  !existenObligacionesOCreditosPendientes || notificoAInteresados

/-- Art. 587 CCom: forma escrita y contenido obligatorio del contrato de joint-venture. -/
def contratoJointVentureValidoArt587
    (porEscrito fijaControlDireccionRepresentacion fijarRegimenResponsabilidadYPlazoYObjeto : Bool) : Bool :=
  porEscrito && fijaControlDireccionRepresentacion && fijarRegimenResponsabilidadYPlazoYObjeto

/-- Art. 588 CCom: solidaridad pasiva y co-acreeduría solidaria frente a terceros salvo aviso
    contractual expreso diferente. -/
def responsabilidadSolidariaJointVentureArt588
    (dioAConocerFormaDiferenteATerceros : Bool) : Bool :=
  !dioAConocerFormaDiferenteATerceros

/-- Art. 589 CCom: compensación entre partícipes en proporción al capital invertido cuando el
    contrato no fija otra regla. -/
def compensacionParticipeJVCentavosArt589
    (montoTotalCentavos aporteParticipe inversionTotal : Nat) : CentavosUSD :=
  if inversionTotal == 0 then ⟨0⟩
  else ⟨(montoTotalCentavos * aporteParticipe) / inversionTotal⟩

/-- Art. 590 CCom: facultad de co-asociados de solicitar retiro del partícipe incumplidor salvo
    pacto en contrario. -/
def procedeRetiroPorIncumplimientoJVArt590
    (incumplioCompromisos pactoEnContrario : Bool) : Bool :=
  incumplioCompromisos && !pactoEnContrario

/-- Art. 591 CCom: calificación legal del joint-venture como contrato de tracto sucesivo. -/
def esTractoSucesivoJVArt591 (esJointVenture : Bool) : Bool :=
  esJointVenture

/-- Art. 592 CCom: apoderado especial del joint-venture designado por escritura pública registrada. -/
def poderAdministradorJVValidoArt592
    (escrituraPublica debidamenteRegistrada : Bool) : Bool :=
  escrituraPublica && debidamenteRegistrada

/-- Art. 593 CCom: actos del mandatario obligan a todos los partícipes dentro de los términos del poder. -/
def actoMandatarioObligaParticipesJVArt593 (dentroTerminosPoderConferido : Bool) : Bool :=
  dentroTerminosPoderConferido

/-- Art. 594 CCom: decisiones de órganos colectivos del joint-venture no eliminan la responsabilidad
    de los partícipes. -/
def decisionOrganoEliminaResponsabilidadJVArt594 (esDecisionOrganoColectivo : Bool) : Bool :=
  !esDecisionOrganoColectivo

/-- Art. 595 CCom: ante falta de mandatario, actuación conjunta obligatoria; protección al tercero
    que tuvo motivos razonables para creer en el facultamiento. -/
def actuacionSinMandatarioJVValidaArt595
    (actuanTodosEnConjunto terceroConMotivosCreerFacultamiento : Bool) : Bool :=
  actuanTodosEnConjunto || terceroConMotivosCreerFacultamiento

/-- Art. 596 CCom: actuación dolosa del mandatario obliga a los co-asociados salvo extralimitación
    del mandato conferido. -/
def mandatarioDolosoObligaCoasociadosArt596 (extralimitoMandatoConferido : Bool) : Bool :=
  !extralimitoMandatoConferido

/-- Art. 597 CCom: designación facultativa de liquidador entre partícipes, tercero o mismo mandatario. -/
def liquidadorJVValidoArt597 (esParticipeOTerceroOMandatario : Bool) : Bool :=
  esParticipeOTerceroOMandatario

/-- Art. 598 CCom: terminación con misma formalidad constitutiva e instrumento privado con detalle
    minucioso de obligaciones y créditos pendientes. -/
def terminacionFormalJVValidaArt598
    (mismaFormalidadQueConstitucion detallaObligacionesYCreditosPendientes : Bool) : Bool :=
  mismaFormalidadQueConstitucion && detallaObligacionesYCreditosPendientes

/-- Art. 599 CCom: responsabilidad solidaria tras terminación respecto de contratos pendientes de
    ejecución. -/
def respondeSolidarioContratosPendientesJVArt599 (contratoPendienteDeEjecucion : Bool) : Bool :=
  contratoPendienteDeEjecucion

/-- Art. 600 CCom: prohibición de repartir saldo remanente antes de pagar deudas y recolectar créditos. -/
def procedeRepartoSaldoJVArt600 (deudasPagadas creditosRecolectados : Bool) : Bool :=
  deudasPagadas && creditosRecolectados

/-- Art. 601 CCom: consorcio constituido por dos o más personas o empresas para participar de
    manera unívoca en concurso, proyecto o contrato. -/
def consorcioPluralValidoArt601 (numIntegrantes : Nat) (objetoUnicoOPlural : Bool) : Bool :=
  decide (numIntegrantes ≥ 2) && objetoUnicoOPlural

/-- Art. 602 CCom: subsistencia de obligación individual y solidaria al presentar oferta o suscribir
    contrato a nombre del consorcio. -/
def consorcioObligaSolidariamenteArt602 (ofertaOContratoConsorcial : Bool) : Bool :=
  ofertaOContratoConsorcial

/-- Art. 603 CCom: solidaridad por obligaciones y daños; reembolso interno según pacto o reglas de
    codeudor solidario del Código Civil. -/
def aplicaReglaCodeudorSolidarioCCArt603 (pactoInternoAlcancesResponsabilidad : Bool) : Bool :=
  !pactoInternoAlcancesResponsabilidad

/-- Art. 604 CCom: escritura pública y declaración expresa de responsabilidad solidaria como
    requisitos esenciales del acuerdo consorcial. -/
def escrituraConsorcioValidaArt604
    (escrituraPublica declaraResponsabilidadSolidaria : Bool) : Bool :=
  escrituraPublica && declaraResponsabilidadSolidaria

/-- Art. 605 CCom: el consorcio carece de personería jurídica, pero recibe trato tributario de
    sociedad bajo LRTI. -/
def consorcioTienePersoneriaJuridicaArt605 : Bool := false

def tratoTributarioSociedadConsorcioArt605 (esConsorcioMercantil : Bool) : Bool :=
  esConsorcioMercantil && !consorcioTienePersoneriaJuridicaArt605

/-- Art. 606 CCom: responsabilidad de todos los consorciados por compromisos del administrador con
    poder general aun sin haber participado en su otorgamiento. -/
def miembroRespondePorAdminConsorcioArt606
    (adminDesignadoPorPoderGeneral participoEnOtorgamiento : Bool) : Bool :=
  let _ := participoEnOtorgamiento
  adminDesignadoPorPoderGeneral

/-- Art. 607 CCom: cualquier miembro del consorcio obliga al resto con su sola actuación a nombre
    del consorcio. -/
def actuacionUnilateralConsorciadoObligaArt607 (actuaANombreDelConsorcio : Bool) : Bool :=
  actuaANombreDelConsorcio

/-- Art. 607-1 CCom: asociación en participación válida tanto en comercio general como en operaciones
    mercantiles hechas por no comerciantes. -/
def esAsociacionEnParticipacionValidaArt607_1
    (daParticipacionUtilidadesOPerdidas operacionMercantil : Bool) : Bool :=
  daParticipacionUtilidadesOPerdidas && operacionMercantil

/-- Art. 607-2 CCom: terceros carecen de acción directa contra participantes que no contrataron
    con ellos. -/
def terceroTieneAccionContraParticipanteOcultoArt607_2 (contratoConEseParticipante : Bool) : Bool :=
  contratoConEseParticipante

/-- Art. 607-3 CCom: participantes no adquieren derecho de propiedad sobre bienes aportados; solo
    derecho a cuentas de fondos, pérdidas y ganancias. -/
def participanteTienePropiedadBienesAportadosArt607_3 (esAsociacionEnParticipacion : Bool) : Bool :=
  !esAsociacionEnParticipacion

/-- Art. 607-4 CCom: en quiebra, participante figura en el pasivo únicamente por el excedente de
    fondos aportados sobre su cuota de pérdidas. -/
def creditoPasivoQuiebraParticipanteCentavosArt607_4
    (fondosAportadosCentavos cuotaPerdidasCentavos : CentavosUSD) : CentavosUSD :=
  if fondosAportadosCentavos.valor > cuotaPerdidasCentavos.valor then
    ⟨fondosAportadosCentavos.valor - cuotaPerdidasCentavos.valor⟩
  else ⟨0⟩

/-- Art. 607-5 CCom: liquidación anual de utilidades; responsabilidad del empleado partícipe limitada
    como tope al monto de sus utilidades anuales. -/
def topeResponsabilidadEmpleadoParticipacionCentavosArt607_5
    (utilidadesAnualesCentavos perdidaReclamadaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min utilidadesAnualesCentavos.valor perdidaReclamadaCentavos.valor⟩

/-- Art. 607-6 CCom: exención de solemnidades societarias; inadmisibilidad de prueba testimonial
    para negocios que pasen de `1` SBU sin principio de prueba por escrito. -/
def limitePruebaTestimonialSBUArt607_6 : SBU := ⟨1⟩

def pruebaTestimonialAdmisibleCuentasPartArt607_6
    (montoNegocioSBU : SBU) (tienePrincipioPruebaEscrito : Bool) : Bool :=
  decide (montoNegocioSBU.cantidad ≤ limitePruebaTestimonialSBUArt607_6.cantidad) ||
  tienePrincipioPruebaEscrito

/-- Art. 608 CCom: caracterización del crédito comercial (corto plazo, bienes/servicios del giro
    típico, excluido el sistema financiero). -/
def esCreditoComercialArt608
    (cortoPlazo bienOServicioGiroTipico operacionSistemaFinanciero : Bool) : Bool :=
  cortoPlazo && bienOServicioGiroTipico && !operacionSistemaFinanciero

/-- Art. 610 CCom: saldo neto exigible por compensación ante vencimiento anticipado en crédito
    revolvente. -/
def saldoNetoExigibleRevolventeCentavosArt610
    (creditosLiquidadosCentavos debitosLiquidadosCentavos : CentavosUSD) : CentavosUSD :=
  if creditosLiquidadosCentavos.valor ≥ debitosLiquidadosCentavos.valor then
    ⟨creditosLiquidadosCentavos.valor - debitosLiquidadosCentavos.valor⟩
  else
    ⟨debitosLiquidadosCentavos.valor - creditosLiquidadosCentavos.valor⟩

/-- Art. 611 CCom: inexigibilidad de partidas aisladas antes del cierre de la cuenta corriente mercantil. -/
def partidaIndividualExigibleAntesCierreArt611 (cuentaCorrienteCerrada : Bool) : Bool :=
  cuentaCorrienteCerrada

/-- Art. 612 CCom: cálculo del saldo por compensación entre débito y crédito de remesas acreditadas. -/
def saldoCuentaCorrienteCentavosArt612 (creditoTotalCentavos debitoTotalCentavos : CentavosUSD) : CentavosUSD :=
  if creditoTotalCentavos.valor ≥ debitoTotalCentavos.valor then
    ⟨creditoTotalCentavos.valor - debitoTotalCentavos.valor⟩
  else
    ⟨debitoTotalCentavos.valor - creditoTotalCentavos.valor⟩

/-- Art. 613 CCom: carácter mercantil cuando al menos uno de los contratantes es comerciante o empresario. -/
def cuentaCorrienteEsMercantilArt613
    (parteAComerciante parteBComerciante : Bool) : Bool :=
  parteAComerciante || parteBComerciante

/-- Art. 614 CCom: determinación de la posición de acreedor o deudor únicamente tras la liquidación. -/
def determinarPosicionLiquidacionArt614
    (liquidada : Bool) (remesasFavorA remesasFavorB : CentavosUSD) : PosicionCuentaCorrienteArt614 :=
  if !liquidada then .indeterminadaAntesDeLiquidacion
  else if remesasFavorA.valor > remesasFavorB.valor then .acreedorPorSaldo
  else if remesasFavorB.valor > remesasFavorA.valor then .deudorPorSaldo
  else .saldoEquilibradoCero

/-- Art. 615 CCom: admisión de obligaciones anteriores produce novación salvo reserva formal expresa. -/
def admisionProduceNovacionArt615 (reservaFormalExpresa : Bool) : Bool :=
  !reservaFormalExpresa

/-- Art. 616 CCom: causales de terminación y preaviso mínimo de `30` días cuando no hay plazo estipulado. -/
def preavisoTerminacionCuentaDiasArt616 : Dias := ⟨30⟩

def terminacionCuentaCorrienteValidaArt616
    (causal : CausalFinCuentaCorrienteArt616) (diasPreaviso : Dias) : Bool :=
  match causal with
  | .denunciaUnilateralSinPlazoCon30Dias =>
      decide (diasPreaviso.valor ≥ preavisoTerminacionCuentaDiasArt616.valor)
  | _ => true

/-- Art. 617 CCom: muerte o incapacidad no terminan la cuenta corriente salvo decisión de sucesión
    o representantes legales. -/
def cuentaCorrienteContinuaTrasEventoArt617
    (sucesionORepresentantesDisponenTerminar : Bool) : Bool :=
  !sucesionORepresentantesDisponenTerminar

/-- Art. 618 CCom: obligatoriedad de balance final cada `1` año aunque no se haya estipulado. -/
def frecuenciaBalanceFinalObligatorioAniosArt618 : Anios := ⟨1⟩

def balanceAnualObligatorioArt618 (mesesDesdeUltimoBalance : Meses) : Bool :=
  decide (mesesDesdeUltimoBalance.valor ≥ frecuenciaBalanceFinalObligatorioAniosArt618.valor * 12)

/-- Art. 619 CCom: mérito de título ejecutivo de la certificación de saldo expedida por contador
    público autorizado con pago de especies fiscales. -/
def certificacionConstituyeTituloEjecutivoArt619
    (expedidaPorContadorPublicoAutorizado especiesFiscalesPagadas : Bool) : Bool :=
  expedidaPorContadorPublicoAutorizado && especiesFiscalesPagadas

/-- Art. 620 CCom: cierre anual supletorio y denuncia unilateral con `30` días de antelación a un cierre. -/
def antelacionCierreCuentaDiasArt620 : Dias := ⟨30⟩

def denunciaCierreEnPlazoArt620 (diasAntelacionAlCierre : Dias) : Bool :=
  decide (diasAntelacionAlCierre.valor ≥ antelacionCierreCuentaDiasArt620.valor)

/-- Art. 621 CCom: devengo de interés sobre el saldo de cierre salvo traslado como primera partida
    del período siguiente. -/
def saldoCierreDevengaInteresArt621 (incluidoComoPrimeraPartidaSiguiente : Bool) : Bool :=
  !incluidoComoPrimeraPartidaSiguiente

/-- Art. 622 CCom: envío de liquidación en `15` días, aprobación tácita sin oposición dentro de `10`
    días, y caducidad de `1` año para demandar corrección de errores. -/
def plazoEnvioLiquidacionDiasArt622 : Dias := ⟨15⟩
def plazoOposicionLiquidacionDiasArt622 : Dias := ⟨10⟩
def caducidadCorreccionErroresAniosArt622 : Anios := ⟨1⟩

def envioLiquidacionEnPlazoArt622 (diasDesdeCierre : Dias) : Bool :=
  decide (diasDesdeCierre.valor ≤ plazoEnvioLiquidacionDiasArt622.valor)

def saldoLiquidacionAprobadoTacitamenteArt622
    (oposicionPresentada : Bool) (diasDesdeRecepcionFehaciente : Dias) : Bool :=
  !oposicionPresentada && decide (diasDesdeRecepcionFehaciente.valor > plazoOposicionLiquidacionDiasArt622.valor)

def accionCorreccionEnPlazoArt622 (aniosDesdeAprobacion : Anios) : Bool :=
  decide (aniosDesdeAprobacion.valor < caducidadCorreccionErroresAniosArt622.valor)

/-- Art. 623 CCom: forma escrita con firmas reconocidas legalmente para ambas clases de prenda. -/
def contratoPrendaFormalmenteValidoArt623
    (clase : ClasePrendaArt623) (porEscrito firmasReconocidasLegalmente solemnidadesClase : Bool) : Bool :=
  let _ := clase
  porEscrito && firmasReconocidasLegalmente && solemnidadesClase

/-- Art. 624 CCom: inoponibilidad de la prenda respecto de terceros si falta el acto escrito. -/
def prendaOponibleATercerosArt624 (existeActoEscrito : Bool) : Bool :=
  existeActoEscrito

/-- Art. 625 CCom: modo de constitución de la prenda según naturaleza del título (a la orden,
    nominativo o al portador). -/
def constitucionPrendaTituloValidaArt625
    (tipo : TipoTituloPrendaArt625)
    (endosoValorEnGarantia inscritoLibroAccionistas constanciaYEntregaTitulo : Bool) : Bool :=
  match tipo with
  | .efectoALaOrden => endosoValorEnGarantia
  | .tituloNominativoAccion => inscritoLibroAccionistas
  | .tituloAlPortador => constanciaYEntregaTitulo

/-- Art. 626 CCom: subsistencia del privilegio prendario ordinario condicionada a entrega y posesión
    del acreedor, tercero elegido, depósito o conocimiento/carta de porte en tránsito. -/
def subsistePrivilegioPrendaOrdinariaArt626
    (entregadaYAcreedorOTerceroEnPosesion mercaderiaTransitoConCartaPorte : Bool) : Bool :=
  entregadaYAcreedorOTerceroEnPosesion || mercaderiaTransitoConCartaPorte

/-- Art. 627 CCom: deber de conservación, cobro de créditos prendados, reembolso preferente de
    gastos y rendición de cuenta tras satisfacción del crédito. -/
def acreedorPrendarioDebeRendirCuentaArt627
    (creditoYGastosSatisfechos : Bool) : Bool :=
  creditoYGastosSatisfechos

/-- Art. 628 CCom: emisión en dos ejemplares (original y duplicado o copia simple); la omisión de
    presentar el duplicado no invalida la vigencia de la prenda. -/
def ejemplaresPrendaValidosArt628
    (acreedorConservaOriginal describioObligacionOCantidad : Bool) : Bool :=
  acreedorConservaOriginal && describioObligacionOCantidad

/-- Art. 629 CCom: designación que individualice y permita identificar la especie u objeto prendado. -/
def individualizacionObjetoPrendaValidaArt629 (permiteIndividualizacionEIdentificacion : Bool) : Bool :=
  permiteIndividualizacionEIdentificacion

/-- Art. 630 CCom: cesión de crédito prendario anotada y limitación de la garantía al saldo insoluto
    cuando existan pagos parciales por escrito. -/
def saldoGarantizadoPrendaParcialCentavosArt630
    (montoOriginalCentavos parcialidadesPorEscritoCentavos : CentavosUSD) : CentavosUSD :=
  if montoOriginalCentavos.valor > parcialidadesPorEscritoCentavos.valor then
    ⟨montoOriginalCentavos.valor - parcialidadesPorEscritoCentavos.valor⟩
  else ⟨0⟩

/-- Art. 631 CCom: extensión de duplicados ante pérdida o extravío, o acreditación por cualquier
    documento o hecho razonable ante negativa del deudor. -/
def reconstruccionPrendaExtraviadaValidaArt631
    (acuerdoDuplicados documentoOHechoRazonableIntencion : Bool) : Bool :=
  acuerdoDuplicados || documentoOHechoRazonableIntencion

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque06
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-533", categoria := .regla_determinista, resumen := "Obligación del proveedor de suministrar información comercial y técnica precisa.", funcionesAsociadas := ["proveedorCumpleInfoArt533"] }
  , { unidadId := "art-534", categoria := .regla_determinista, resumen := "Deber recíproco de aviso anticipado de hechos sustanciales, riesgos y marca.", funcionesAsociadas := ["cumpleDeberAvisoAnticipadoArt534"] }
  , { unidadId := "art-535", categoria := .estandar_abierto { unidadId := "art-535", conceptoIndeterminado := "Previsiones aceptables en el mercado para stocks mínimos y volumen de pedidos según circunstancias del momento", motivoAbstencion := "Los niveles de reserva y pedidos dependen de estimaciones económicas variables de mercado que no admiten umbral numérico fijo legal.", autoridadInterprete := "Juez de lo Civil o árbitro mercantil competente" }, resumen := "Estándar abierto sobre stocks mínimos y volumen de pedidos según el mercado.", funcionesAsociadas := [] }
  , { unidadId := "art-536", categoria := .regla_determinista, resumen := "Prohibición de imponer productos no requeridos o volúmenes superiores a demanda real.", funcionesAsociadas := ["imposicionAbastecimientoPermitidaArt536"] }
  , { unidadId := "art-537", categoria := .regla_determinista, resumen := "Adaptación del plazo de devolución estimatoria o recompra a la caducidad del producto.", funcionesAsociadas := ["plazoDevolucionEstimatoriaValidoArt537"] }
  , { unidadId := "art-538", categoria := .regla_derrotable, resumen := "Venta directa del proveedor salvo pacto y tutela de venta por internet.", funcionesAsociadas := ["ventaDirectaProveedorPermitidaArt538", "prohibicionVentaInternetValidaArt538"] }
  , { unidadId := "art-539", categoria := .regla_determinista, resumen := "Autorización expresa del fabricante o proveedor para trasladar garantías de fábrica.", funcionesAsociadas := ["trasladoGarantiaFabricaValidoArt539"] }
  , { unidadId := "art-540", categoria := .no_operativa, resumen := "Remisión pura en materia publicitaria al contrato, leyes de comunicación y consumidor.", funcionesAsociadas := [] }
  , { unidadId := "art-541", categoria := .regla_determinista, resumen := "Detalle contractual de remuneración y requisito de pacto expreso para fijación posterior.", funcionesAsociadas := ["remuneracionPorComunicacionPosteriorValidaArt541"] }
  , { unidadId := "art-542", categoria := .regla_mixta, resumen := "Terminación por falta de remuneración determinada y deber de viabilizar ventas concretadas.", funcionesAsociadas := ["debeViabilizarYComisionarVentasArt542"] }
  , { unidadId := "art-543", categoria := .regla_determinista, resumen := "Descuentos y bonificaciones previos, facturados y conformes a competencia.", funcionesAsociadas := ["descuentoDistribucionValidoArt543"] }
  , { unidadId := "art-544", categoria := .regla_determinista, resumen := "Exigencia de consentimiento bilateral para cesión total o parcial de distribución.", funcionesAsociadas := ["cesionContratoDistribucionValidaArt544"] }
  , { unidadId := "art-545", categoria := .regla_determinista, resumen := "Facultad de prohibir cesión y calificación de sustitución subjetiva como incumplimiento.", funcionesAsociadas := ["cambioPersonaDistribuidorEsIncumplimientoArt545"] }
  , { unidadId := "art-546", categoria := .regla_derrotable, resumen := "Prohibición de subcontratar la distribución salvo disposición contractual contraria.", funcionesAsociadas := ["subcontratacionDistribucionPermitidaArt546"] }
  , { unidadId := "art-547", categoria := .regla_determinista, resumen := "Presunción de duración indefinida y preaviso obligatorio de 90 días.", funcionesAsociadas := ["plazoPreavisoDistribucionDiasArt547", "preavisoDistribucionValidoArt547"] }
  , { unidadId := "art-548", categoria := .regla_derrotable, resumen := "Consulta previa al proveedor durante el período de preaviso de 90 días salvo pacto.", funcionesAsociadas := ["plazoConsultaPreviaTerminacionDiasArt548", "actoDurantePreavisoValidoArt548"] }
  , { unidadId := "art-549", categoria := .regla_determinista, resumen := "Conversión en indefinido del contrato a plazo fijo ejecutado tras vencimiento.", funcionesAsociadas := ["contratoTransformadoEnIndefinidoArt549"] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Resolución inmediata por incumplimiento grave no subsanado en plazo o 15 días.", funcionesAsociadas := ["plazoSubsanacionSupletorioDiasArt550", "resolucionSinPreavisoProcedenteArt550"] }
  , { unidadId := "art-551", categoria := .regla_determinista, resumen := "Indemnización por terminación anticipada injustificada en contrato a plazo fijo.", funcionesAsociadas := ["indemnizacionTerminacionAnticipadaFijaArt551"] }
  , { unidadId := "art-552", categoria := .regla_determinista, resumen := "Indemnización en duración indefinida sin preaviso y ventana de 30 días de cierre.", funcionesAsociadas := ["plazoPerfeccionamientoNegociacionDiasArt552", "negocioEnNegociacionIndemnizableArt552"] }
  , { unidadId := "art-553", categoria := .regla_determinista, resumen := "Delimitación de inversiones específicas no amortizadas indemnizables.", funcionesAsociadas := ["inversionEsIndemnizableArt553"] }
  , { unidadId := "art-554", categoria := .regla_derrotable, resumen := "Ausencia de indemnización por clientela en distribución salvo pacto en contrario.", funcionesAsociadas := ["indemnizacionClientelaObligatoriaArt554"] }
  , { unidadId := "art-555", categoria := .regla_determinista, resumen := "Tope máximo de indemnización por clientela: utilidad + 15 % laboral sobre hasta 5 años.", funcionesAsociadas := ["aniosCalculoClientelaMaxArt555", "bpsParticipacionTrabajadoresArt555", "aniosComputablesClientelaArt555", "topeIndemnizacionClientelaCentavosArt555"] }
  , { unidadId := "art-556", categoria := .regla_determinista, resumen := "Prescripción anual (1 año) para reclamar indemnización por clientela.", funcionesAsociadas := ["prescripcionIndemnizacionClientelaAniosArt556", "accionClientelaPrescritaArt556"] }
  , { unidadId := "art-557", categoria := .regla_determinista, resumen := "Exclusión de indemnizaciones por incumplimiento grave o cesión consentida.", funcionesAsociadas := ["procedeIndemnizacionDistribucionArt557"] }
  , { unidadId := "art-558", categoria := .definicion, resumen := "Definición del contrato de franquicia y sus partes otorgante y tomadora.", funcionesAsociadas := ["ParteFranquiciaArt558"] }
  , { unidadId := "art-559", categoria := .definicion, resumen := "Modalidades de franquicia de productos, servicios y unidad completa.", funcionesAsociadas := ["ModalidadFranquiciaArt559"] }
  , { unidadId := "art-560", categoria := .definicion, resumen := "Definición y régimen de la franquicia principal o franquicia maestra.", funcionesAsociadas := ["esFranquiciaMaestraValidaArt560"] }
  , { unidadId := "art-561", categoria := .regla_derrotable, resumen := "Forma escrita y confidencialidad de términos salvo autoridad o proceso.", funcionesAsociadas := ["divulgacionTerminosFranquiciaPermitidaArt561"] }
  , { unidadId := "art-562", categoria := .regla_determinista, resumen := "Determinación de retribución económica como elemento esencial de la franquicia.", funcionesAsociadas := ["franquiciaTieneElementoEsencialRetribucionArt562"] }
  , { unidadId := "art-563", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio (a-j) y nulidad de cláusulas anticompetitivas.", funcionesAsociadas := ["contratoFranquiciaValidoArt563"] }
  , { unidadId := "art-564", categoria := .regla_derrotable, resumen := "Aplicación supletoria de plazos y extinción de distribución a la franquicia.", funcionesAsociadas := ["aplicaReglasDistribucionEnFranquiciaArt564"] }
  , { unidadId := "art-565", categoria := .regla_determinista, resumen := "Deber implícito de confidencialidad precontractual, contractual y postcontractual.", funcionesAsociadas := ["deberConfidencialidadFranquiciaVigenteArt565"] }
  , { unidadId := "art-566", categoria := .regla_derrotable, resumen := "Autorización de signos, marco de asistencia y nulidad de controles restrictivos.", funcionesAsociadas := ["controlFranquiciaValidoArt566"] }
  , { unidadId := "art-567", categoria := .regla_determinista, resumen := "Elementos operativos de uniformidad, saber hacer, no competencia y asistencia.", funcionesAsociadas := ["contenidoOperativoFranquiciaValidoArt567"] }
  , { unidadId := "art-568", categoria := .regla_determinista, resumen := "Inclusión obligatoria de licencia de uso en signos, presentación y saber hacer.", funcionesAsociadas := ["incluyeLicenciaUsoFranquiciaArt568"] }
  , { unidadId := "art-569", categoria := .regla_determinista, resumen := "Derechos del franquiciante a explotación conforme, pago, supervisión e indemnización.", funcionesAsociadas := ["derechoFranquicianteExigibleArt569"] }
  , { unidadId := "art-570", categoria := .regla_determinista, resumen := "Obligación del franquiciante de transmitir claramente aspectos de implementación.", funcionesAsociadas := ["franquicianteCumpleTransmisionArt570"] }
  , { unidadId := "art-571", categoria := .regla_determinista, resumen := "Obligaciones operativas, de calidad, secreto, imagen y fidelidad del franquiciado.", funcionesAsociadas := ["franquiciadoCumpleObligacionesArt571"] }
  , { unidadId := "art-572", categoria := .regla_determinista, resumen := "Facultades y derechos del franquiciado de recibir conocimiento, asistencia y suministro.", funcionesAsociadas := ["derechosFranquiciadoRespetadosArt572"] }
  , { unidadId := "art-573", categoria := .no_operativa, resumen := "Remisión normativa pura a propiedad intelectual y supletoriamente al know-how.", funcionesAsociadas := [] }
  , { unidadId := "art-574", categoria := .regla_determinista, resumen := "Entrega obligatoria de manuales operativos cuando se pacte asistencia.", funcionesAsociadas := ["debeEntregarManualesOperativosArt574"] }
  , { unidadId := "art-575", categoria := .regla_determinista, resumen := "Fidelidad integral y prohibición de modificar modelo sin autorización escrita.", funcionesAsociadas := ["modificacionModeloFranquiciaPermitidaArt575"] }
  , { unidadId := "art-576", categoria := .no_operativa, resumen := "Remisión supletoria pura a las disposiciones del contrato de distribución.", funcionesAsociadas := [] }
  , { unidadId := "art-577", categoria := .definicion, resumen := "Definición del contrato de licencia de know-how y características del conocimiento.", funcionesAsociadas := ["esKnowHowLicenciableArt577"] }
  , { unidadId := "art-578", categoria := .definicion, resumen := "Ámbito material del know-how industrial, de servicios y organizacional.", funcionesAsociadas := ["AmbitoKnowHowArt578"] }
  , { unidadId := "art-579", categoria := .regla_determinista, resumen := "Protección de información no divulgada en soporte documental o electrónico.", funcionesAsociadas := ["informacionNoDivulgadaProtegibleArt579"] }
  , { unidadId := "art-580", categoria := .regla_determinista, resumen := "Causales de exclusión de protección por dominio público, obviedad u orden legal.", funcionesAsociadas := ["informacionExcluidaProteccionKnowHowArt580"] }
  , { unidadId := "art-581", categoria := .regla_derrotable, resumen := "Transmisión o licencia y deber de no divulgación del licenciatario salvo pacto.", funcionesAsociadas := ["licenciatarioPuedeDivulgarKnowHowArt581"] }
  , { unidadId := "art-582", categoria := .regla_determinista, resumen := "Responsabilidad por apropiación o divulgación deshonesta y provecho económico.", funcionesAsociadas := ["responsableApropiacionIndebidaKnowHowArt582"] }
  , { unidadId := "art-583", categoria := .regla_determinista, resumen := "Obligaciones del licenciante de entregar conocimiento, documentación, asistencia y reserva.", funcionesAsociadas := ["licencianteCumpleObligacionesKnowHowArt583"] }
  , { unidadId := "art-584", categoria := .regla_determinista, resumen := "Obligaciones del licenciatario de calidad, secreto, regalías y restitución final.", funcionesAsociadas := ["licenciatarioCumpleObligacionesKnowHowArt584"] }
  , { unidadId := "art-585", categoria := .definicion, resumen := "Definición de la empresa conjunta o joint-venture como contrato asociativo.", funcionesAsociadas := ["NaturalezaJointVentureArt585"] }
  , { unidadId := "art-586", categoria := .regla_determinista, resumen := "Deber de notificar la terminación del joint-venture a acreedores y deudores pendientes.", funcionesAsociadas := ["terminacionJointVentureNotificadaArt586"] }
  , { unidadId := "art-587", categoria := .regla_determinista, resumen := "Responsabilidad solidaria en pérdidas y otorgamiento escrito con reglas de gobierno.", funcionesAsociadas := ["contratoJointVentureValidoArt587"] }
  , { unidadId := "art-588", categoria := .regla_derrotable, resumen := "Solidaridad activa y pasiva de los partícipes salvo comunicación expresa diferente.", funcionesAsociadas := ["responsabilidadSolidariaJointVentureArt588"] }
  , { unidadId := "art-589", categoria := .regla_determinista, resumen := "Compensaciones internas supletorias proporcionales a la inversión de capital.", funcionesAsociadas := ["compensacionParticipeJVCentavosArt589"] }
  , { unidadId := "art-590", categoria := .regla_derrotable, resumen := "Solicitud de retiro y cobro de gastos contra partícipe incumplidor salvo pacto.", funcionesAsociadas := ["procedeRetiroPorIncumplimientoJVArt590"] }
  , { unidadId := "art-591", categoria := .definicion, resumen := "Calificación del joint-venture como contrato de tracto sucesivo entre partícipes.", funcionesAsociadas := ["esTractoSucesivoJVArt591"] }
  , { unidadId := "art-592", categoria := .regla_determinista, resumen := "Designación de apoderado especial mediante escritura pública registrada.", funcionesAsociadas := ["poderAdministradorJVValidoArt592"] }
  , { unidadId := "art-593", categoria := .regla_determinista, resumen := "Vinculación de todos los partícipes por actos del mandatario dentro del poder.", funcionesAsociadas := ["actoMandatarioObligaParticipesJVArt593"] }
  , { unidadId := "art-594", categoria := .regla_determinista, resumen := "Órganos colectivos facultativos sin eliminación de responsabilidad de los partícipes.", funcionesAsociadas := ["decisionOrganoEliminaResponsabilidadJVArt594"] }
  , { unidadId := "art-595", categoria := .regla_mixta, resumen := "Actuación conjunta a falta de mandatario y protección de terceros de buena fe.", funcionesAsociadas := ["actuacionSinMandatarioJVValidaArt595"] }
  , { unidadId := "art-596", categoria := .regla_determinista, resumen := "Responsabilidad frente a terceros por dolo del mandatario sin extralimitación.", funcionesAsociadas := ["mandatarioDolosoObligaCoasociadosArt596"] }
  , { unidadId := "art-597", categoria := .regla_determinista, resumen := "Designación facultativa de liquidador entre partícipes, tercero o mandatario.", funcionesAsociadas := ["liquidadorJVValidoArt597"] }
  , { unidadId := "art-598", categoria := .regla_determinista, resumen := "Terminación con formalidad simétrica y detalle minucioso de pendientes.", funcionesAsociadas := ["terminacionFormalJVValidaArt598"] }
  , { unidadId := "art-599", categoria := .regla_determinista, resumen := "Responsabilidad solidaria tras terminación por contratos pendientes de ejecución.", funcionesAsociadas := ["respondeSolidarioContratosPendientesJVArt599"] }
  , { unidadId := "art-600", categoria := .regla_determinista, resumen := "Reparto del remanente condicionado al pago previo de deudas y cobro de créditos.", funcionesAsociadas := ["procedeRepartoSaldoJVArt600"] }
  , { unidadId := "art-601", categoria := .definicion, resumen := "Definición del consorcio mercantil entre dos o más personas o empresas.", funcionesAsociadas := ["consorcioPluralValidoArt601"] }
  , { unidadId := "art-602", categoria := .regla_determinista, resumen := "Efectos jurídicos frente a destinatarios y subsistencia de obligación solidaria.", funcionesAsociadas := ["consorcioObligaSolidariamenteArt602"] }
  , { unidadId := "art-603", categoria := .regla_derrotable, resumen := "Solidaridad externa y remisión supletoria a codeudores solidarios del Código Civil.", funcionesAsociadas := ["aplicaReglaCodeudorSolidarioCCArt603"] }
  , { unidadId := "art-604", categoria := .regla_determinista, resumen := "Escritura pública obligatoria con declaración expresa de responsabilidad solidaria.", funcionesAsociadas := ["escrituraConsorcioValidaArt604"] }
  , { unidadId := "art-605", categoria := .regla_determinista, resumen := "Ausencia de personería jurídica del consorcio y trato societario tributario.", funcionesAsociadas := ["consorcioTienePersoneriaJuridicaArt605", "tratoTributarioSociedadConsorcioArt605"] }
  , { unidadId := "art-606", categoria := .regla_determinista, resumen := "Responsabilidad de miembros por compromisos del administrador con poder general.", funcionesAsociadas := ["miembroRespondePorAdminConsorcioArt606"] }
  , { unidadId := "art-607", categoria := .regla_determinista, resumen := "Capacidad de cualquier miembro para actuar a nombre del consorcio y obligar al resto.", funcionesAsociadas := ["actuacionUnilateralConsorciadoObligaArt607"] }
  , { unidadId := "art-607-1", categoria := .definicion, resumen := "Definición de asociación en participación comercial incluso entre no comerciantes.", funcionesAsociadas := ["esAsociacionEnParticipacionValidaArt607_1"] }
  , { unidadId := "art-607-2", categoria := .regla_determinista, resumen := "Relatividad de derechos y obligaciones de terceros frente al contratante directo.", funcionesAsociadas := ["terceroTieneAccionContraParticipanteOcultoArt607_2"] }
  , { unidadId := "art-607-3", categoria := .regla_determinista, resumen := "Inexistencia de dominio del participante sobre bienes aportados y derecho a cuentas.", funcionesAsociadas := ["participanteTienePropiedadBienesAportadosArt607_3"] }
  , { unidadId := "art-607-4", categoria := .regla_determinista, resumen := "Crédito en el pasivo concursal del participante por excedente de fondos sobre pérdidas.", funcionesAsociadas := ["creditoPasivoQuiebraParticipanteCentavosArt607_4"] }
  , { unidadId := "art-607-5", categoria := .regla_determinista, resumen := "Liquidación anual y límite de responsabilidad del empleado hasta sus utilidades anuales.", funcionesAsociadas := ["topeResponsabilidadEmpleadoParticipacionCentavosArt607_5"] }
  , { unidadId := "art-607-6", categoria := .regla_derrotable, resumen := "Exención de solemnidades societarias e inadmisibilidad testimonial sobre 1 SBU.", funcionesAsociadas := ["limitePruebaTestimonialSBUArt607_6", "pruebaTestimonialAdmisibleCuentasPartArt607_6"] }
  , { unidadId := "art-608", categoria := .definicion, resumen := "Definición del crédito comercial a corto plazo fuera del sistema financiero.", funcionesAsociadas := ["esCreditoComercialArt608"] }
  , { unidadId := "art-609", categoria := .no_operativa, resumen := "Remisión general pura a leyes, resoluciones y reglamentos sobre ventas a crédito.", funcionesAsociadas := [] }
  , { unidadId := "art-610", categoria := .regla_determinista, resumen := "Compensación contractual de obligación única y exigibilidad de saldo neto revolvente.", funcionesAsociadas := ["saldoNetoExigibleRevolventeCentavosArt610"] }
  , { unidadId := "art-611", categoria := .regla_determinista, resumen := "Inexigibilidad de partidas aisladas en cuenta corriente antes del cierre.", funcionesAsociadas := ["partidaIndividualExigibleAntesCierreArt611"] }
  , { unidadId := "art-612", categoria := .definicion, resumen := "Definición de cuenta corriente mercantil, remesas y compensación débito-crédito.", funcionesAsociadas := ["saldoCuentaCorrienteCentavosArt612"] }
  , { unidadId := "art-613", categoria := .regla_determinista, resumen := "Mercantilidad de la cuenta corriente por calidad de comerciante de al menos una parte.", funcionesAsociadas := ["cuentaCorrienteEsMercantilArt613"] }
  , { unidadId := "art-614", categoria := .regla_determinista, resumen := "Inexistencia de acreedor o deudor antes de la liquidación de la cuenta corriente.", funcionesAsociadas := ["PosicionCuentaCorrienteArt614", "determinarPosicionLiquidacionArt614"] }
  , { unidadId := "art-615", categoria := .regla_derrotable, resumen := "Efecto novatorio de admisión en cuenta corriente salvo reserva formal expresa.", funcionesAsociadas := ["admisionProduceNovacionArt615"] }
  , { unidadId := "art-616", categoria := .regla_determinista, resumen := "Causales de extinción de la cuenta corriente y preaviso mínimo de 30 días.", funcionesAsociadas := ["CausalFinCuentaCorrienteArt616", "preavisoTerminacionCuentaDiasArt616", "terminacionCuentaCorrienteValidaArt616"] }
  , { unidadId := "art-617", categoria := .regla_derrotable, resumen := "Continuidad de la cuenta corriente ante muerte o incapacidad salvo disposición contraria.", funcionesAsociadas := ["cuentaCorrienteContinuaTrasEventoArt617"] }
  , { unidadId := "art-618", categoria := .regla_mixta, resumen := "Obligatoriedad de balance final anual e intereses moratorios y comisiones supletorios.", funcionesAsociadas := ["frecuenciaBalanceFinalObligatorioAniosArt618", "balanceAnualObligatorioArt618"] }
  , { unidadId := "art-619", categoria := .regla_determinista, resumen := "Compensación de pleno derecho y mérito ejecutivo de certificación expedida por CPA.", funcionesAsociadas := ["certificacionConstituyeTituloEjecutivoArt619"] }
  , { unidadId := "art-620", categoria := .regla_determinista, resumen := "Cierre anual supletorio y denuncia unilateral con 30 días de antelación.", funcionesAsociadas := ["antelacionCierreCuentaDiasArt620", "denunciaCierreEnPlazoArt620"] }
  , { unidadId := "art-621", categoria := .regla_derrotable, resumen := "Intereses sobre el saldo de cierre salvo su inclusión en el período siguiente.", funcionesAsociadas := ["saldoCierreDevengaInteresArt621"] }
  , { unidadId := "art-622", categoria := .regla_determinista, resumen := "Plazos de 15 días de envío, 10 días de oposición y caducidad de 1 año para errores.", funcionesAsociadas := ["plazoEnvioLiquidacionDiasArt622", "plazoOposicionLiquidacionDiasArt622", "caducidadCorreccionErroresAniosArt622", "envioLiquidacionEnPlazoArt622", "saldoLiquidacionAprobadoTacitamenteArt622", "accionCorreccionEnPlazoArt622"] }
  , { unidadId := "art-623", categoria := .regla_determinista, resumen := "Forma escrita, reconocimiento de firmas y clasificación bipartita de las prendas.", funcionesAsociadas := ["ClasePrendaArt623", "contratoPrendaFormalmenteValidoArt623"] }
  , { unidadId := "art-624", categoria := .regla_determinista, resumen := "Inoponibilidad frente a terceros de la prenda celebrada sin acto escrito.", funcionesAsociadas := ["prendaOponibleATercerosArt624"] }
  , { unidadId := "art-625", categoria := .regla_determinista, resumen := "Constitución prendaria sobre títulos a la orden, nominativos y al portador.", funcionesAsociadas := ["TipoTituloPrendaArt625", "constitucionPrendaTituloValidaArt625"] }
  , { unidadId := "art-626", categoria := .regla_determinista, resumen := "Privilegio del acreedor prendario condicionado a entrega y posesión continua.", funcionesAsociadas := ["subsistePrivilegioPrendaOrdinariaArt626"] }
  , { unidadId := "art-627", categoria := .regla_determinista, resumen := "Conservación, cobro de créditos prendados, reembolso preferente y rendición de cuenta.", funcionesAsociadas := ["acreedorPrendarioDebeRendirCuentaArt627"] }
  , { unidadId := "art-628", categoria := .regla_determinista, resumen := "Emisión en dos ejemplares, contenido obligacional y presunción legal de causa.", funcionesAsociadas := ["ejemplaresPrendaValidosArt628"] }
  , { unidadId := "art-629", categoria := .regla_determinista, resumen := "Individualización e identificación obligatoria del objeto dado en prenda.", funcionesAsociadas := ["individualizacionObjetoPrendaValidaArt629"] }
  , { unidadId := "art-630", categoria := .regla_determinista, resumen := "Anotación de cesión y limitación de garantía prendaria al saldo insoluto.", funcionesAsociadas := ["saldoGarantizadoPrendaParcialCentavosArt630"] }
  , { unidadId := "art-631", categoria := .regla_mixta, resumen := "Reposición por duplicados y prueba supletoria ante pérdida o destrucción de ejemplares.", funcionesAsociadas := ["reconstruccionPrendaExtraviadaValidaArt631"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b6_preaviso_distribucion_minimo_90_dias_art547 :
    ∀ (e d : Dias),
      d.valor < 90 →
      preavisoDistribucionValidoArt547 e d true = false := by
  intro e d hd
  unfold preavisoDistribucionValidoArt547 plazoPreavisoDistribucionDiasArt547
  simp only [Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
  omega

theorem thm_ccom_b6_clientela_computo_acotado_5_anios_art555 :
    ∀ (a : Anios),
      (aniosComputablesClientelaArt555 a).valor ≤ 5 := by
  intro a
  unfold aniosComputablesClientelaArt555 aniosCalculoClientelaMaxArt555
  exact Nat.min_le_right _ 5

theorem thm_ccom_b6_consorcio_sin_personeria_juridica_art605 :
    consorcioTienePersoneriaJuridicaArt605 = false := by
  rfl

theorem thm_ccom_b6_empleado_participacion_acotado_utilidades_art607_5 :
    ∀ (u p : CentavosUSD),
      (topeResponsabilidadEmpleadoParticipacionCentavosArt607_5 u p).valor ≤ u.valor ∧
      (topeResponsabilidadEmpleadoParticipacionCentavosArt607_5 u p).valor ≤ p.valor := by
  intro u p
  unfold topeResponsabilidadEmpleadoParticipacionCentavosArt607_5
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_ccom_b6_cuenta_corriente_indeterminada_antes_liquidacion_art614 :
    ∀ (a b : CentavosUSD),
      determinarPosicionLiquidacionArt614 false a b = .indeterminadaAntesDeLiquidacion := by
  intro a b
  rfl

theorem thm_ccom_b6_saldo_garantizado_prenda_no_supera_original_art630 :
    ∀ (orig parc : CentavosUSD),
      (saldoGarantizadoPrendaParcialCentavosArt630 orig parc).valor ≤ orig.valor := by
  intro orig parc
  unfold saldoGarantizadoPrendaParcialCentavosArt630
  split <;> dsimp <;> omega

theorem thm_ccom_b6_prenda_sin_escrito_inoponible_terceros_art624 :
    prendaOponibleATercerosArt624 false = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    proveedorCumpleInfoArt533 true = true ∧
    proveedorCumpleInfoArt533 false = false ∧
    cumpleDeberAvisoAnticipadoArt534 true true = true ∧
    cumpleDeberAvisoAnticipadoArt534 true false = false ∧
    imposicionAbastecimientoPermitidaArt536 false false = true ∧
    imposicionAbastecimientoPermitidaArt536 true false = false ∧
    plazoDevolucionEstimatoriaValidoArt537 ⟨29⟩ ⟨30⟩ = true ∧
    plazoDevolucionEstimatoriaValidoArt537 ⟨30⟩ ⟨30⟩ = true ∧
    plazoDevolucionEstimatoriaValidoArt537 ⟨31⟩ ⟨30⟩ = false ∧
    ventaDirectaProveedorPermitidaArt538 false = true ∧
    ventaDirectaProveedorPermitidaArt538 true = false ∧
    prohibicionVentaInternetValidaArt538 false false false = false ∧
    prohibicionVentaInternetValidaArt538 true false false = true ∧
    trasladoGarantiaFabricaValidoArt539 true = true ∧
    trasladoGarantiaFabricaValidoArt539 false = false ∧
    remuneracionPorComunicacionPosteriorValidaArt541 true = true ∧
    remuneracionPorComunicacionPosteriorValidaArt541 false = false ∧
    debeViabilizarYComisionarVentasArt542 false true = true ∧
    debeViabilizarYComisionarVentasArt542 true true = false ∧
    descuentoDistribucionValidoArt543 true true true = true ∧
    descuentoDistribucionValidoArt543 true false true = false ∧
    cesionContratoDistribucionValidaArt544 true true = true ∧
    cesionContratoDistribucionValidaArt544 true false = false ∧
    cambioPersonaDistribuidorEsIncumplimientoArt545 true true = true ∧
    cambioPersonaDistribuidorEsIncumplimientoArt545 false true = false ∧
    subcontratacionDistribucionPermitidaArt546 true = true ∧
    subcontratacionDistribucionPermitidaArt546 false = false := by
  decide

example :
    preavisoDistribucionValidoArt547 ⟨0⟩ ⟨89⟩ true = false ∧
    preavisoDistribucionValidoArt547 ⟨0⟩ ⟨90⟩ true = true ∧
    preavisoDistribucionValidoArt547 ⟨0⟩ ⟨91⟩ true = true ∧
    actoDurantePreavisoValidoArt548 true false false ⟨89⟩ = false ∧
    actoDurantePreavisoValidoArt548 true false false ⟨90⟩ = false ∧
    actoDurantePreavisoValidoArt548 true false false ⟨91⟩ = true ∧
    contratoTransformadoEnIndefinidoArt549 true true = true ∧
    contratoTransformadoEnIndefinidoArt549 true false = false ∧
    resolucionSinPreavisoProcedenteArt550 ⟨0⟩ ⟨14⟩ true false = false ∧
    resolucionSinPreavisoProcedenteArt550 ⟨0⟩ ⟨15⟩ true false = false ∧
    resolucionSinPreavisoProcedenteArt550 ⟨0⟩ ⟨16⟩ true false = true ∧
    indemnizacionTerminacionAnticipadaFijaArt551 true ⟨100⟩ ⟨50⟩ = ⟨150⟩ ∧
    indemnizacionTerminacionAnticipadaFijaArt551 false ⟨100⟩ ⟨50⟩ = ⟨0⟩ ∧
    negocioEnNegociacionIndemnizableArt552 ⟨29⟩ = true ∧
    negocioEnNegociacionIndemnizableArt552 ⟨30⟩ = true ∧
    negocioEnNegociacionIndemnizableArt552 ⟨31⟩ = false ∧
    inversionEsIndemnizableArt553 true true false false = true ∧
    inversionEsIndemnizableArt553 true true true false = false ∧
    indemnizacionClientelaObligatoriaArt554 true = true ∧
    indemnizacionClientelaObligatoriaArt554 false = false ∧
    aniosComputablesClientelaArt555 ⟨4⟩ = ⟨4⟩ ∧
    aniosComputablesClientelaArt555 ⟨5⟩ = ⟨5⟩ ∧
    aniosComputablesClientelaArt555 ⟨6⟩ = ⟨5⟩ ∧
    topeIndemnizacionClientelaCentavosArt555 ⟨10000⟩ ⟨2⟩ = ⟨23000⟩ ∧
    accionClientelaPrescritaArt556 ⟨0⟩ = false ∧
    accionClientelaPrescritaArt556 ⟨1⟩ = true ∧
    accionClientelaPrescritaArt556 ⟨2⟩ = true ∧
    procedeIndemnizacionDistribucionArt557 false false = true ∧
    procedeIndemnizacionDistribucionArt557 true false = false := by
  decide

example :
    ParteFranquiciaArt558.franquicianteOtorgante ≠ ParteFranquiciaArt558.franquiciadoTomador ∧
    ModalidadFranquiciaArt559.unidadCompletaExplotacion ≠ ModalidadFranquiciaArt559.servicioBajoNombreYPracticas ∧
    esFranquiciaMaestraValidaArt560 true true = true ∧
    esFranquiciaMaestraValidaArt560 true false = false ∧
    divulgacionTerminosFranquiciaPermitidaArt561 true false = true ∧
    divulgacionTerminosFranquiciaPermitidaArt561 false false = false ∧
    franquiciaTieneElementoEsencialRetribucionArt562 true = true ∧
    franquiciaTieneElementoEsencialRetribucionArt562 false = false ∧
    contratoFranquiciaValidoArt563 true false = true ∧
    contratoFranquiciaValidoArt563 true true = false ∧
    aplicaReglasDistribucionEnFranquiciaArt564 false = true ∧
    aplicaReglasDistribucionEnFranquiciaArt564 true = false ∧
    deberConfidencialidadFranquiciaVigenteArt565 true = true ∧
    deberConfidencialidadFranquiciaVigenteArt565 false = false ∧
    controlFranquiciaValidoArt566 true false = true ∧
    controlFranquiciaValidoArt566 true true = false ∧
    contenidoOperativoFranquiciaValidoArt567 true true = true ∧
    contenidoOperativoFranquiciaValidoArt567 true false = false ∧
    incluyeLicenciaUsoFranquiciaArt568 true = true ∧
    incluyeLicenciaUsoFranquiciaArt568 false = false ∧
    derechoFranquicianteExigibleArt569 true = true ∧
    derechoFranquicianteExigibleArt569 false = false ∧
    franquicianteCumpleTransmisionArt570 true = true ∧
    franquicianteCumpleTransmisionArt570 false = false ∧
    franquiciadoCumpleObligacionesArt571 true true true true = true ∧
    franquiciadoCumpleObligacionesArt571 false true true true = false ∧
    derechosFranquiciadoRespetadosArt572 true true true = true ∧
    derechosFranquiciadoRespetadosArt572 true false true = false ∧
    debeEntregarManualesOperativosArt574 true = true ∧
    debeEntregarManualesOperativosArt574 false = false ∧
    modificacionModeloFranquiciaPermitidaArt575 true = true ∧
    modificacionModeloFranquiciaPermitidaArt575 false = false := by
  decide

example :
    esKnowHowLicenciableArt577 true true true true true = true ∧
    esKnowHowLicenciableArt577 false true true true true = false ∧
    AmbitoKnowHowArt578.fabricacionProducto ≠ AmbitoKnowHowArt578.infoComplementariaDePatente ∧
    informacionNoDivulgadaProtegibleArt579 true true = true ∧
    informacionNoDivulgadaProtegibleArt579 false true = false ∧
    informacionExcluidaProteccionKnowHowArt580 false false false = false ∧
    informacionExcluidaProteccionKnowHowArt580 true false false = true ∧
    licenciatarioPuedeDivulgarKnowHowArt581 true = true ∧
    licenciatarioPuedeDivulgarKnowHowArt581 false = false ∧
    responsableApropiacionIndebidaKnowHowArt582 true false = true ∧
    responsableApropiacionIndebidaKnowHowArt582 false false = false ∧
    licencianteCumpleObligacionesKnowHowArt583 true true true = true ∧
    licencianteCumpleObligacionesKnowHowArt583 true false true = false ∧
    licenciatarioCumpleObligacionesKnowHowArt584 true true true true = true ∧
    licenciatarioCumpleObligacionesKnowHowArt584 true false true true = false ∧
    NaturalezaJointVentureArt585.asociativoTiempoDeterminadoConParticipacion ≠ NaturalezaJointVentureArt585.sociedadPersoneriaPropia ∧
    terminacionJointVentureNotificadaArt586 true true = true ∧
    terminacionJointVentureNotificadaArt586 true false = false ∧
    contratoJointVentureValidoArt587 true true true = true ∧
    contratoJointVentureValidoArt587 false true true = false ∧
    responsabilidadSolidariaJointVentureArt588 false = true ∧
    responsabilidadSolidariaJointVentureArt588 true = false ∧
    compensacionParticipeJVCentavosArt589 1000 30 100 = ⟨300⟩ ∧
    compensacionParticipeJVCentavosArt589 1000 30 0 = ⟨0⟩ ∧
    procedeRetiroPorIncumplimientoJVArt590 true false = true ∧
    procedeRetiroPorIncumplimientoJVArt590 true true = false ∧
    esTractoSucesivoJVArt591 true = true ∧
    esTractoSucesivoJVArt591 false = false ∧
    poderAdministradorJVValidoArt592 true true = true ∧
    poderAdministradorJVValidoArt592 true false = false := by
  decide

example :
    actoMandatarioObligaParticipesJVArt593 true = true ∧
    actoMandatarioObligaParticipesJVArt593 false = false ∧
    decisionOrganoEliminaResponsabilidadJVArt594 true = false ∧
    decisionOrganoEliminaResponsabilidadJVArt594 false = true ∧
    actuacionSinMandatarioJVValidaArt595 false true = true ∧
    actuacionSinMandatarioJVValidaArt595 false false = false ∧
    mandatarioDolosoObligaCoasociadosArt596 false = true ∧
    mandatarioDolosoObligaCoasociadosArt596 true = false ∧
    liquidadorJVValidoArt597 true = true ∧
    liquidadorJVValidoArt597 false = false ∧
    terminacionFormalJVValidaArt598 true true = true ∧
    terminacionFormalJVValidaArt598 true false = false ∧
    respondeSolidarioContratosPendientesJVArt599 true = true ∧
    respondeSolidarioContratosPendientesJVArt599 false = false ∧
    procedeRepartoSaldoJVArt600 true true = true ∧
    procedeRepartoSaldoJVArt600 true false = false ∧
    consorcioPluralValidoArt601 1 true = false ∧
    consorcioPluralValidoArt601 2 true = true ∧
    consorcioPluralValidoArt601 3 true = true ∧
    consorcioObligaSolidariamenteArt602 true = true ∧
    consorcioObligaSolidariamenteArt602 false = false ∧
    aplicaReglaCodeudorSolidarioCCArt603 false = true ∧
    aplicaReglaCodeudorSolidarioCCArt603 true = false ∧
    escrituraConsorcioValidaArt604 true true = true ∧
    escrituraConsorcioValidaArt604 true false = false ∧
    tratoTributarioSociedadConsorcioArt605 true = true ∧
    tratoTributarioSociedadConsorcioArt605 false = false ∧
    miembroRespondePorAdminConsorcioArt606 true false = true ∧
    miembroRespondePorAdminConsorcioArt606 false false = false ∧
    actuacionUnilateralConsorciadoObligaArt607 true = true ∧
    actuacionUnilateralConsorciadoObligaArt607 false = false := by
  decide

example :
    esAsociacionEnParticipacionValidaArt607_1 true true = true ∧
    esAsociacionEnParticipacionValidaArt607_1 true false = false ∧
    terceroTieneAccionContraParticipanteOcultoArt607_2 false = false ∧
    terceroTieneAccionContraParticipanteOcultoArt607_2 true = true ∧
    participanteTienePropiedadBienesAportadosArt607_3 true = false ∧
    participanteTienePropiedadBienesAportadosArt607_3 false = true ∧
    creditoPasivoQuiebraParticipanteCentavosArt607_4 ⟨500⟩ ⟨200⟩ = ⟨300⟩ ∧
    creditoPasivoQuiebraParticipanteCentavosArt607_4 ⟨200⟩ ⟨500⟩ = ⟨0⟩ ∧
    topeResponsabilidadEmpleadoParticipacionCentavosArt607_5 ⟨100⟩ ⟨250⟩ = ⟨100⟩ ∧
    pruebaTestimonialAdmisibleCuentasPartArt607_6 ⟨0⟩ false = true ∧
    pruebaTestimonialAdmisibleCuentasPartArt607_6 ⟨1⟩ false = true ∧
    pruebaTestimonialAdmisibleCuentasPartArt607_6 ⟨2⟩ false = false ∧
    pruebaTestimonialAdmisibleCuentasPartArt607_6 ⟨2⟩ true = true ∧
    esCreditoComercialArt608 true true false = true ∧
    esCreditoComercialArt608 true true true = false ∧
    saldoNetoExigibleRevolventeCentavosArt610 ⟨700⟩ ⟨250⟩ = ⟨450⟩ ∧
    partidaIndividualExigibleAntesCierreArt611 false = false ∧
    partidaIndividualExigibleAntesCierreArt611 true = true ∧
    saldoCuentaCorrienteCentavosArt612 ⟨800⟩ ⟨300⟩ = ⟨500⟩ ∧
    cuentaCorrienteEsMercantilArt613 true false = true ∧
    cuentaCorrienteEsMercantilArt613 false false = false ∧
    determinarPosicionLiquidacionArt614 true ⟨500⟩ ⟨200⟩ = .acreedorPorSaldo ∧
    determinarPosicionLiquidacionArt614 true ⟨200⟩ ⟨500⟩ = .deudorPorSaldo ∧
    determinarPosicionLiquidacionArt614 true ⟨200⟩ ⟨200⟩ = .saldoEquilibradoCero ∧
    admisionProduceNovacionArt615 false = true ∧
    admisionProduceNovacionArt615 true = false := by
  decide

example :
    terminacionCuentaCorrienteValidaArt616 .denunciaUnilateralSinPlazoCon30Dias ⟨29⟩ = false ∧
    terminacionCuentaCorrienteValidaArt616 .denunciaUnilateralSinPlazoCon30Dias ⟨30⟩ = true ∧
    terminacionCuentaCorrienteValidaArt616 .denunciaUnilateralSinPlazoCon30Dias ⟨31⟩ = true ∧
    terminacionCuentaCorrienteValidaArt616 .vencimientoPlazoEstipulado ⟨0⟩ = true ∧
    cuentaCorrienteContinuaTrasEventoArt617 false = true ∧
    cuentaCorrienteContinuaTrasEventoArt617 true = false ∧
    balanceAnualObligatorioArt618 ⟨11⟩ = false ∧
    balanceAnualObligatorioArt618 ⟨12⟩ = true ∧
    balanceAnualObligatorioArt618 ⟨13⟩ = true ∧
    certificacionConstituyeTituloEjecutivoArt619 true true = true ∧
    certificacionConstituyeTituloEjecutivoArt619 true false = false ∧
    denunciaCierreEnPlazoArt620 ⟨29⟩ = false ∧
    denunciaCierreEnPlazoArt620 ⟨30⟩ = true ∧
    denunciaCierreEnPlazoArt620 ⟨31⟩ = true ∧
    saldoCierreDevengaInteresArt621 false = true ∧
    saldoCierreDevengaInteresArt621 true = false ∧
    envioLiquidacionEnPlazoArt622 ⟨14⟩ = true ∧
    envioLiquidacionEnPlazoArt622 ⟨15⟩ = true ∧
    envioLiquidacionEnPlazoArt622 ⟨16⟩ = false ∧
    saldoLiquidacionAprobadoTacitamenteArt622 false ⟨9⟩ = false ∧
    saldoLiquidacionAprobadoTacitamenteArt622 false ⟨10⟩ = false ∧
    saldoLiquidacionAprobadoTacitamenteArt622 false ⟨11⟩ = true ∧
    accionCorreccionEnPlazoArt622 ⟨0⟩ = true ∧
    accionCorreccionEnPlazoArt622 ⟨1⟩ = false ∧
    accionCorreccionEnPlazoArt622 ⟨2⟩ = false := by
  decide

example :
    contratoPrendaFormalmenteValidoArt623 .prendaComercialOrdinaria true true true = true ∧
    contratoPrendaFormalmenteValidoArt623 .prendaAgricolaEIndustrial true false true = false ∧
    prendaOponibleATercerosArt624 true = true ∧
    constitucionPrendaTituloValidaArt625 .efectoALaOrden true false false = true ∧
    constitucionPrendaTituloValidaArt625 .tituloNominativoAccion false true false = true ∧
    constitucionPrendaTituloValidaArt625 .tituloAlPortador false false false = false ∧
    subsistePrivilegioPrendaOrdinariaArt626 true false = true ∧
    subsistePrivilegioPrendaOrdinariaArt626 false false = false ∧
    acreedorPrendarioDebeRendirCuentaArt627 true = true ∧
    acreedorPrendarioDebeRendirCuentaArt627 false = false ∧
    ejemplaresPrendaValidosArt628 true true = true ∧
    ejemplaresPrendaValidosArt628 false true = false ∧
    individualizacionObjetoPrendaValidaArt629 true = true ∧
    individualizacionObjetoPrendaValidaArt629 false = false ∧
    saldoGarantizadoPrendaParcialCentavosArt630 ⟨1000⟩ ⟨350⟩ = ⟨650⟩ ∧
    reconstruccionPrendaExtraviadaValidaArt631 false true = true ∧
    reconstruccionPrendaExtraviadaValidaArt631 false false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque06
