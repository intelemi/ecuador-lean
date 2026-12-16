import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque07

Formalización granular integral de las 105 unidades del Bloque07 del
**Código de Comercio del Ecuador** (`codigo-de-comercio`, Arts. 632–736):
- Libro V, Título X: De las prendas (comercial ordinaria, agrícola e industrial), fianza y
  venta de cartera o factoring (Arts. 632–672)
- Libro V, Títulos XI–XII: Prestación de servicios mercantiles y contrato de operación
  logística (Arts. 673–689)
- Libro VI, Capítulo I: Contrato de seguro — disposiciones generales, objeto, derechos y
  obligaciones de las partes, y régimen del siniestro (Arts. 690–729)
- Libro VI, Capítulo II, Sección I: Seguros de daños — disposiciones comunes (Arts. 730–736).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-632", "art-633", "art-634", "art-635", "art-636", "art-637", "art-638", "art-639"
  , "art-640", "art-641", "art-642", "art-643", "art-644", "art-645", "art-646", "art-647"
  , "art-648", "art-649", "art-650", "art-651", "art-652", "art-653", "art-654", "art-655"
  , "art-656", "art-657", "art-658", "art-659", "art-660", "art-661", "art-662", "art-663"
  , "art-664", "art-665", "art-666", "art-667", "art-668", "art-669", "art-670", "art-671"
  , "art-672", "art-673", "art-674", "art-675", "art-676", "art-677", "art-678", "art-679"
  , "art-680", "art-681", "art-682", "art-683", "art-684", "art-685", "art-686", "art-687"
  , "art-688", "art-689", "art-690", "art-691", "art-692", "art-693", "art-694", "art-695"
  , "art-696", "art-697", "art-698", "art-699", "art-700", "art-701", "art-702", "art-703"
  , "art-704", "art-705", "art-706", "art-707", "art-708", "art-709", "art-710", "art-711"
  , "art-712", "art-713", "art-714", "art-715", "art-716", "art-717", "art-718", "art-719"
  , "art-720", "art-721", "art-722", "art-723", "art-724", "art-725", "art-726", "art-727"
  , "art-728", "art-729", "art-730", "art-731", "art-732", "art-733", "art-734", "art-735"
  , "art-736"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive BienPrendaAgricolaArt639 where
  | animalesYAumentos
  | frutosPendientesOCosechados
  | productosForestalesEIndustriasAgricolas
  | maquinariasYAperosAgricolas
  | bienInmuebleSinDestinoAgricola
  deriving DecidableEq, Repr, BEq

inductive BienPrendaIndustrialArt641 where
  | maquinariasIndustriales
  | instalacionesExplotacionIndustrial
  | herramientasYUtensiliosIndustriales
  | elementosTrabajoIndustrial
  | animalesServicioIndustrial
  | productosTransformadosIndustrialmente
  | bienAjenoAIndustria
  deriving DecidableEq, Repr, BEq

inductive ModalidadFianzaArt662 where
  | subsidiaria
  | solidaria
  deriving DecidableEq, Repr, BEq

inductive ObligacionFactoringArt667 where
  | gestionarCobroCreditos
  | financiarProveedor
  | asumirRiesgoInsolvenciaDeudores
  deriving DecidableEq, Repr, BEq

inductive ObligacionOperadorLogisticoArt689 where
  | embalajeYControl
  | licenciasYAutorizaciones
  | transportePlataforma
  | transporteInterior
  | formalidadesAduaneras
  | manipulacionOrigenDestino
  | transportePrincipal
  | gestionSeguros
  | entrega
  deriving DecidableEq, Repr, BEq

inductive ModalidadPrestacionSeguroArt690 where
  | indemnizarPerdidaODano
  | pagarCapitalORenta
  deriving DecidableEq, Repr, BEq

structure ElementosEsencialesSeguroArt691 where
  nombreAsegurador : Bool
  nombreSolicitanteOTomador : Bool
  interesAsegurable : Bool
  riesgoAsegurable : Bool
  primaOPrecio : Bool
  obligacionPagoAsegurador : Bool
  montoOLimiteResponsabilidad : Bool
  deriving DecidableEq, Repr, BEq

inductive CalidadParteSeguroArt692 where
  | aseguradorAutorizadoEcuador
  | solicitanteOTomador
  | asegurado
  | beneficiario
  deriving DecidableEq, Repr, BEq

structure DatosPolizaArt699 where
  nombreDomicilioAsegurador : Bool
  nombresDomiciliosPartes : Bool
  calidadSolicitante : Bool
  identificacionPersonaOCosa : Bool
  vigenciaFechasHoras : Bool
  sumaAseguradaOModoPrecisar : Bool
  primaYFormaPago : Bool
  riesgosTomados : Bool
  fechaCelebracion : Bool
  esParametrico : Bool
  eventoDesencadenanteParametrico : Bool
  parametrosActivacionYEsquemaPago : Bool
  deriving DecidableEq, Repr, BEq

inductive CasoMeritoEjecutivoPolizaArt704 where
  | vidaDotalPlazoCumplido
  | vidaValoresRescate
  | fianzaConformeLey
  | otroSeguroComun
  deriving DecidableEq, Repr, BEq

inductive ClasificacionSeguroArt707 where
  | personas
  | generalDanos
  | generalPatrimonial
  deriving DecidableEq, Repr, BEq

inductive EstadoCoberturaPrimaArt713 where
  | vigenteAlDia
  | enMoraConCobertura
  | coberturaSuspendida
  | terminacionAutomatica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 632–689: Prendas, Fianza, Factoring, Servicios, Logística)
-- ============================================================================

/-- Art. 632 CCom: vencido el plazo de la obligación prendaria, el acreedor puede ejercer
    la acción de ejecución conforme el COGEP. -/
def accionEjecucionPrendaProcedeArt632 (plazoObligacionVencido obligacionIncumplida : Bool) : Bool :=
  plazoObligacionVencido && obligacionIncumplida

/-- Art. 633 CCom: la subasta procede una vez vencidos los `3` días posteriores a la
    publicación del aviso (con designación y avalúo); distribución entre deuda/gastos/intereses
    y devolución del excedente al deudor. -/
def plazoEsperaSubastaDiasArt633 : Dias := ⟨3⟩

def subastaPrendaValidaArt633
    (contieneDesignacionYAvaluo : Bool) (diasDesdePublicacion : Dias) : Bool :=
  contieneDesignacionYAvaluo && decide (diasDesdePublicacion.valor > plazoEsperaSubastaDiasArt633.valor)

def excedenteSubastaDeudorArt633 (productoSubasta deudaGastosEIntereses : CentavosUSD) : CentavosUSD :=
  ⟨productoSubasta.valor - deudaGastosEIntereses.valor⟩

/-- Art. 636 CCom: nulidad absoluta de toda cláusula que autorice al acreedor a apropiarse
    de la prenda o disponer de ella fuera del procedimiento legal. -/
def clausulaApropiacionPrendaValidaArt636 (autorizaApropiacionODisposicionIrregular : Bool) : Bool :=
  !autorizaApropiacionODisposicionIrregular

/-- Art. 637 CCom: en prenda agrícola e industrial los bienes permanecen en poder del deudor. -/
def esPrendaConTenenciaDeudorArt637 (esAgricolaOIndustrial bienesEnPoderDeudor : Bool) : Bool :=
  esAgricolaOIndustrial && bienesEnPoderDeudor

/-- Art. 638 CCom: definición de "muebles" en la sección como bienes factibles de prenda agrícola. -/
def esMueblePrendaAgricolaArt638 (factiblePrendaAgricola : Bool) : Bool :=
  factiblePrendaAgricola

/-- Art. 639 CCom: catálogo taxativo de bienes susceptibles de prenda agrícola. -/
def bienAdmitePrendaAgricolaArt639 (b : BienPrendaAgricolaArt639) : Bool :=
  match b with
  | .bienInmuebleSinDestinoAgricola => false
  | _ => true

/-- Art. 640 CCom: inclusión en prenda agrícola de cualquier otro género o especie animal
    debidamente individualizable por lote, depósito, piscina o reservorio. -/
def especieAnimalPrendaAgricolaValidaArt640
    (puedeCriarseCultivarseDesarrollarse identificablePorLoteOReservorio : Bool) : Bool :=
  puedeCriarseCultivarseDesarrollarse && identificablePorLoteOReservorio

/-- Art. 641 CCom: catálogo taxativo de bienes susceptibles de prenda industrial. -/
def bienAdmitePrendaIndustrialArt641 (b : BienPrendaIndustrialArt641) : Bool :=
  match b with
  | .bienAjenoAIndustria => false
  | _ => true

/-- Art. 642 CCom: prenda sobre frutos no cosechados o inmuebles por destino exige permiso
    del acreedor hipotecario si la finca está hipotecada, salvo prenda anterior a la hipoteca. -/
def prendaSobreInmueblePorDestinoValidaArt642
    (fincaHipotecada prendaAnteriorAHipoteca permisoAcreedorHipotecario : Bool) : Bool :=
  !fincaHipotecada || prendaAnteriorAHipoteca || permisoAcreedorHipotecario

/-- Art. 643 CCom: formalidad escrita (escritura pública o documento privado reconocido) e
    inscripción en todos los cantones respectivos; eficacia solo desde fecha de registro. -/
def contratoPrendaAgricolaIndustrialEficazArt643
    (constaPorEscritoIndividualizado inscritoEnTodosCantones : Bool) : Bool :=
  constaPorEscritoIndividualizado && inscritoEnTodosCantones

/-- Art. 644 CCom: individualización registral del ganado (marca/señal, clase, edad, sexo,
    calidad y número) o de otras especies por ubicación, características y volumen. -/
def individualizacionEspeciesPrendaValidaArt644
    (esGanado tieneMarcaRegistradaYDatosGanado tieneUbicacionYVolumenProyectado : Bool) : Bool :=
  if esGanado then tieneMarcaRegistradaYDatosGanado
  else tieneUbicacionYVolumenProyectado

/-- Art. 645 CCom: transferencia del crédito prendario exige constancia firmada, notificación
    al deudor e inscripción en el registro cantonal correspondiente. -/
def cesionCreditoPrendarioEficazArt645
    (constanciaFirmadaConCesionario notificadoAlDeudor registradaTransferencia : Bool) : Bool :=
  constanciaFirmadaConCesionario && notificadoAlDeudor && registradaTransferencia

/-- Art. 646 CCom: pago anticipado de la obligación prendaria cubriendo capital, intereses
    debidos e interés de `1` mes adicional (o por consignación ante rehúso). -/
def mesesInteresAdicionalPrepagoArt646 : Meses := ⟨1⟩

def extincionAnticipadaPrendaValidaArt646
    (capitalEInteresesDebidosPagados : Bool) (mesesInteresAdicionalPagados : Meses)
    (acreedorRehusaYConsigna : Bool) : Bool :=
  (capitalEInteresesDebidosPagados || acreedorRehusaYConsigna) &&
  decide (mesesInteresAdicionalPagados.valor ≥ mesesInteresAdicionalPrepagoArt646.valor)

/-- Art. 647 CCom: cancelación de la inscripción registral con documento anotado como
    cancelado o sentencia ejecutoriada que declare extinguida la deuda. -/
def cancelacionRegistralPrendaProcedeArt647
    (contratoConAnotacionCancelado sentenciaEjecutoriadaExtincion : Bool) : Bool :=
  contratoConAnotacionCancelado || sentenciaEjecutoriadaExtincion

/-- Art. 648 CCom: prescripción del derecho del acreedor prendario en `2` años desde el
    vencimiento; prescrito el derecho subsiste el crédito sin privilegio prendario. -/
def aniosPrescripcionPrendaArt648 : Anios := ⟨2⟩

def derechoPrendarioVigenteArt648 (aniosDesdeVencimiento : Anios) : Bool :=
  decide (aniosDesdeVencimiento.valor < aniosPrescripcionPrendaArt648.valor)

def creditoSubsisteSinPrivilegioArt648 (derechoPrendarioPrescrito creditoNoPrescritoCivilmente : Bool) : Bool :=
  derechoPrendarioPrescrito && creditoNoPrescritoCivilmente

/-- Art. 649 CCom: obligación de cuidado del deudor hasta cosecha/aumento/cancelación y
    derecho del acreedor a exigir mejora de prenda o seguridad equivalente si se deteriora. -/
def deudorCumpleCuidadoOMejoraPrendaArt649
    (cuidaObjetosHastaCancelacion deterioroInsuficiente mejoroPrendaOSeguridadEquivalente : Bool) : Bool :=
  cuidaObjetosHastaCancelacion && (!deterioroInsuficiente || mejoroPrendaOSeguridadEquivalente)

/-- Art. 650 CCom: póliza de seguro exigida por el acreedor debe extenderse a su favor para
    reembolso de préstamo, intereses y gastos. -/
def polizaPrendaAFavorAcreedorValidaArt650
    (acreedorExigioSeguro polizaAFavorAcreedor : Bool) : Bool :=
  !acreedorExigioSeguro || polizaAFavorAcreedor

/-- Art. 651 CCom: el deudor puede vender bienes empeñados dando aviso al comprador, pero no
    puede entregarlos sin consentimiento escrito del acreedor o cancelación total de la deuda. -/
def ventaYEntregaBienPrendadoLicitaArt651
    (dioAvisoAlComprador entregaRealizada consentimientoEscritoAcreedor deudaCancelada : Bool) : Bool :=
  dioAvisoAlComprador && (!entregaRealizada || consentimientoEscritoAcreedor || deudaCancelada)

/-- Art. 652 CCom: prohibición de remover objetos empeñados del lugar de explotación sin
    consentimiento del acreedor, salvo remoción temporal de animales o vehículos en labores. -/
def remocionBienEmpenadoPermitidaArt652
    (consentimientoAcreedor esAnimalOVehiculoLaborTemporal : Bool) : Bool :=
  consentimientoAcreedor || esAnimalOVehiculoLaborTemporal

/-- Art. 653 CCom: derecho de inspección del acreedor (con auxilio de Fuerza Pública si rehúsa),
    siendo los gastos de cuenta del acreedor. -/
def inspeccionPrendaProcedeArt653 (esAcreedorORepresentante gastosCargoAcreedor : Bool) : Bool :=
  esAcreedorORepresentante && gastosCargoAcreedor

/-- Art. 654 CCom: enajenación o traspaso de tenencia de finca requiere consentimiento escrito
    y registrado; el secuestro caduca si no se pide remate dentro de `15` días desde el vencimiento. -/
def plazoCaducidadSecuestroDiasArt654 : Dias := ⟨15⟩

def enajenacionFincaConPrendaValidaArt654 (consentimientoEscritoRegistradoAcreedor : Bool) : Bool :=
  consentimientoEscritoRegistradoAcreedor

def secuestroPrendaVigenteArt654 (solicitoRemate : Bool) (diasDesdeVencimiento : Dias) : Bool :=
  solicitoRemate && decide (diasDesdeVencimiento.valor ≤ plazoCaducidadSecuestroDiasArt654.valor)

/-- Art. 655 CCom: inembargabilidad de objetos empeñados por otros acreedores, salvo prenda o
    hipoteca constituida por contrato anterior. -/
def embargabilidadPorOtroAcreedorArt655 (tienePrendaOHipotecaAnterior : Bool) : Bool :=
  tienePrendaOHipotecaAnterior

/-- Art. 656 CCom: ante impago al vencimiento procede ejecución COGEP y embargo de sementeras,
    animales, máquinas o árboles cuando frutos o aumentos no se han cosechado o realizado. -/
def ejecucionYEmbargoFrutosProcedeArt656
    (creditoImpagoVencido frutosNoCosechadosOAumentosPendientes : Bool) : Bool :=
  creditoImpagoVencido && frutosNoCosechadosOAumentosPendientes

/-- Art. 657 CCom: pago preferente con el producto de la prenda; sobre otros bienes del deudor
    el acreedor remata sin preferencia prendaria. -/
def tienePreferenciaSobreOtrosBienesArt657 (esProductoDePrenda : Bool) : Bool :=
  esProductoDePrenda

/-- Art. 658 CCom: concurrencia de créditos sobre una prenda se paga según orden de inscripción. -/
def tienePrioridadInscripcionPrendaArt658 (ordenInscripcionA ordenInscripcionB : Nat) : Bool :=
  decide (ordenInscripcionA < ordenInscripcionB)

/-- Art. 659 CCom: tercería de dominio sobre cosas dadas en prenda requiere acompañar título
    que compruebe plenamente el dominio, caso contrario se rechaza de plano. -/
def terceriaPrendaAdmisibleArt659 (acompaniaTituloDominioPleno : Bool) : Bool :=
  acompaniaTituloDominioPleno

/-- Art. 660 CCom: el acreedor que administra finca o establecimiento en prenda pretoria
    percibe el honorario fijado por el juez. -/
def percibeHonorarioPrendaPretoriaArt660 (administraEnPrendaPretoria honorarioFijadoPorJuez : Bool) : Bool :=
  administraEnPrendaPretoria && honorarioFijadoPorJuez

/-- Art. 662 CCom: definición de fianza como garantía personal subsidiaria o solidaria. -/
def esFianzaValidaArt662 (mod : ModalidadFianzaArt662) (convencionExpresaPorTercero : Bool) : Bool :=
  match mod with
  | .subsidiaria => convencionExpresaPorTercero
  | .solidaria => convencionExpresaPorTercero

/-- Art. 663 CCom: la fianza es mercantil si garantiza una obligación mercantil, aun si el
    fiador no es comerciante. -/
def esFianzaMercantilArt663 (aseguraObligacionMercantil _fiadorEsComerciante : Bool) : Bool :=
  aseguraObligacionMercantil

/-- Art. 664 CCom: el contrato de fianza debe celebrarse necesariamente por escrito,
    cualquiera sea su importe. -/
def formaFianzaValidaArt664 (celebradoPorEscrito : Bool) (_importe : CentavosUSD) : Bool :=
  celebradoPorEscrito

/-- Art. 665 CCom: facultad del fiador de estipular una retribución por su responsabilidad. -/
def retribucionFiadorPermitidaArt665 (estipuladaEnContrato : Bool) : Bool :=
  estipuladaEnContrato

/-- Art. 666 CCom: el fiador mercantil responde solidariamente y no goza de beneficio de excusión ni
    división salvo pacto expreso (`!pactoBeneficioExcursionYDivision`). -/
def responsabilidadFiadorMercantilArt666
    (esSolidario : Bool) (pactoBeneficioExcursionYDivision : Bool) : Bool :=
  esSolidario && !pactoBeneficioExcursionYDivision

/-- Art. 667 CCom: contrato de factoring celebrado por compañía autorizada con cesión de
    títulos/facturas y al menos una de las tres obligaciones legales. -/
def esOperacionFactoringValidaArt667
    (companiaComercioAutorizada titulosCedidos : Bool) (ob : ObligacionFactoringArt667) : Bool :=
  match ob with
  | .gestionarCobroCreditos => companiaComercioAutorizada && titulosCedidos
  | .financiarProveedor => companiaComercioAutorizada && titulosCedidos
  | .asumirRiesgoInsolvenciaDeudores => companiaComercioAutorizada && titulosCedidos

/-- Art. 668 CCom: contrato de factoring por escrito, con títulos debidamente cedidos y
    determinación de montos y términos de adelanto. -/
def contratoFactoringFormalizadoArt668
    (constaPorEscrito titulosDebidamenteCedidos montosYTerminosFijados : Bool) : Bool :=
  constaPorEscrito && titulosDebidamenteCedidos && montosYTerminosFijados

/-- Art. 669 CCom: exoneración del cedente respecto a identificación del deudor, salvo dolo. -/
def cedenteExoneradoIdentificacionArt669 (contratoYCesionSuscritos doloDemostrado : Bool) : Bool :=
  contratoYCesionSuscritos && !doloDemostrado

/-- Art. 670 CCom: cesión de cauciones específicas anotadas y límite de cauciones abiertas
    al monto negociado en factoring más intereses, gastos y honorarios judiciales. -/
def caucionFactoringCubiertaArt670
    (esCaucionAbierta anotadaCesion : Bool)
    (montoReclamado montoNegociadoMasAccesorios : CentavosUSD) : Bool :=
  if esCaucionAbierta then decide (montoReclamado.valor ≤ montoNegociadoMasAccesorios.valor)
  else anotadaCesion

/-- Art. 671 CCom: las operaciones de factoring se entienden efectuadas sin recurso, salvo pacto. -/
def factoringEsSinRecursoArt671 (pactoConRecurso : Bool) : Bool :=
  !pactoConRecurso

/-- Art. 672 CCom: no constituye factoring el simple encargo a un tercero de gestión de cobro. -/
def esMeroEncargoCobroNoFactoringArt672 (soloEncargoGestionCobro : Bool) : Bool :=
  !soloEncargoGestionCobro

/-- Art. 673 CCom: definición de prestación de servicios mercantiles a cambio de dinero. -/
def esContratoServicioMercantilArt673
    (prestadorEmpresario contraprestacionDinero mediosOrganizados : Bool) : Bool :=
  prestadorEmpresario && contraprestacionDinero && mediosOrganizados

/-- Art. 674 CCom: obligación de resultados en servicios mercantiles vs de medios (CC) en
    servicios profesionales. -/
def esObligacionResultadosMercantilArt674 (esServicioProfesional : Bool) : Bool :=
  !esServicioProfesional

/-- Art. 675 CCom: prestación del servicio en la forma ofrecida y según instrucciones del solicitante. -/
def prestacionConformeOfertaArt675 (cumpleFormaOfrecida sigueInstruccionesSolicitante : Bool) : Bool :=
  cumpleFormaOfrecida && sigueInstruccionesSolicitante

/-- Art. 676 CCom: subcontratación autorizada no exime de responsabilidad al prestador frente al ordenante. -/
def prestadorResponsableSubcontratacionArt676 (_autorizoSubcontratar : Bool) : Bool :=
  true

/-- Art. 677 CCom: exigibilidad de retribución en servicios continuos (períodos pactados) o
    en servicio único (al cumplirse). -/
def retribucionServicioExigibleArt677
    (esServicioContinuo periodoPactadoVencido servicioUnicoCumplido : Bool) : Bool :=
  if esServicioContinuo then periodoPactadoVencido
  else servicioUnicoCumplido

/-- Art. 678 CCom: terminación unilateral de servicios continuos sin plazo fijo prestados por
    `2` o más meses mediante aviso con `10` días de anticipación, salvo deducción de naturaleza. -/
def mesesMinServiciosContinuosArt678 : Meses := ⟨2⟩
def diasPreavisoTerminacionArt678 : Dias := ⟨10⟩

def terminacionServicioContinuoValidaArt678
    (sinPlazoFijoDeducible : Bool) (mesesPrestacion : Meses) (diasAnticipacion : Dias) : Bool :=
  sinPlazoFijoDeducible &&
  decide (mesesPrestacion.valor ≥ mesesMinServiciosContinuosArt678.valor) &&
  decide (diasAnticipacion.valor ≥ diasPreavisoTerminacionArt678.valor)

/-- Art. 679 CCom: desistimiento unilateral del solicitante resarciendo gastos, servicios
    realizados y precio de los servicios pactados pendientes. -/
def montoIndemnizacionDesistimientoArt679
    (gastosIncurridos precioRealizados precioPactadosPendientes : CentavosUSD) : CentavosUSD :=
  ⟨gastosIncurridos.valor + precioRealizados.valor + precioPactadosPendientes.valor⟩

/-- Art. 680 CCom: finalización por cambio sustancial de condiciones personales consideradas,
    con aviso previo de `10` días, salvo pacto en contrario. -/
def diasPreavisoCambioCondicionesArt680 : Dias := ⟨10⟩

def terminacionPorCambioCondicionesValidaArt680
    (cambioSustancialCondicionesConsideradas pactoEnContrario : Bool) (diasAvisoPrevio : Dias) : Bool :=
  cambioSustancialCondicionesConsideradas && !pactoEnContrario &&
  decide (diasAvisoPrevio.valor ≥ diasPreavisoCambioCondicionesArt680.valor)

/-- Art. 681 CCom: extinción del contrato por muerte del prestador natural o disolución de
    persona jurídica prestadora. -/
def contratoServicioExtinguidoArt681
    (esPersonaNatural fallecioPrestador disueltaPersonaJuridica : Bool) : Bool :=
  if esPersonaNatural then fallecioPrestador else disueltaPersonaJuridica

/-- Art. 682 CCom: definición de contrato de operación logística a cambio de precio. -/
def esContratoOperacionLogisticaArt682 (organizaControlaInventarioORequerimientos precioPactado : Bool) : Bool :=
  organizaControlaInventarioORequerimientos && precioPactado

/-- Art. 683 CCom: propiedad o tenencia de lugar físico por parte del operador logístico. -/
def operadorTieneInstalacionValidaArt683 (tienePropiedadOTenenciaLugarFisico : Bool) : Bool :=
  tienePropiedadOTenenciaLugarFisico

/-- Art. 684 CCom: celebración por escrito (acreditable por mensaje de datos) para evento único
    o sucesión continua. -/
def contratoLogisticoValidoArt684 (constaPorEscrito acrediteMensajeDatos : Bool) : Bool :=
  constaPorEscrito || acrediteMensajeDatos

/-- Art. 685 CCom: determinación del alcance por especificación contractual o cruce de solicitud. -/
def alcanceOperacionLogisticaDeterminadoArt685
    (especificadoEnContrato cruceInformacionSolicitud : Bool) : Bool :=
  especificadoEnContrato || cruceInformacionSolicitud

/-- Art. 686 CCom: responsabilidad del operador logístico durante custodia por pérdidas, faltas,
    averías, daños o retrasos, salvo ausencia de culpa, fuerza mayor o caso fortuito. -/
def operadorLogisticoResponsableArt686
    (bajoCustodia huboDanoORetraso ausenciaCulpa fuerzaMayorOCasoFortuito : Bool) : Bool :=
  bajoCustodia && huboDanoORetraso && !ausenciaCulpa && !fuerzaMayorOCasoFortuito

/-- Art. 687 CCom: deber del operador de cerciorarse del cumplimiento de seguridad vial/transporte
    sin responsabilidad para el solicitante. -/
def operadorCumpleSeguridadTransporteArt687
    (verificaDisposicionesSeguridadYTransito sinResponsabilidadSolicitante : Bool) : Bool :=
  verificaDisposicionesSeguridadYTransito && sinResponsabilidadSolicitante

/-- Art. 688 CCom: deber del operador logístico en importaciones de verificar documentos
    aduaneros y de importación en regla. -/
def cumpleControlAduaneroLogisticoArt688
    (implicaRecepcionImportacion documentosAduanerosEnRegla : Bool) : Bool :=
  !implicaRecepcionImportacion || documentosAduanerosEnRegla

/-- Art. 689 CCom: catálogo de obligaciones pactables del operador logístico. -/
def obligacionLogisticaPactadaValidaArt689 (ob : ObligacionOperadorLogisticoArt689) (pactada : Bool) : Bool :=
  match ob with
  | .embalajeYControl => pactada
  | .licenciasYAutorizaciones => pactada
  | .transportePlataforma => pactada
  | .transporteInterior => pactada
  | .formalidadesAduaneras => pactada
  | .manipulacionOrigenDestino => pactada
  | .transportePrincipal => pactada
  | .gestionSeguros => pactada
  | .entrega => pactada

-- ============================================================================
-- 3. Reglas ejecutables puras y totales (Arts. 690–736: Contrato de Seguro)
-- ============================================================================

/-- Art. 690 CCom: definición del contrato de seguro (indemnización de daño o pago de capital/renta). -/
def esContratoSeguroArt690 (primaPactada : Bool) (mod : ModalidadPrestacionSeguroArt690) : Bool :=
  match mod with
  | .indemnizarPerdidaODano => primaPactada
  | .pagarCapitalORenta => primaPactada

/-- Art. 691 CCom: nulidad absoluta del contrato de seguro por falta de cualquiera de sus 7
    elementos esenciales. -/
def contratoSeguroEsencialmenteValidoArt691 (e : ElementosEsencialesSeguroArt691) : Bool :=
  e.nombreAsegurador && e.nombreSolicitanteOTomador && e.interesAsegurable &&
  e.riesgoAsegurable && e.primaOPrecio && e.obligacionPagoAsegurador &&
  e.montoOLimiteResponsabilidad

/-- Art. 692 CCom: habilitación de sujetos del seguro (asegurador persona jurídica autorizada
    en Ecuador; posibilidad de reunir calidades de solicitante, asegurado y beneficiario). -/
def sujetoSeguroHabilitadoArt692 (c : CalidadParteSeguroArt692) (autorizadoOperarEcuador : Bool) : Bool :=
  match c with
  | .aseguradorAutorizadoEcuador => autorizadoOperarEcuador
  | .solicitanteOTomador => true
  | .asegurado => true
  | .beneficiario => true

/-- Art. 693 CCom: riesgo asegurable como evento incierto independiente de voluntad exclusiva,
    excluyendo hechos ciertos (salvo muerte) e imposibles, y admitiendo paramétricos JPRFM. -/
def esRiesgoAsegurableArt693
    (eventoIncierto dependeVoluntadExclusiva esMuerte esImposible esParametricoAutorizado : Bool) : Bool :=
  if esParametricoAutorizado then !esImposible
  else (eventoIncierto || esMuerte) && !dependeVoluntadExclusiva && !esImposible

/-- Art. 694 CCom: interés asegurable lícito estimable en dinero, o sobre vida y salud. -/
def tieneInteresAsegurableArt694
    (esLicito estimableEnDinero sobreVidaOSalud : Bool) : Bool :=
  esLicito && (estimableEnDinero || sobreVidaOSalud)

/-- Art. 695 CCom: definición de siniestro como ocurrencia del riesgo reconocido en contrato. -/
def esSiniestroSeguroArt695 (eventoOcurrido reconocidoEnContrato : Bool) : Bool :=
  eventoOcurrido && reconocidoEnContrato

/-- Art. 696 CCom: consensualidad del seguro, prohibición de prueba exclusivamente testimonial
    y prohibición absoluta de aceptación tácita por silencio del asegurado. -/
def perfeccionamientoYPruebaSeguroValidoArt696
    (consentimientoExpreso soloPruebaTestimonial soloSilencioAsegurado : Bool) : Bool :=
  consentimientoExpreso && !soloPruebaTestimonial && !soloSilencioAsegurado

/-- Art. 697 CCom: emisión de la póliza dentro de `3` días desde el perfeccionamiento;
    presunción de cobertura aprobada si el siniestro ocurre antes de la emisión. -/
def terminoEmisionPolizaDiasArt697 : Dias := ⟨3⟩

def emisionPolizaEnTerminoArt697
    (diasDesdePerfeccionamiento : Dias) (enCastellanoLegibleUniforme : Bool) : Bool :=
  enCastellanoLegibleUniforme && decide (diasDesdePerfeccionamiento.valor ≤ terminoEmisionPolizaDiasArt697.valor)

def presuncionCoberturaPreviaPolizaArt697
    (contratoPerfeccionado siniestroAntesDeEmision ramoAprobado : Bool) : Bool :=
  contratoPerfeccionado && siniestroAntesDeEmision && ramoAprobado

/-- Art. 698 CCom: inicio inmediato de cobertura tras perfeccionamiento en defecto de pacto o ley. -/
def coberturaInmediataAplicaArt698 (contratoPerfeccionado hayEstipulacionOLeyDistinta : Bool) : Bool :=
  contratoPerfeccionado && !hayEstipulacionOLeyDistinta

/-- Art. 699 CCom: contenido obligatorio mínimo de la póliza (9 datos generales y 3 adicionales
    para seguros paramétricos). -/
def polizaContieneDatosObligatoriosArt699 (d : DatosPolizaArt699) : Bool :=
  let base :=
    d.nombreDomicilioAsegurador && d.nombresDomiciliosPartes && d.calidadSolicitante &&
    d.identificacionPersonaOCosa && d.vigenciaFechasHoras && d.sumaAseguradaOModoPrecisar &&
    d.primaYFormaPago && d.riesgosTomados && d.fechaCelebracion
  if d.esParametrico then
    base && d.eventoDesencadenanteParametrico && d.parametrosActivacionYEsquemaPago
  else base

/-- Art. 700 CCom: integración documental de la póliza y exigencia de aceptación previa y
    expresa del asegurado para renovaciones. -/
def documentoIntegraPolizaValidoArt700
    (firmadoPorTomador indicaIdentidadContrato esRenovacion aceptacionPreviaExpresa : Bool) : Bool :=
  firmadoPorTomador && indicaIdentidadContrato && (!esRenovacion || aceptacionPreviaExpresa)

/-- Art. 701 CCom: medios de contacto físicos/telemáticos/electrónicos de aseguradora y
    medios de contacto de beneficiarios en seguros de vida. -/
def polizaCumpleMediosContactoArt701
    (tieneContactoAseguradora esSeguroVida tieneContactoBeneficiarios : Bool) : Bool :=
  tieneContactoAseguradora && (!esSeguroVida || tieneContactoBeneficiarios)

/-- Art. 702 CCom: pólizas flotantes o abiertas con condiciones generales y declaraciones posteriores. -/
def polizaFlotanteValidaArt702 (describeCondicionesGenerales declaracionPosteriorEnAnexoOCertificado : Bool) : Bool :=
  describeCondicionesGenerales && declaracionPosteriorEnAnexoOCertificado

/-- Art. 703 CCom: cesión de póliza nominativa exige aceptación previa del asegurador; oponibilidad
    de excepciones frente al cesionario o endosatario. -/
def cesionPolizaEficazArt703 (esNominativa aceptacionPreviaAsegurador : Bool) : Bool :=
  !esNominativa || aceptacionPreviaAsegurador

/-- Art. 704 CCom: mérito ejecutivo exclusivo de pólizas en los 3 supuestos taxativos. -/
def polizaTieneMeritoEjecutivoArt704 (c : CasoMeritoEjecutivoPolizaArt704) : Bool :=
  match c with
  | .vidaDotalPlazoCumplido => true
  | .vidaValoresRescate => true
  | .fianzaConformeLey => true
  | .otroSeguroComun => false

/-- Art. 705 CCom: claridad obligatoria de riesgos cubiertos y excluidos en el contrato o póliza. -/
def riesgosClaramenteExpresadosArt705 (cubiertosYExcluidosClaros : Bool) : Bool :=
  cubiertosYExcluidosClaros

/-- Art. 706 CCom: inasegurabilidad del dolo, actos meramente potestativos y sanciones penales/policiales. -/
def objetoSeguroLicitoArt706
    (cubreDoloAsegurado cubreActosMeramentePotestativos cubreSancionPenalOPolicial : Bool) : Bool :=
  !cubreDoloAsegurado && !cubreActosMeramentePotestativos && !cubreSancionPenalOPolicial

/-- Art. 707 CCom: clasificación legal de seguros (personas vs generales de daños o patrimoniales). -/
def esClasificacionSeguroValidaArt707 (c : ClasificacionSeguroArt707) : Bool :=
  match c with
  | .personas => true
  | .generalDanos => true
  | .generalPatrimonial => true

/-- Art. 708 CCom: seguro a nombre ajeno sin poder puede ratificarse aun tras el siniestro;
    solicitante responde de obligaciones hasta ratificación o impugnación. -/
def seguroANombreAjenoEficazArt708 (ratificadoPorInteresado impugnadoPorTercero : Bool) : Bool :=
  ratificadoPorInteresado && !impugnadoPorTercero

/-- Art. 709 CCom: seguro por cuenta ajena; el solicitante requiere consentimiento expreso del
    asegurado para ejercer derechos derivados del contrato. -/
def ejercicioDerechosCuentaAjenaArt709 (esAsegurado tieneConsentimientoExpresoAsegurado : Bool) : Bool :=
  esAsegurado || tieneConsentimientoExpresoAsegurado

/-- Art. 710 CCom: declaración objetiva del estado de riesgo; nulidad relativa por reticencia o
    falsedad salvo saneamiento por conocimiento o aceptación previa del asegurador. -/
def declaracionRiesgoSaneadaOValidaArt710
    (reticenciaOFalsedadInfluente aseguradorConociaOAcepto : Bool) : Bool :=
  !reticenciaOFalsedadInfluente || aseguradorConociaOAcepto

/-- Art. 711 CCom: retención de prima devengada por el tiempo transcurrido en caso de terminación
    o rescisión por vicios de declaración, previa notificación al asegurado. -/
def aseguradorRetienePrimaDevengadaArt711 (terminadoPorVicioDeclaracion notificoAlAsegurado : Bool) : Bool :=
  terminadoPorVicioDeclaracion && notificoAlAsegurado

/-- Art. 712 CCom: notificación de agravamiento de riesgo en `10` días hábiles si depende de
    arbitrio propio o `5` días si es ajeno; excluida salud en seguros de personas. -/
def diasAvisoAgravamientoPropioArt712 : Dias := ⟨10⟩
def diasAvisoAgravamientoAjenoArt712 : Dias := ⟨5⟩

def notificacionAgravamientoValidaArt712
    (esSeguroPersonasSobreSalud dependePropioArbitrio : Bool) (diasAviso : Dias) : Bool :=
  if esSeguroPersonasSobreSalud then true
  else if dependePropioArbitrio then decide (diasAviso.valor ≤ diasAvisoAgravamientoPropioArt712.valor)
  else decide (diasAviso.valor ≤ diasAvisoAgravamientoAjenoArt712.valor)

/-- Art. 713 CCom: pago de prima en `30` días desde perfeccionamiento; cobertura en mora por `30`
    días, suspensión luego y terminación automática si mora supera `60` días. -/
def plazoPagoPrimaDiasArt713 : Dias := ⟨30⟩
def diasGraciaCoberturaMoraArt713 : Dias := ⟨30⟩
def diasMoraTerminacionAutomaticaArt713 : Dias := ⟨60⟩

def pagoPrimaInicialEnPlazoArt713 (diasDesdePerfeccionamiento plazoMayorAcordado : Dias) : Bool :=
  let limite := max plazoPagoPrimaDiasArt713.valor plazoMayorAcordado.valor
  decide (diasDesdePerfeccionamiento.valor ≤ limite)

def estadoCoberturaPorPrimaArt713 (enMora : Bool) (diasMora : Dias) : EstadoCoberturaPrimaArt713 :=
  if !enMora then .vigenteAlDia
  else if diasMora.valor ≤ diasGraciaCoberturaMoraArt713.valor then .enMoraConCobertura
  else if diasMora.valor ≤ diasMoraTerminacionAutomaticaArt713.valor then .coberturaSuspendida
  else .terminacionAutomatica

/-- Art. 714 CCom: derecho del asegurador a exigir prima devengada y gastos de expedición tras
    declaratoria de terminación. -/
def exigiblePrimaDevengadaTrasTerminacionArt714 (terminacionDeclarada : Bool) : Bool :=
  terminacionDeclarada

/-- Art. 715 CCom: reducción proporcional de prima por disminución del riesgo oportunamente notificada. -/
def procedeReduccionPrimaArt715 (disminucionRiesgo notificoOportunamente : Bool) : Bool :=
  disminucionRiesgo && notificoOportunamente

/-- Art. 716 CCom: entrega válida de prima a intermediario; obligación de este de entregarla al
    asegurador dentro de `2` días (condición para cobrar comisión). -/
def plazoEntregaPrimaIntermediarioDiasArt716 : Dias := ⟨2⟩

def entregaPrimaIntermediarioEnPlazoArt716 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ plazoEntregaPrimaIntermediarioDiasArt716.valor)

def intermediarioPuedeCobrarComisionArt716 (entregoPrimaAlAsegurador : Bool) : Bool :=
  entregoPrimaAlAsegurador

/-- Art. 717 CCom: terminación unilateral por asegurado libremente y por asegurador solo en casos
    legales o liquidación (excluido seguro de vida), mediante notificación escrita/electrónica. -/
def terminacionUnilateralSeguroValidaArt717
    (esSeguroVida solicitaAsegurado causalLegalOLiquidacion notificoPorEscrito : Bool) : Bool :=
  !esSeguroVida && notificoPorEscrito && (solicitaAsegurado || causalLegalOLiquidacion)

/-- Art. 718 CCom: aviso de siniestro en `5` días hábiles (ampliable, con exención por fuerza
    mayor), intermediario en el mismo día, y `3` años para beneficiario de seguro de vida. -/
def diasAvisoSiniestroArt718 : Dias := ⟨5⟩
def aniosAvisoSiniestroVidaArt718 : Anios := ⟨3⟩

def avisoSiniestroEnPlazoArt718
    (esSeguroVida imposibilidadFuerzaMayor : Bool)
    (diasAviso plazoAmpliado : Dias) (aniosAvisoVida : Anios) : Bool :=
  if imposibilidadFuerzaMayor then true
  else if esSeguroVida then decide (aniosAvisoVida.valor ≤ aniosAvisoSiniestroVidaArt718.valor)
  else
    let limite := max diasAvisoSiniestroArt718.valor plazoAmpliado.valor
    decide (diasAviso.valor ≤ limite)

/-- Art. 719 CCom: pluralidad de seguros sobre mismo riesgo requiere aviso a todos y limita
    indemnización conjunta al monto del daño, excepto en seguros de vida. -/
def indemnizacionPluralidadSegurosValidaArt719
    (esSeguroVida comunicoATodos : Bool) (sumaCobrada montoDano : CentavosUSD) : Bool :=
  comunicoATodos && (esSeguroVida || decide (sumaCobrada.valor ≤ montoDano.valor))

/-- Art. 720 CCom: obligación de salvamento y mitigación del asegurado (no aplica a seguros de
    personas); reembolso de gastos razonables hasta el tope de la suma asegurada. -/
def reembolsoGastosSalvamentoArt720
    (esSeguroPersonas : Bool) (gastosRazonables sumaAsegurada : CentavosUSD) : CentavosUSD :=
  if esSeguroPersonas then ⟨0⟩
  else ⟨min gastosRazonables.valor sumaAsegurada.valor⟩

/-- Art. 721 CCom: coaseguro acordado entre dos o más aseguradores con autorización del asegurado. -/
def esCoaseguroValidoArt721 (dosOMasAseguradores autorizacionOPeticionAsegurado : Bool) : Bool :=
  dosOMasAseguradores && autorizacionOPeticionAsegurado

/-- Art. 722 CCom: cobertura de siniestro iniciado durante vigencia y consumado después del término,
    pero exclusión del iniciado antes de correr los riesgos. -/
def siniestroEnVigenciaCubiertoArt722
    (inicioAntesDeVigencia inicioEnVigencia consumadoDespuesDeTermino : Bool) : Bool :=
  !inicioAntesDeVigencia && (inicioEnVigencia || (inicioEnVigencia && consumadoDespuesDeTermino))

/-- Art. 723 CCom: carga de prueba del siniestro y cuantía en el asegurado (presunción de caso
    fortuito) y de exclusiones en el asegurador. -/
def cumpleCargaPruebaSiniestroArt723
    (proboSiniestroYCuantia aseguradorProboExclusion : Bool) : Bool :=
  proboSiniestroYCuantia && !aseguradorProboExclusion

/-- Art. 724 CCom: indemnización limitada a los términos del contrato y hasta la suma asegurada. -/
def indemnizacionLimitadaASumaArt724 (montoCalculado sumaAsegurada : CentavosUSD) : CentavosUSD :=
  ⟨min montoCalculado.valor sumaAsegurada.valor⟩

/-- Art. 725 CCom: tres causales de pérdida del derecho al cobro de indemnización por siniestro. -/
def pierdeDerechoIndemnizacionArt725
    (ausenciaSobrevenidaInteres omisionInjustificadaAviso fallaInjustificadaMitigar : Bool) : Bool :=
  ausenciaSobrevenidaInteres || omisionInjustificadaAviso || fallaInjustificadaMitigar

/-- Art. 726 CCom: plazo de `30` días para aceptar o negar motivadamente el reclamo (silencio =
    aceptación tácita) y plazo de `10` días posteriores para efectuar el pago. -/
def plazoPronunciamientoSiniestroDiasArt726 : Dias := ⟨30⟩
def plazoPagoSiniestroDiasArt726 : Dias := ⟨10⟩

def respuestaSiniestroAceptadaArt726
    (aceptoExpresamente negoMotivadamente : Bool) (diasDesdeFormalizacion : Dias) : Bool :=
  if aceptoExpresamente then true
  else if negoMotivadamente && decide (diasDesdeFormalizacion.valor ≤ plazoPronunciamientoSiniestroDiasArt726.valor) then false
  else decide (diasDesdeFormalizacion.valor > plazoPronunciamientoSiniestroDiasArt726.valor)

def pagoSiniestroEnPlazoArt726 (diasDesdeAceptacion : Dias) : Bool :=
  decide (diasDesdeAceptacion.valor ≤ plazoPagoSiniestroDiasArt726.valor)

/-- Art. 727 CCom: restitución de indemnizaciones más intereses si juez competente declara
    reticencia, falsedad o fraude probado por el asegurador. -/
def sancionFraudeReclamoProcedeArt727 (aseguradorProboFraudeOReticencia declaradoPorJuezCompetente : Bool) : Bool :=
  aseguradorProboFraudeOReticencia && declaradoPorJuezCompetente

/-- Art. 728 CCom: fuero territorial: contra asegurador en su domicilio o lugar de emisión de la
    póliza; contra asegurado o beneficiario en el domicilio del demandado. -/
def fueroTerritorialSeguroValidoArt728
    (demandaContraAsegurador enDomicilioDemandado enLugarEmisionPoliza : Bool) : Bool :=
  if demandaContraAsegurador then enDomicilioDemandado || enLugarEmisionPoliza
  else enDomicilioDemandado

/-- Art. 729 CCom: prescripción de acciones del seguro en `3` años desde conocimiento sin
    impedimento, con límite absoluto de `5` años desde ocurrido el siniestro. -/
def aniosPrescripcionOrdinariaSeguroArt729 : Anios := ⟨3⟩
def aniosTopePrescripcionSeguroArt729 : Anios := ⟨5⟩

def accionSeguroVigenteArt729
    (aniosDesdeSiniestro aniosDesdeConocimientoSinImpedimento : Anios) : Bool :=
  decide (aniosDesdeSiniestro.valor ≤ aniosTopePrescripcionSeguroArt729.valor) &&
  decide (aniosDesdeConocimientoSinImpedimento.valor < aniosPrescripcionOrdinariaSeguroArt729.valor)

/-- Art. 730 CCom: interés asegurable en daños (afectación patrimonial directa/indirecta, lícito
    y estimable en dinero). -/
def tieneInteresAsegurableDanosArt730
    (patrimonioAfectable esLicito estimableEnDinero : Bool) : Bool :=
  patrimonioAfectable && esLicito && estimableEnDinero

/-- Art. 731 CCom: concurrencia de intereses asegurables sobre una cosa; indemnización conjunta
    no puede exceder el valor total de la cosa al momento del siniestro. -/
def indemnizacionConcurrenciaInteresesValidaArt731
    (sumaIndemnizaciones valorTotalCosaSiniestro : CentavosUSD) : Bool :=
  decide (sumaIndemnizaciones.valor ≤ valorTotalCosaSiniestro.valor)

/-- Art. 732 CCom: exclusión de avería, merma o pérdida proveniente de vicio propio de la cosa. -/
def cubiertoRespectoVicioPropioArt732 (causaEsVicioPropio : Bool) : Bool :=
  !causaEsVicioPropio

/-- Art. 733 CCom: permanencia del interés asegurable desde asunción del riesgo hasta siniestro;
    su desaparición produce extinción automática del seguro. -/
def seguroDanosSubsistePorInteresArt733 (interesExistenteEnVigenciaYSiniestro : Bool) : Bool :=
  interesExistenteEnVigenciaYSiniestro

/-- Art. 734 CCom: libre estipulación del valor del seguro cuando el interés asegurable no admita
    estimación previa en dinero. -/
def valorSeguroEstipuladoLibrementeValidoArt734
    (imposibleEstimacionPreviaDinero estipuladoPorContratantes : Bool) : Bool :=
  !imposibleEstimacionPreviaDinero || estipuladoPorContratantes

/-- Art. 735 CCom: carácter meramente indemnizatorio del seguro de daños; daño emergente más
    lucro cesante (si pactado expresamente), menos deducible salvo pacto contrario. -/
def calculoIndemnizacionDanosArt735
    (danoEmergente lucroCesante deducible : CentavosUSD)
    (lucroCesantePactadoExpreso pactoSinDeducible : Bool) : CentavosUSD :=
  let bruto := danoEmergente.valor + if lucroCesantePactadoExpreso then lucroCesante.valor else 0
  let desc := if pactoSinDeducible then 0 else deducible.valor
  ⟨bruto - desc⟩

/-- Art. 736 CCom: triple límite de indemnización en seguros de daños (valor real del interés,
    perjuicio patrimonial efectivo y suma asegurada). -/
def topeIndemnizacionDanosArt736
    (valorRealInteres perjuicioPatrimonialEfectivo sumaAsegurada : CentavosUSD) : CentavosUSD :=
  ⟨min valorRealInteres.valor (min perjuicioPatrimonialEfectivo.valor sumaAsegurada.valor)⟩

-- ============================================================================
-- 4. Clasificación 100 % exhaustiva del Bloque07 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-632", categoria := .regla_determinista, resumen := "Acción de ejecución COGEP al vencimiento de la obligación prendaria.", funcionesAsociadas := ["accionEjecucionPrendaProcedeArt632"] }
  , { unidadId := "art-633", categoria := .regla_determinista, resumen := "Aviso de subasta, espera mayor a 3 días y distribución del producto.", funcionesAsociadas := ["plazoEsperaSubastaDiasArt633", "subastaPrendaValidaArt633", "excedenteSubastaDeudorArt633"] }
  , { unidadId := "art-634", categoria := .no_operativa, resumen := "Remisión sancionatoria pura por falsificación o alteración de contrato de prenda.", funcionesAsociadas := [] }
  , { unidadId := "art-635", categoria := .no_operativa, resumen := "Remisión normativa pura al régimen especial de prendas sobre naves.", funcionesAsociadas := [] }
  , { unidadId := "art-636", categoria := .regla_determinista, resumen := "Nulidad del pacto comisorio o apropiación irregular de la prenda.", funcionesAsociadas := ["clausulaApropiacionPrendaValidaArt636"] }
  , { unidadId := "art-637", categoria := .definicion, resumen := "Definición de prenda agrícola e industrial con tenencia en poder del deudor.", funcionesAsociadas := ["esPrendaConTenenciaDeudorArt637"] }
  , { unidadId := "art-638", categoria := .definicion, resumen := "Alcance del término muebles para efectos de la prenda agrícola.", funcionesAsociadas := ["esMueblePrendaAgricolaArt638"] }
  , { unidadId := "art-639", categoria := .regla_determinista, resumen := "Bienes susceptibles de prenda agrícola.", funcionesAsociadas := ["BienPrendaAgricolaArt639", "bienAdmitePrendaAgricolaArt639"] }
  , { unidadId := "art-640", categoria := .regla_determinista, resumen := "Inclusión de especies animales individualizables en prenda agrícola.", funcionesAsociadas := ["especieAnimalPrendaAgricolaValidaArt640"] }
  , { unidadId := "art-641", categoria := .regla_determinista, resumen := "Bienes susceptibles de prenda industrial.", funcionesAsociadas := ["BienPrendaIndustrialArt641", "bienAdmitePrendaIndustrialArt641"] }
  , { unidadId := "art-642", categoria := .regla_derrotable, resumen := "Permiso del acreedor hipotecario sobre inmuebles por destino salvo prenda previa.", funcionesAsociadas := ["prendaSobreInmueblePorDestinoValidaArt642"] }
  , { unidadId := "art-643", categoria := .regla_determinista, resumen := "Solemnidad escrita e inscripción registral cantonal para eficacia.", funcionesAsociadas := ["contratoPrendaAgricolaIndustrialEficazArt643"] }
  , { unidadId := "art-644", categoria := .regla_determinista, resumen := "Individualización registral de ganado y especies por marca o ubicación.", funcionesAsociadas := ["individualizacionEspeciesPrendaValidaArt644"] }
  , { unidadId := "art-645", categoria := .regla_determinista, resumen := "Traspaso de crédito prendario, notificación al deudor e inscripción.", funcionesAsociadas := ["cesionCreditoPrendarioEficazArt645"] }
  , { unidadId := "art-646", categoria := .regla_determinista, resumen := "Prepago anticipado de prenda con interés de 1 mes adicional o consignación.", funcionesAsociadas := ["mesesInteresAdicionalPrepagoArt646", "extincionAnticipadaPrendaValidaArt646"] }
  , { unidadId := "art-647", categoria := .regla_determinista, resumen := "Cancelación registral por pago total o sentencia ejecutoriada.", funcionesAsociadas := ["cancelacionRegistralPrendaProcedeArt647"] }
  , { unidadId := "art-648", categoria := .regla_determinista, resumen := "Prescripción en 2 años del privilegio prendario subsistiendo el crédito.", funcionesAsociadas := ["aniosPrescripcionPrendaArt648", "derechoPrendarioVigenteArt648", "creditoSubsisteSinPrivilegioArt648"] }
  , { unidadId := "art-649", categoria := .regla_determinista, resumen := "Deber de cuidado del deudor y derecho del acreedor a mejora de prenda.", funcionesAsociadas := ["deudorCumpleCuidadoOMejoraPrendaArt649"] }
  , { unidadId := "art-650", categoria := .regla_determinista, resumen := "Extensión de póliza de seguro de bienes empeñados a favor del acreedor.", funcionesAsociadas := ["polizaPrendaAFavorAcreedorValidaArt650"] }
  , { unidadId := "art-651", categoria := .regla_derrotable, resumen := "Venta con aviso al comprador y prohibición de entrega sin autorización o pago.", funcionesAsociadas := ["ventaYEntregaBienPrendadoLicitaArt651"] }
  , { unidadId := "art-652", categoria := .regla_derrotable, resumen := "Prohibición de remoción de objetos empeñados salvo labores temporales.", funcionesAsociadas := ["remocionBienEmpenadoPermitidaArt652"] }
  , { unidadId := "art-653", categoria := .regla_determinista, resumen := "Derecho de inspección del acreedor con auxilio de Fuerza Pública.", funcionesAsociadas := ["inspeccionPrendaProcedeArt653"] }
  , { unidadId := "art-654", categoria := .regla_determinista, resumen := "Enajenación de finca con consentimiento registrado y caducidad de secuestro en 15 días.", funcionesAsociadas := ["plazoCaducidadSecuestroDiasArt654", "enajenacionFincaConPrendaValidaArt654", "secuestroPrendaVigenteArt654"] }
  , { unidadId := "art-655", categoria := .regla_derrotable, resumen := "Inembargabilidad por terceros salvo prenda o hipoteca anterior.", funcionesAsociadas := ["embargabilidadPorOtroAcreedorArt655"] }
  , { unidadId := "art-656", categoria := .regla_determinista, resumen := "Ejecución COGEP y embargo de sementeras o bienes productivos.", funcionesAsociadas := ["ejecucionYEmbargoFrutosProcedeArt656"] }
  , { unidadId := "art-657", categoria := .regla_determinista, resumen := "Preferencia sobre producto de prenda y remate sin preferencia de otros bienes.", funcionesAsociadas := ["tienePreferenciaSobreOtrosBienesArt657"] }
  , { unidadId := "art-658", categoria := .regla_determinista, resumen := "Prelación de pagos en prenda plural según orden de inscripción.", funcionesAsociadas := ["tienePrioridadInscripcionPrendaArt658"] }
  , { unidadId := "art-659", categoria := .regla_determinista, resumen := "Exigencia de título pleno de dominio para admisibilidad de tercería.", funcionesAsociadas := ["terceriaPrendaAdmisibleArt659"] }
  , { unidadId := "art-660", categoria := .regla_determinista, resumen := "Honorario judicial por administración en prenda pretoria.", funcionesAsociadas := ["percibeHonorarioPrendaPretoriaArt660"] }
  , { unidadId := "art-661", categoria := .no_operativa, resumen := "Remisión supletoria pura a las reglas de prenda del Código Civil.", funcionesAsociadas := [] }
  , { unidadId := "art-662", categoria := .definicion, resumen := "Definición de contrato de fianza subsidiaria o solidaria.", funcionesAsociadas := ["ModalidadFianzaArt662", "esFianzaValidaArt662"] }
  , { unidadId := "art-663", categoria := .regla_determinista, resumen := "Carácter mercantil de la fianza que garantiza obligación mercantil.", funcionesAsociadas := ["esFianzaMercantilArt663"] }
  , { unidadId := "art-664", categoria := .regla_determinista, resumen := "Forma escrita obligatoria para el contrato de fianza.", funcionesAsociadas := ["formaFianzaValidaArt664"] }
  , { unidadId := "art-665", categoria := .regla_determinista, resumen := "Licitud de retribución pactada a favor del fiador.", funcionesAsociadas := ["retribucionFiadorPermitidaArt665"] }
  , { unidadId := "art-666", categoria := .regla_derrotable, resumen := "Solidaridad del fiador mercantil y beneficios de excusión o división salvo pacto.", funcionesAsociadas := ["responsabilidadFiadorMercantilArt666"] }
  , { unidadId := "art-667", categoria := .definicion, resumen := "Definición y requisitos de la operación de venta de cartera o factoring.", funcionesAsociadas := ["ObligacionFactoringArt667", "esOperacionFactoringValidaArt667"] }
  , { unidadId := "art-668", categoria := .regla_determinista, resumen := "Formalización escrita del factoring y cesión esencial de títulos.", funcionesAsociadas := ["contratoFactoringFormalizadoArt668"] }
  , { unidadId := "art-669", categoria := .regla_derrotable, resumen := "Exoneración del cedente sobre datos de identificación del deudor salvo dolo.", funcionesAsociadas := ["cedenteExoneradoIdentificacionArt669"] }
  , { unidadId := "art-670", categoria := .regla_determinista, resumen := "Cesión de cauciones específicas y límite cuantitativo de cauciones abiertas.", funcionesAsociadas := ["caucionFactoringCubiertaArt670"] }
  , { unidadId := "art-671", categoria := .regla_derrotable, resumen := "Presunción de factoring sin recurso salvo pacto en contrario.", funcionesAsociadas := ["factoringEsSinRecursoArt671"] }
  , { unidadId := "art-672", categoria := .regla_determinista, resumen := "Exclusión de simples mandatos de cobro de las operaciones de factoring.", funcionesAsociadas := ["esMeroEncargoCobroNoFactoringArt672"] }
  , { unidadId := "art-673", categoria := .definicion, resumen := "Definición del contrato de prestación de servicios mercantiles.", funcionesAsociadas := ["esContratoServicioMercantilArt673"] }
  , { unidadId := "art-674", categoria := .regla_determinista, resumen := "Obligación de resultados en servicios mercantiles frente a medios en profesionales.", funcionesAsociadas := ["esObligacionResultadosMercantilArt674"] }
  , { unidadId := "art-675", categoria := .regla_determinista, resumen := "Sujeción a la forma ofrecida e instrucciones del solicitante.", funcionesAsociadas := ["prestacionConformeOfertaArt675"] }
  , { unidadId := "art-676", categoria := .regla_determinista, resumen := "Responsabilidad del prestador aun mediando autorización de subcontratar.", funcionesAsociadas := ["prestadorResponsableSubcontratacionArt676"] }
  , { unidadId := "art-677", categoria := .regla_determinista, resumen := "Exigibilidad periódica o al cumplimiento de la retribución pactada.", funcionesAsociadas := ["retribucionServicioExigibleArt677"] }
  , { unidadId := "art-678", categoria := .regla_derrotable, resumen := "Terminación unilateral tras 2 meses de servicios continuos con 10 días de preaviso.", funcionesAsociadas := ["mesesMinServiciosContinuosArt678", "diasPreavisoTerminacionArt678", "terminacionServicioContinuoValidaArt678"] }
  , { unidadId := "art-679", categoria := .regla_determinista, resumen := "Desistimiento del solicitante con resarcimiento de gastos y precio total.", funcionesAsociadas := ["montoIndemnizacionDesistimientoArt679"] }
  , { unidadId := "art-680", categoria := .regla_derrotable, resumen := "Terminación por cambio de condiciones personales con 10 días de preaviso salvo pacto.", funcionesAsociadas := ["diasPreavisoCambioCondicionesArt680", "terminacionPorCambioCondicionesValidaArt680"] }
  , { unidadId := "art-681", categoria := .regla_determinista, resumen := "Extinción por muerte del prestador natural o disolución de persona jurídica.", funcionesAsociadas := ["contratoServicioExtinguidoArt681"] }
  , { unidadId := "art-682", categoria := .definicion, resumen := "Definición de contrato de operación logística.", funcionesAsociadas := ["esContratoOperacionLogisticaArt682"] }
  , { unidadId := "art-683", categoria := .regla_determinista, resumen := "Facultad del operador logístico de contar con lugar físico en propiedad o tenencia.", funcionesAsociadas := ["operadorTieneInstalacionValidaArt683"] }
  , { unidadId := "art-684", categoria := .regla_determinista, resumen := "Forma escrita o acreditación por mensaje de datos en operación logística.", funcionesAsociadas := ["contratoLogisticoValidoArt684"] }
  , { unidadId := "art-685", categoria := .regla_determinista, resumen := "Especificación del servicio logístico o integración por cruce de solicitud.", funcionesAsociadas := ["alcanceOperacionLogisticaDeterminadoArt685"] }
  , { unidadId := "art-686", categoria := .regla_derrotable, resumen := "Responsabilidad del operador bajo custodia salvo ausencia de culpa o fuerza mayor.", funcionesAsociadas := ["operadorLogisticoResponsableArt686"] }
  , { unidadId := "art-687", categoria := .regla_determinista, resumen := "Deber de seguridad vial/transporte del operador sin responsabilidad del solicitante.", funcionesAsociadas := ["operadorCumpleSeguridadTransporteArt687"] }
  , { unidadId := "art-688", categoria := .regla_determinista, resumen := "Verificación de documentación aduanera y de importación en regla.", funcionesAsociadas := ["cumpleControlAduaneroLogisticoArt688"] }
  , { unidadId := "art-689", categoria := .definicion, resumen := "Catálogo de obligaciones pactables del operador logístico.", funcionesAsociadas := ["ObligacionOperadorLogisticoArt689", "obligacionLogisticaPactadaValidaArt689"] }
  , { unidadId := "art-690", categoria := .definicion, resumen := "Definición legal del contrato de seguro.", funcionesAsociadas := ["ModalidadPrestacionSeguroArt690", "esContratoSeguroArt690"] }
  , { unidadId := "art-691", categoria := .regla_determinista, resumen := "Siete elementos esenciales del seguro bajo sanción de nulidad absoluta.", funcionesAsociadas := ["ElementosEsencialesSeguroArt691", "contratoSeguroEsencialmenteValidoArt691"] }
  , { unidadId := "art-692", categoria := .definicion, resumen := "Definición de asegurador autorizado, solicitante, asegurado y beneficiario.", funcionesAsociadas := ["CalidadParteSeguroArt692", "sujetoSeguroHabilitadoArt692"] }
  , { unidadId := "art-693", categoria := .regla_derrotable, resumen := "Definición de riesgo asegurable, exclusión de hechos ciertos/imposibles y paramétricos.", funcionesAsociadas := ["esRiesgoAsegurableArt693"] }
  , { unidadId := "art-694", categoria := .regla_determinista, resumen := "Licitud y estimabilidad económica o vida y salud como interés asegurable.", funcionesAsociadas := ["tieneInteresAsegurableArt694"] }
  , { unidadId := "art-695", categoria := .definicion, resumen := "Definición de siniestro como ocurrencia del riesgo reconocido en el contrato.", funcionesAsociadas := ["esSiniestroSeguroArt695"] }
  , { unidadId := "art-696", categoria := .regla_determinista, resumen := "Consensualidad, exclusión de prueba testimonial y prohibición de aceptación tácita.", funcionesAsociadas := ["perfeccionamientoYPruebaSeguroValidoArt696"] }
  , { unidadId := "art-697", categoria := .regla_determinista, resumen := "Emisión de póliza en 3 días, legibilidad y presunción de cobertura previa.", funcionesAsociadas := ["terminoEmisionPolizaDiasArt697", "emisionPolizaEnTerminoArt697", "presuncionCoberturaPreviaPolizaArt697"] }
  , { unidadId := "art-698", categoria := .regla_derrotable, resumen := "Inicio inmediato de cobertura tras perfeccionamiento en defecto de estipulación.", funcionesAsociadas := ["coberturaInmediataAplicaArt698"] }
  , { unidadId := "art-699", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio de toda póliza y requisitos de seguros paramétricos.", funcionesAsociadas := ["DatosPolizaArt699", "polizaContieneDatosObligatoriosArt699"] }
  , { unidadId := "art-700", categoria := .regla_determinista, resumen := "Documentos integrantes de la póliza y aceptación previa expresa de renovaciones.", funcionesAsociadas := ["documentoIntegraPolizaValidoArt700"] }
  , { unidadId := "art-701", categoria := .regla_determinista, resumen := "Medios de contacto de la aseguradora y de beneficiarios en seguros de vida.", funcionesAsociadas := ["polizaCumpleMediosContactoArt701"] }
  , { unidadId := "art-702", categoria := .definicion, resumen := "Régimen de pólizas flotantes o abiertas y declaraciones posteriores.", funcionesAsociadas := ["polizaFlotanteValidaArt702"] }
  , { unidadId := "art-703", categoria := .regla_determinista, resumen := "Póliza nominativa o a la orden, consentimiento de cesión y excepciones.", funcionesAsociadas := ["cesionPolizaEficazArt703"] }
  , { unidadId := "art-704", categoria := .regla_determinista, resumen := "Casos taxativos de mérito ejecutivo de la póliza contra el asegurador.", funcionesAsociadas := ["CasoMeritoEjecutivoPolizaArt704", "polizaTieneMeritoEjecutivoArt704"] }
  , { unidadId := "art-705", categoria := .regla_determinista, resumen := "Expresión clara de riesgos cubiertos y excluidos en la póliza.", funcionesAsociadas := ["riesgosClaramenteExpresadosArt705"] }
  , { unidadId := "art-706", categoria := .regla_determinista, resumen := "Inasegurabilidad de dolo, actos potestativos y sanciones penales o policiales.", funcionesAsociadas := ["objetoSeguroLicitoArt706"] }
  , { unidadId := "art-707", categoria := .definicion, resumen := "Clasificación de seguros en seguros de personas y generales.", funcionesAsociadas := ["ClasificacionSeguroArt707", "esClasificacionSeguroValidaArt707"] }
  , { unidadId := "art-708", categoria := .regla_determinista, resumen := "Seguro contratado a nombre ajeno sin poder y ratificación posterior al siniestro.", funcionesAsociadas := ["seguroANombreAjenoEficazArt708"] }
  , { unidadId := "art-709", categoria := .regla_determinista, resumen := "Seguro por cuenta ajena y consentimiento del asegurado para ejercer derechos.", funcionesAsociadas := ["ejercicioDerechosCuentaAjenaArt709"] }
  , { unidadId := "art-710", categoria := .regla_derrotable, resumen := "Declaración objetiva de riesgo, nulidad por reticencia y saneamiento.", funcionesAsociadas := ["declaracionRiesgoSaneadaOValidaArt710"] }
  , { unidadId := "art-711", categoria := .regla_determinista, resumen := "Retención de prima devengada tras rescisión por vicios de declaración.", funcionesAsociadas := ["aseguradorRetienePrimaDevengadaArt711"] }
  , { unidadId := "art-712", categoria := .regla_derrotable, resumen := "Notificación de agravamiento de riesgo (10 días propio, 5 días ajeno) salvo salud.", funcionesAsociadas := ["diasAvisoAgravamientoPropioArt712", "diasAvisoAgravamientoAjenoArt712", "notificacionAgravamientoValidaArt712"] }
  , { unidadId := "art-713", categoria := .regla_determinista, resumen := "Pago de prima en 30 días, mora con cobertura 30 días y terminación automática >60 días.", funcionesAsociadas := ["plazoPagoPrimaDiasArt713", "diasGraciaCoberturaMoraArt713", "diasMoraTerminacionAutomaticaArt713", "EstadoCoberturaPrimaArt713", "pagoPrimaInicialEnPlazoArt713", "estadoCoberturaPorPrimaArt713"] }
  , { unidadId := "art-714", categoria := .regla_determinista, resumen := "Subsistencia del derecho a prima devengada y gastos tras terminación.", funcionesAsociadas := ["exigiblePrimaDevengadaTrasTerminacionArt714"] }
  , { unidadId := "art-715", categoria := .regla_determinista, resumen := "Reducción de prima por disminución del riesgo oportunamente notificada.", funcionesAsociadas := ["procedeReduccionPrimaArt715"] }
  , { unidadId := "art-716", categoria := .regla_determinista, resumen := "Pago al intermediario y entrega al asegurador en 2 días bajo condición de comisión.", funcionesAsociadas := ["plazoEntregaPrimaIntermediarioDiasArt716", "entregaPrimaIntermediarioEnPlazoArt716", "intermediarioPuedeCobrarComisionArt716"] }
  , { unidadId := "art-717", categoria := .regla_derrotable, resumen := "Terminación unilateral escrita/electrónica excluida en seguros de vida.", funcionesAsociadas := ["terminacionUnilateralSeguroValidaArt717"] }
  , { unidadId := "art-718", categoria := .regla_derrotable, resumen := "Aviso de siniestro en 5 días hábiles (3 años en vida) con exención por fuerza mayor.", funcionesAsociadas := ["diasAvisoSiniestroArt718", "aniosAvisoSiniestroVidaArt718", "avisoSiniestroEnPlazoArt718"] }
  , { unidadId := "art-719", categoria := .regla_derrotable, resumen := "Pluralidad de seguros con aviso obligatorio y tope en el monto del daño salvo vida.", funcionesAsociadas := ["indemnizacionPluralidadSegurosValidaArt719"] }
  , { unidadId := "art-720", categoria := .regla_derrotable, resumen := "Deber de mitigación y reembolso de gastos útiles hasta suma asegurada salvo personas.", funcionesAsociadas := ["reembolsoGastosSalvamentoArt720"] }
  , { unidadId := "art-721", categoria := .definicion, resumen := "Definición de coaseguro y asegurador líder.", funcionesAsociadas := ["esCoaseguroValidoArt721"] }
  , { unidadId := "art-722", categoria := .regla_determinista, resumen := "Cobertura temporal de siniestros iniciados en vigencia frente a preexistentes.", funcionesAsociadas := ["siniestroEnVigenciaCubiertoArt722"] }
  , { unidadId := "art-723", categoria := .regla_derrotable, resumen := "Distribución de carga de prueba y presunción de caso fortuito.", funcionesAsociadas := ["cumpleCargaPruebaSiniestroArt723"] }
  , { unidadId := "art-724", categoria := .regla_determinista, resumen := "Tope contractual de la indemnización en la suma asegurada.", funcionesAsociadas := ["indemnizacionLimitadaASumaArt724"] }
  , { unidadId := "art-725", categoria := .regla_determinista, resumen := "Causales de pérdida del derecho al cobro de la indemnización.", funcionesAsociadas := ["pierdeDerechoIndemnizacionArt725"] }
  , { unidadId := "art-726", categoria := .regla_determinista, resumen := "Trámite de siniestro: 30 días para pronunciarse y 10 días para pagar.", funcionesAsociadas := ["plazoPronunciamientoSiniestroDiasArt726", "plazoPagoSiniestroDiasArt726", "respuestaSiniestroAceptadaArt726", "pagoSiniestroEnPlazoArt726"] }
  , { unidadId := "art-727", categoria := .regla_determinista, resumen := "Sanción por reticencia o fraude comprobado judicialmente en reclamo.", funcionesAsociadas := ["sancionFraudeReclamoProcedeArt727"] }
  , { unidadId := "art-728", categoria := .regla_determinista, resumen := "Reglas de competencia territorial para acciones derivadas del seguro.", funcionesAsociadas := ["fueroTerritorialSeguroValidoArt728"] }
  , { unidadId := "art-729", categoria := .regla_derrotable, resumen := "Prescripción ordinaria en 3 años y tope máximo de 5 años desde el siniestro.", funcionesAsociadas := ["aniosPrescripcionOrdinariaSeguroArt729", "aniosTopePrescripcionSeguroArt729", "accionSeguroVigenteArt729"] }
  , { unidadId := "art-730", categoria := .definicion, resumen := "Definición de interés asegurable en los seguros de daños.", funcionesAsociadas := ["tieneInteresAsegurableDanosArt730"] }
  , { unidadId := "art-731", categoria := .regla_determinista, resumen := "Concurrencia de intereses con límite conjunto en el valor de la cosa.", funcionesAsociadas := ["indemnizacionConcurrenciaInteresesValidaArt731"] }
  , { unidadId := "art-732", categoria := .definicion, resumen := "Exclusión y definición legal de vicio propio de la cosa.", funcionesAsociadas := ["cubiertoRespectoVicioPropioArt732"] }
  , { unidadId := "art-733", categoria := .regla_determinista, resumen := "Extinción automática del seguro de daños por desaparición del interés.", funcionesAsociadas := ["seguroDanosSubsistePorInteresArt733"] }
  , { unidadId := "art-734", categoria := .regla_determinista, resumen := "Estipulación libre cuando no quepa estimación previa en dinero.", funcionesAsociadas := ["valorSeguroEstipuladoLibrementeValidoArt734"] }
  , { unidadId := "art-735", categoria := .regla_derrotable, resumen := "Principio indemnizatorio, lucro cesante pactado y descuento de deducible.", funcionesAsociadas := ["calculoIndemnizacionDanosArt735"] }
  , { unidadId := "art-736", categoria := .regla_determinista, resumen := "Triple límite de indemnización: valor real, perjuicio efectivo y suma asegurada.", funcionesAsociadas := ["topeIndemnizacionDanosArt736"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b7_nulo_pacto_comisorio_prenda_art636 :
    clausulaApropiacionPrendaValidaArt636 true = false := by
  rfl

theorem thm_ccom_b7_prenda_prescribe_a_los_dos_anios_art648 :
    ∀ (a : Anios), a.valor ≥ 2 → derechoPrendarioVigenteArt648 a = false := by
  intro a ha
  unfold derechoPrendarioVigenteArt648 aniosPrescripcionPrendaArt648
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_ccom_b7_silencio_asegurado_no_es_aceptacion_art696 :
    ∀ (c t : Bool), perfeccionamientoYPruebaSeguroValidoArt696 c t true = false := by
  intro c t
  unfold perfeccionamientoYPruebaSeguroValidoArt696
  simp

theorem thm_ccom_b7_dolo_y_sancion_penal_inasegurables_art706 :
    ∀ (p s : Bool), objetoSeguroLicitoArt706 true p s = false := by
  intro p s
  rfl

theorem thm_ccom_b7_mora_mayor_60_dias_termina_automaticamente_art713 :
    ∀ (d : Dias), d.valor > 60 →
      estadoCoberturaPorPrimaArt713 true d = .terminacionAutomatica := by
  intro d hd
  unfold estadoCoberturaPorPrimaArt713 diasGraciaCoberturaMoraArt713 diasMoraTerminacionAutomaticaArt713
  have h1 : ¬ (d.valor ≤ 30) := by omega
  have h2 : ¬ (d.valor ≤ 60) := by omega
  simp [h1, h2]

theorem thm_ccom_b7_silencio_asegurador_30_dias_acepta_reclamo_art726 :
    ∀ (d : Dias), d.valor > 30 →
      respuestaSiniestroAceptadaArt726 false false d = true := by
  intro d hd
  unfold respuestaSiniestroAceptadaArt726 plazoPronunciamientoSiniestroDiasArt726
  simp only [Bool.false_eq_true, ↓reduceIte, Bool.false_and, decide_eq_true_eq]
  exact hd

theorem thm_ccom_b7_accion_seguro_caduca_sobre_5_anios_art729 :
    ∀ (s c : Anios), s.valor > 5 → accionSeguroVigenteArt729 s c = false := by
  intro s c hs
  unfold accionSeguroVigenteArt729 aniosTopePrescripcionSeguroArt729
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

theorem thm_ccom_b7_tope_indemnizacion_danos_triple_art736 :
    ∀ (vr pe sa : CentavosUSD),
      (topeIndemnizacionDanosArt736 vr pe sa).valor ≤ vr.valor ∧
      (topeIndemnizacionDanosArt736 vr pe sa).valor ≤ pe.valor ∧
      (topeIndemnizacionDanosArt736 vr pe sa).valor ≤ sa.valor := by
  intro vr pe sa
  unfold topeIndemnizacionDanosArt736
  dsimp only
  omega

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    accionEjecucionPrendaProcedeArt632 true true = true ∧
    accionEjecucionPrendaProcedeArt632 false true = false ∧
    subastaPrendaValidaArt633 true ⟨2⟩ = false ∧
    subastaPrendaValidaArt633 true ⟨3⟩ = false ∧
    subastaPrendaValidaArt633 true ⟨4⟩ = true ∧
    excedenteSubastaDeudorArt633 ⟨1000⟩ ⟨750⟩ = ⟨250⟩ ∧
    clausulaApropiacionPrendaValidaArt636 false = true ∧
    esPrendaConTenenciaDeudorArt637 true true = true ∧
    esMueblePrendaAgricolaArt638 true = true ∧
    bienAdmitePrendaAgricolaArt639 .animalesYAumentos = true ∧
    bienAdmitePrendaAgricolaArt639 .bienInmuebleSinDestinoAgricola = false ∧
    especieAnimalPrendaAgricolaValidaArt640 true true = true ∧
    bienAdmitePrendaIndustrialArt641 .maquinariasIndustriales = true ∧
    bienAdmitePrendaIndustrialArt641 .bienAjenoAIndustria = false ∧
    prendaSobreInmueblePorDestinoValidaArt642 true false true = true ∧
    prendaSobreInmueblePorDestinoValidaArt642 true false false = false ∧
    contratoPrendaAgricolaIndustrialEficazArt643 true true = true ∧
    individualizacionEspeciesPrendaValidaArt644 true true false = true ∧
    cesionCreditoPrendarioEficazArt645 true true true = true ∧
    extincionAnticipadaPrendaValidaArt646 true ⟨0⟩ false = false ∧
    extincionAnticipadaPrendaValidaArt646 true ⟨1⟩ false = true ∧
    extincionAnticipadaPrendaValidaArt646 true ⟨2⟩ false = true ∧
    cancelacionRegistralPrendaProcedeArt647 true false = true := by
  decide

example :
    derechoPrendarioVigenteArt648 ⟨1⟩ = true ∧
    derechoPrendarioVigenteArt648 ⟨2⟩ = false ∧
    derechoPrendarioVigenteArt648 ⟨3⟩ = false ∧
    creditoSubsisteSinPrivilegioArt648 true true = true ∧
    deudorCumpleCuidadoOMejoraPrendaArt649 true true true = true ∧
    polizaPrendaAFavorAcreedorValidaArt650 true true = true ∧
    ventaYEntregaBienPrendadoLicitaArt651 true true false false = false ∧
    ventaYEntregaBienPrendadoLicitaArt651 true true true false = true ∧
    remocionBienEmpenadoPermitidaArt652 false true = true ∧
    inspeccionPrendaProcedeArt653 true true = true ∧
    enajenacionFincaConPrendaValidaArt654 true = true ∧
    secuestroPrendaVigenteArt654 true ⟨14⟩ = true ∧
    secuestroPrendaVigenteArt654 true ⟨15⟩ = true ∧
    secuestroPrendaVigenteArt654 true ⟨16⟩ = false ∧
    embargabilidadPorOtroAcreedorArt655 false = false ∧
    ejecucionYEmbargoFrutosProcedeArt656 true true = true ∧
    tienePreferenciaSobreOtrosBienesArt657 true = true ∧
    tienePrioridadInscripcionPrendaArt658 1 2 = true ∧
    terceriaPrendaAdmisibleArt659 true = true ∧
    percibeHonorarioPrendaPretoriaArt660 true true = true ∧
    esFianzaValidaArt662 .subsidiaria true = true ∧
    esFianzaMercantilArt663 true false = true ∧
    formaFianzaValidaArt664 true ⟨100⟩ = true ∧
    retribucionFiadorPermitidaArt665 true = true ∧
    responsabilidadFiadorMercantilArt666 true false = true := by
  decide

example :
    esOperacionFactoringValidaArt667 true true .financiarProveedor = true ∧
    contratoFactoringFormalizadoArt668 true true true = true ∧
    cedenteExoneradoIdentificacionArt669 true false = true ∧
    caucionFactoringCubiertaArt670 true false ⟨500⟩ ⟨500⟩ = true ∧
    caucionFactoringCubiertaArt670 true false ⟨501⟩ ⟨500⟩ = false ∧
    factoringEsSinRecursoArt671 false = true ∧
    esMeroEncargoCobroNoFactoringArt672 true = false ∧
    esContratoServicioMercantilArt673 true true true = true ∧
    esObligacionResultadosMercantilArt674 false = true ∧
    prestacionConformeOfertaArt675 true true = true ∧
    prestadorResponsableSubcontratacionArt676 true = true ∧
    retribucionServicioExigibleArt677 false true true = true ∧
    terminacionServicioContinuoValidaArt678 true ⟨1⟩ ⟨10⟩ = false ∧
    terminacionServicioContinuoValidaArt678 true ⟨2⟩ ⟨10⟩ = true ∧
    terminacionServicioContinuoValidaArt678 true ⟨3⟩ ⟨10⟩ = true ∧
    terminacionServicioContinuoValidaArt678 true ⟨2⟩ ⟨9⟩ = false ∧
    terminacionServicioContinuoValidaArt678 true ⟨2⟩ ⟨11⟩ = true ∧
    montoIndemnizacionDesistimientoArt679 ⟨100⟩ ⟨200⟩ ⟨300⟩ = ⟨600⟩ ∧
    terminacionPorCambioCondicionesValidaArt680 true false ⟨9⟩ = false ∧
    terminacionPorCambioCondicionesValidaArt680 true false ⟨10⟩ = true ∧
    terminacionPorCambioCondicionesValidaArt680 true false ⟨11⟩ = true ∧
    contratoServicioExtinguidoArt681 true true false = true ∧
    esContratoOperacionLogisticaArt682 true true = true ∧
    operadorTieneInstalacionValidaArt683 true = true ∧
    contratoLogisticoValidoArt684 false true = true ∧
    alcanceOperacionLogisticaDeterminadoArt685 false true = true ∧
    operadorLogisticoResponsableArt686 true true false false = true ∧
    operadorCumpleSeguridadTransporteArt687 true true = true ∧
    cumpleControlAduaneroLogisticoArt688 true true = true ∧
    obligacionLogisticaPactadaValidaArt689 .entrega true = true := by
  decide

example :
    esContratoSeguroArt690 true .indemnizarPerdidaODano = true ∧
    contratoSeguroEsencialmenteValidoArt691 ⟨true, true, true, true, true, true, true⟩ = true ∧
    sujetoSeguroHabilitadoArt692 .aseguradorAutorizadoEcuador true = true ∧
    esRiesgoAsegurableArt693 true false false false false = true ∧
    tieneInteresAsegurableArt694 true true false = true ∧
    esSiniestroSeguroArt695 true true = true ∧
    perfeccionamientoYPruebaSeguroValidoArt696 true false false = true ∧
    emisionPolizaEnTerminoArt697 ⟨2⟩ true = true ∧
    emisionPolizaEnTerminoArt697 ⟨3⟩ true = true ∧
    emisionPolizaEnTerminoArt697 ⟨4⟩ true = false ∧
    presuncionCoberturaPreviaPolizaArt697 true true true = true ∧
    coberturaInmediataAplicaArt698 true false = true ∧
    polizaContieneDatosObligatoriosArt699 ⟨true, true, true, true, true, true, true, true, true, false, false, false⟩ = true ∧
    documentoIntegraPolizaValidoArt700 true true true true = true ∧
    polizaCumpleMediosContactoArt701 true true true = true ∧
    polizaFlotanteValidaArt702 true true = true ∧
    cesionPolizaEficazArt703 true true = true ∧
    polizaTieneMeritoEjecutivoArt704 .vidaValoresRescate = true ∧
    polizaTieneMeritoEjecutivoArt704 .otroSeguroComun = false ∧
    riesgosClaramenteExpresadosArt705 true = true ∧
    objetoSeguroLicitoArt706 false false false = true ∧
    esClasificacionSeguroValidaArt707 .generalDanos = true ∧
    seguroANombreAjenoEficazArt708 true false = true ∧
    ejercicioDerechosCuentaAjenaArt709 false true = true ∧
    declaracionRiesgoSaneadaOValidaArt710 true true = true ∧
    aseguradorRetienePrimaDevengadaArt711 true true = true := by
  decide

example :
    notificacionAgravamientoValidaArt712 false true ⟨9⟩ = true ∧
    notificacionAgravamientoValidaArt712 false true ⟨10⟩ = true ∧
    notificacionAgravamientoValidaArt712 false true ⟨11⟩ = false ∧
    notificacionAgravamientoValidaArt712 false false ⟨4⟩ = true ∧
    notificacionAgravamientoValidaArt712 false false ⟨5⟩ = true ∧
    notificacionAgravamientoValidaArt712 false false ⟨6⟩ = false ∧
    pagoPrimaInicialEnPlazoArt713 ⟨29⟩ ⟨0⟩ = true ∧
    pagoPrimaInicialEnPlazoArt713 ⟨30⟩ ⟨0⟩ = true ∧
    pagoPrimaInicialEnPlazoArt713 ⟨31⟩ ⟨0⟩ = false ∧
    estadoCoberturaPorPrimaArt713 true ⟨29⟩ = .enMoraConCobertura ∧
    estadoCoberturaPorPrimaArt713 true ⟨30⟩ = .enMoraConCobertura ∧
    estadoCoberturaPorPrimaArt713 true ⟨31⟩ = .coberturaSuspendida ∧
    estadoCoberturaPorPrimaArt713 true ⟨59⟩ = .coberturaSuspendida ∧
    estadoCoberturaPorPrimaArt713 true ⟨60⟩ = .coberturaSuspendida ∧
    estadoCoberturaPorPrimaArt713 true ⟨61⟩ = .terminacionAutomatica ∧
    exigiblePrimaDevengadaTrasTerminacionArt714 true = true ∧
    procedeReduccionPrimaArt715 true true = true ∧
    entregaPrimaIntermediarioEnPlazoArt716 ⟨1⟩ = true ∧
    entregaPrimaIntermediarioEnPlazoArt716 ⟨2⟩ = true ∧
    entregaPrimaIntermediarioEnPlazoArt716 ⟨3⟩ = false ∧
    intermediarioPuedeCobrarComisionArt716 true = true ∧
    terminacionUnilateralSeguroValidaArt717 false true false true = true ∧
    avisoSiniestroEnPlazoArt718 false false ⟨4⟩ ⟨0⟩ ⟨0⟩ = true ∧
    avisoSiniestroEnPlazoArt718 false false ⟨5⟩ ⟨0⟩ ⟨0⟩ = true ∧
    avisoSiniestroEnPlazoArt718 false false ⟨6⟩ ⟨0⟩ ⟨0⟩ = false ∧
    avisoSiniestroEnPlazoArt718 true false ⟨0⟩ ⟨0⟩ ⟨2⟩ = true ∧
    avisoSiniestroEnPlazoArt718 true false ⟨0⟩ ⟨0⟩ ⟨3⟩ = true ∧
    avisoSiniestroEnPlazoArt718 true false ⟨0⟩ ⟨0⟩ ⟨4⟩ = false := by
  decide

example :
    indemnizacionPluralidadSegurosValidaArt719 false true ⟨1000⟩ ⟨1000⟩ = true ∧
    reembolsoGastosSalvamentoArt720 false ⟨400⟩ ⟨500⟩ = ⟨400⟩ ∧
    esCoaseguroValidoArt721 true true = true ∧
    siniestroEnVigenciaCubiertoArt722 false true true = true ∧
    cumpleCargaPruebaSiniestroArt723 true false = true ∧
    indemnizacionLimitadaASumaArt724 ⟨800⟩ ⟨500⟩ = ⟨500⟩ ∧
    pierdeDerechoIndemnizacionArt725 false true false = true ∧
    respuestaSiniestroAceptadaArt726 false true ⟨29⟩ = false ∧
    respuestaSiniestroAceptadaArt726 false true ⟨30⟩ = false ∧
    respuestaSiniestroAceptadaArt726 false true ⟨31⟩ = true ∧
    pagoSiniestroEnPlazoArt726 ⟨9⟩ = true ∧
    pagoSiniestroEnPlazoArt726 ⟨10⟩ = true ∧
    pagoSiniestroEnPlazoArt726 ⟨11⟩ = false ∧
    sancionFraudeReclamoProcedeArt727 true true = true ∧
    fueroTerritorialSeguroValidoArt728 true false true = true ∧
    accionSeguroVigenteArt729 ⟨2⟩ ⟨2⟩ = true ∧
    accionSeguroVigenteArt729 ⟨3⟩ ⟨3⟩ = false ∧
    accionSeguroVigenteArt729 ⟨4⟩ ⟨1⟩ = true ∧
    accionSeguroVigenteArt729 ⟨5⟩ ⟨1⟩ = true ∧
    accionSeguroVigenteArt729 ⟨6⟩ ⟨1⟩ = false ∧
    tieneInteresAsegurableDanosArt730 true true true = true ∧
    indemnizacionConcurrenciaInteresesValidaArt731 ⟨500⟩ ⟨500⟩ = true ∧
    cubiertoRespectoVicioPropioArt732 true = false ∧
    seguroDanosSubsistePorInteresArt733 true = true ∧
    valorSeguroEstipuladoLibrementeValidoArt734 true true = true ∧
    calculoIndemnizacionDanosArt735 ⟨1000⟩ ⟨200⟩ ⟨100⟩ true false = ⟨1100⟩ ∧
    topeIndemnizacionDanosArt736 ⟨1000⟩ ⟨800⟩ ⟨900⟩ = ⟨800⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque07
