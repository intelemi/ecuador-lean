import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque09

Formalización granular integral de las 110 unidades del Bloque09 del
**Código Civil** (`codigo-civil`, `art-884` a `art-993`):
- Servidumbre de tránsito: regulación pericial, exoneración y paso gratuito por división (Arts. 884–886)
- Medianería y propiedad de pisos/altos: presunciones, adquisición, elevación y árboles medianeros (Arts. 887–896)
- Servidumbre de acueducto, luz, vista, aguas lluvias, voluntarias y extinción (Arts. 897–932)
- Reivindicación: legitimación, restitución, frutos, expensas, mejoras y retención (Arts. 933–959)
- Acciones posesorias ordinarias y especiales: conservación, recuperación, despojo violento,
  obra nueva, obra ruinosa, aguas, distancias de plantación y acción popular (Arts. 960–992)
- Inicio del Libro III: sucesión a título universal y a título singular (Art. 993).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque09

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque09"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-884", "art-885", "art-886", "art-887", "art-888", "art-889", "art-890", "art-891"
  , "art-892", "art-893", "art-894", "art-895", "art-896", "art-897", "art-898", "art-899"
  , "art-900", "art-901", "art-902", "art-903", "art-904", "art-905", "art-906", "art-907"
  , "art-908", "art-909", "art-910", "art-911", "art-912", "art-913", "art-914", "art-915"
  , "art-916", "art-917", "art-918", "art-919", "art-920", "art-921", "art-922", "art-923"
  , "art-924", "art-925", "art-926", "art-927", "art-928", "art-929", "art-930", "art-931"
  , "art-932", "art-933", "art-934", "art-935", "art-936", "art-937", "art-938", "art-939"
  , "art-940", "art-941", "art-942", "art-943", "art-944", "art-945", "art-946", "art-947"
  , "art-948", "art-949", "art-950", "art-951", "art-952", "art-953", "art-954", "art-955"
  , "art-956", "art-957", "art-958", "art-959", "art-960", "art-961", "art-962", "art-963"
  , "art-964", "art-965", "art-966", "art-967", "art-968", "art-969", "art-970", "art-971"
  , "art-972", "art-973", "art-974", "art-975", "art-976", "art-977", "art-978", "art-979"
  , "art-980", "art-981", "art-982", "art-983", "art-984", "art-985", "art-986", "art-987"
  , "art-988", "art-989", "art-990", "art-991", "art-992", "art-993"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 887 CC: definición de la servidumbre legal de medianería. -/
inductive ObjetoMedianeriaArt887 where
  | paredDivisoria
  | fosoDivisorio
  | cercaDivisoria
  deriving DecidableEq, Repr, BEq

/-- Art. 889 CC: clasificación del cerramiento para presunción de medianería. -/
inductive TipoCerramientoArt889 where
  | paredEntreEdificiosParteComun
  | cerramientoEntreDosCerrados
  | cerramientoSoloUnoCerrado
  deriving DecidableEq, Repr, BEq

/-- Art. 895 CC: partes comunes o privativas en edificio cuyos pisos pertenecen a diversos dueños. -/
inductive ParteEdificioDivisoArt895 where
  | paredMaestraOTechoComun
  | sueloPavimentoPropio
  | adornoTechoInferior
  | escaleraComunVariosPisos
  | escaleraExclusivaPiso
  deriving DecidableEq, Repr, BEq

/-- Art. 898 CC: finalidades habilitantes de la servidumbre legal de acueducto. -/
inductive FinalidadAcueductoArt898 where
  | cultivoSementerasPastos
  | servicioDomesticoPueblo
  | establecimientoIndustrial
  deriving DecidableEq, Repr, BEq

/-- Art. 917 CC: objeto estricto de la servidumbre legal de luz. -/
structure ObjetoServidumbreLuzArt917 where
  espacioCerradoYTechado : Bool
  daVistaSobrePredioVecino : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 923 CC: destino admisible de las aguas lluvias de los techos. -/
inductive DestinoAguasLluviasArt923 where
  | predioPropio
  | calleOCaminoPublicoOVecinal
  | predioAjenoConVoluntadDueno
  | predioAjenoSinVoluntad
  deriving DecidableEq, Repr, BEq

/-- Art. 926 CC: clasificación de servidumbres para adquisición por título o prescripción. -/
inductive ClaseServidumbreArt926 where
  | continuaAparente
  | continuaNoAparente
  | discontinua
  deriving DecidableEq, Repr, BEq

/-- Art. 929 CC: causales taxativas de extinción de las servidumbres. -/
inductive CausalExtincionServidumbreArt929 where
  | resolucionDerechoConstituyente
  | llegadaDiaOCumplimientoCondicion
  | confusionIrrevocable
  | renunciaPredioDominante
  | noUsoDiezAnios
  deriving DecidableEq, Repr, BEq

/-- Art. 933 CC: concepto estructural de la acción reivindicatoria o de dominio. -/
structure AccionReivindicatoriaArt933 where
  esDueno : Bool
  esCosaSingular : Bool
  noEstaEnPosesion : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 937 CC: modalidades de propiedad que legitiman activamente para reivindicar. -/
inductive TipoPropiedadReivindicanteArt937 where
  | plena
  | nuda
  | absoluta
  | fiduciaria
  deriving DecidableEq, Repr, BEq

/-- Art. 952 CC: naturaleza permanente o inmaterial de las expensas necesarias. -/
inductive TipoExpensaNecesariaArt952 where
  | obraPermanente
  | defensaOActoNoPermanente
  deriving DecidableEq, Repr, BEq

/-- Art. 960 CC: objeto taxativo de las acciones posesorias. -/
inductive ObjetoAccionPosesoriaArt960 where
  | conservarBienRaizODerechoReal
  | recuperarBienRaizODerechoReal
  | bienMueble
  deriving DecidableEq, Repr, BEq

/-- Art. 975 CC: causales especiales de obra nueva denunciable. -/
inductive CausalObraNuevaDenunciableArt975 where
  | embarazaServidumbreEnSirviente
  | sustentadaEnEdificioAjenoSinServidumbre
  | voladizaAtraviesaPlanoDivisorio
  deriving DecidableEq, Repr, BEq

/-- Art. 976 CC: estado del edificio vecino amenazante de ruina. -/
inductive EstadoEdificioRuinosoArt976 where
  | irreparable
  | reparableDanoGrave
  | danoNoGrave
  deriving DecidableEq, Repr, BEq

/-- Art. 976 CC: medida judicial procedente en denuncia de obra ruinosa. -/
inductive MedidaObraRuinosaArt976 where
  | derriboACostaQuerellado
  | reparacionInmediata
  | caucionResarcimiento
  deriving DecidableEq, Repr, BEq

/-- Art. 993 CC: formas de sucesión por causa de muerte según el título. -/
inductive TituloSucesorioArt993 where
  | universalTodosBienesOCuota
  | singularEspecieCuerpoCierto
  | singularGeneroDeterminado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 884 CC: falta de convenio sobre indemnización o ejercicio de servidumbre de tránsito
    se regula mediante peritos. -/
def regulacionServidumbreTransitoArt884 (hayConvenioPartes reguladoPorPeritos : Bool) : Bool :=
  hayConvenioPartes || reguladoPorPeritos

/-- Art. 885 CC: exoneración de servidumbre de tránsito cuando deja de ser indispensable y
    se restituye lo pagado por el valor del terreno. -/
def exoneracionServidumbreTransitoArt885
    (dejoDeSerIndispensable accesoComodoAdquirido restituyeValorTerrenoPagado : Bool) : Bool :=
  dejoDeSerIndispensable && accesoComodoAdquirido && restituyeValorTerrenoPagado

/-- Art. 886 CC: servidumbre de tránsito gratuita (`0` centavos) en venta, permuta o adjudicación
    proindiviso que deja parte del predio separada del camino. -/
def indemnizacionTransitoPorDivisionArt886
    (esVentaPermutaOAdjudicacionProindiviso parteQuedaSinCamino : Bool)
    (indemnizacionExigida : CentavosUSD) : Bool :=
  !(esVentaPermutaOAdjudicacionProindiviso && parteQuedaSinCamino) ||
  decide (indemnizacionExigida.valor == 0)

/-- Art. 888 CC: derecho de medianería cuando consta o aparece hecho de acuerdo y a expensas comunes. -/
def derechoMedianeriaComunArt888 (deAcuerdo expensasComunes : Bool) : Bool :=
  deAcuerdo && expensasComunes

/-- Art. 889 CC: presunción de medianería en paredes entre edificios (parte común) y cerramientos
    entre superficies cerradas por todos lados. -/
def presuncionMedianeriaArt889 (tipo : TipoCerramientoArt889) : Bool :=
  match tipo with
  | .paredEntreEdificiosParteComun => true
  | .cerramientoEntreDosCerrados => true
  | .cerramientoSoloUnoCerrado => false

/-- Art. 890 CC: derecho a hacer medianera una pared o cerca divisoria pagando la mitad (`5000` bps)
    del valor del terreno y del valor actual de la porción. -/
def fraccionMitadBpsArt890 : PuntosBase := ⟨5000⟩

def costoAdquisicionMedianeriaArt890 (valorTerreno valorActualPorcion : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorTerreno.valor fraccionMitadBpsArt890 +
   aplicarPuntosBase valorActualPorcion.valor fraccionMitadBpsArt890⟩

/-- Art. 891 CC: edificación sobre pared medianera requiere consentimiento o juicio práctico;
    maderos hasta `1` decímetro de la superficie opuesta; vecino puede recortar hasta mitad (`5000` bps). -/
def distanciaMinSuperficieOpuestaDmArt891 : Nat := 1

def edificacionEnParedMedianeraValidaArt891
    (consentimientoVecino juicioPracticoSinDano : Bool)
    (distanciaASuperficieOpuestaDm : Nat) : Bool :=
  (consentimientoVecino || juicioPracticoSinDano) &&
  decide (distanciaASuperficieOpuestaDm ≥ distanciaMinSuperficieOpuestaDmArt891)

/-- Art. 893 CC: elevación de pared medianera sujeta a 7 reglas y derecho del vecino a adquirir
    medianería de la parte elevada pagando la mitad (`5000` bps) del costo y del terreno extendido. -/
def elevacionParedMedianeraValidaArt893
    (permitidaOrdenanzas obraACostaPropia indemnizaPesoYReconstruye elevaChimeneasVecino tomaEspesorSobrePropioTerreno : Bool) : Bool :=
  permitidaOrdenanzas && obraACostaPropia && indemnizaPesoYReconstruye &&
  elevaChimeneasVecino && tomaEspesorSobrePropioTerreno

def costoAdquisicionParteElevadaArt893 (costoTotalObra valorTerrenoExtendido : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase costoTotalObra.valor fraccionMitadBpsArt890 +
   aplicarPuntosBase valorTerrenoExtendido.valor fraccionMitadBpsArt890⟩

/-- Art. 894 CC: exoneración de expensas de cerramiento abandonando medianería, salvo si la pared
    sostiene edificio del que abandona. -/
def exoneracionCargasMedianeriaArt894 (abandonaMedianeria paredSostieneEdificioPropio : Bool) : Bool :=
  abandonaMedianeria && !paredSostieneEdificioPropio

/-- Art. 895 CC: contribución a reparos y obras entre propietarios de diversos pisos a falta de título,
    y cesión o reedificación en caso de ruina. -/
def contribucionProrrataComunArt895 (parte : ParteEdificioDivisoArt895) : Bool :=
  match parte with
  | .paredMaestraOTechoComun => true
  | .escaleraComunVariosPisos => true
  | .sueloPavimentoPropio => false
  | .adornoTechoInferior => false
  | .escaleraExclusivaPiso => false

def accionAnteRuinaEdificioArt895 (seResisteALevantar cedeDerechos contribuyeReedificacion : Bool) : Bool :=
  if seResisteALevantar then cedeDerechos else contribuyeReedificacion

/-- Art. 896 CC: árboles medianeros pueden ser derribados si se prueba daño; reposición requiere
    consentimiento de ambos condueños. -/
def derriboOReposicionArbolMedianeroArt896
    (esParaDerribo pruebaDano consentimientoAmbos : Bool) : Bool :=
  if esParaDerribo then pruebaDano else consentimientoAmbos

/-- Art. 898 CC: sujeción a servidumbre de acueducto a expensas del interesado cumpliendo la Ley de Aguas. -/
def procedeServidumbreAcueductoArt898
    (_fin : FinalidadAcueductoArt898) (aExpensasInteresado cumpleRequisitosLeyAguas : Bool) : Bool :=
  aExpensasInteresado && cumpleRequisitosLeyAguas

/-- Art. 899 CC: exención de casas, corrales, patios, huertas y jardines dependientes de ellas. -/
def predioSujetoAAcueductoArt899 (esCasaOCorralPatioHuertaJardinDependiente : Bool) : Bool :=
  !esCasaOCorralPatioHuertaJardinDependiente

/-- Art. 900 CC: construcciones posteriores a citación de la demanda no gozan de exención, salvo
    suspensión del juicio por `1` año o `1` año desde última notificación de sentencia sin construir. -/
def plazoCaducidadObraAcueductoAniosArt900 : Anios := ⟨1⟩

def exencionPosteriorDemandaAplicaArt900
    (posteriorACitacionDemanda : Bool)
    (aniosSuspensionJuicio aniosDesdeNotificacionSentencia : Anios) : Bool :=
  !posteriorACitacionDemanda ||
  decide (aniosSuspensionJuicio.valor ≥ plazoCaducidadObraAcueductoAniosArt900.valor) ||
  decide (aniosDesdeNotificacionSentencia.valor ≥ plazoCaducidadObraAcueductoAniosArt900.valor)

/-- Art. 901 CC: condiciones de conducción por acueducto sin derrames, estancamiento ni basuras. -/
def conduccionAcueductoConformeArt901 (sinDerrames sinEstancamiento sinBasuras : Bool) : Bool :=
  sinDerrames && sinEstancamiento && sinBasuras

/-- Art. 902 CC: obligación de construir puentes y canales de mampostería para regadío del predio
    sirviente salvo convenio de otro material. -/
def obrasProteccionPredioSirvienteArt902
    (construyePuentesYCanales esParaRegadioSirviente esMamposteria convenioOtroMaterial : Bool) : Bool :=
  construyePuentesYCanales && (!esParaRegadioSirviente || esMamposteria || convenioOtroMaterial)

/-- Art. 903 CC: rumbo de acueducto con libre descenso y sin costo excesivo; el rumbo más corto
    se presume menos perjudicial salvo prueba en contrario. -/
def rumboAcueductoAdmisibleArt903
    (libreDescenso noExcesivamenteDispendiosa esRumboMasCorto probadoOtroMenosPerjudicial : Bool) : Bool :=
  libreDescenso && noExcesivamenteDispendiosa && (esRumboMasCorto || probadoOtroMenosPerjudicial)

/-- Art. 904 CC: indemnización de acueducto: terreno ocupado, franja lateral mínima de `1` metro a
    cada costado y recargo del `10 %` (`1000` bps) sobre la suma total. -/
def anchuraMinimaLateralMetrosArt904 : Nat := 1
def recargoAcueductoBpsArt904 : PuntosBase := ⟨1000⟩

def indemnizacionAcueductoArt904
    (anchuraLateralMetros : Nat) (valorTerrenoYFranjas valorPerjuicios : CentavosUSD) : Option CentavosUSD :=
  if anchuraLateralMetros < anchuraMinimaLateralMetrosArt904 then none
  else
    let recargo := aplicarPuntosBase valorTerrenoYFranjas.valor recargoAcueductoBpsArt904
    some ⟨valorTerrenoYFranjas.valor + recargo + valorPerjuicios.valor⟩

/-- Art. 905 CC: entrada de trabajadores e inspector/cuidador para limpia y reparación con aviso previo. -/
def entradaLimpiezaAcueductoPermitidaArt905 (avisoPrevioAdministrador frecuenciaRazonable : Bool) : Bool :=
  avisoPrevioAdministrador && frecuenciaRazonable

/-- Art. 906 CC: facultad de impedir plantación u obra nueva en el espacio lateral del Art. 904. -/
def obraEnEspacioLateralPermitidaArt906 (autorizadaPorDuenoAcueducto : Bool) : Bool :=
  autorizadaPorDuenoAcueducto

/-- Art. 907 CC: oposición a nuevo acueducto ofreciendo paso por el existente sin recargo del `10 %`. -/
def oposicionConPasoPorAcueductoPropioArt907
    (ofrecePasoPorPropioAcueducto perjuicioNotableAlNuevo : Bool) : Bool :=
  ofrecePasoPorPropioAcueducto && !perjuicioNotableAlNuevo

def costoEnsanchePasoExistenteArt907
    (cuotaTerrenoProrrata cuotaObraProrrata nuevoTerrenoEnsanche perjuicios : CentavosUSD) : CentavosUSD :=
  ⟨cuotaTerrenoProrrata.valor + cuotaObraProrrata.valor + nuevoTerrenoEnsanche.valor + perjuicios.valor⟩

/-- Art. 908 CC: introducción de mayor volumen de agua en acueducto existente indemnizando perjuicios. -/
def mayorVolumenAguaPermitidoArt908 (indemnizaPerjuicios cumpleArt904EnNuevasObras : Bool) : Bool :=
  indemnizaPerjuicios && cumpleArt904EnNuevasObras

/-- Art. 910 CC: abandono del acueducto devuelve el terreno al dueño sirviente sin restituir lo pagado. -/
def restitucionPrecioPorAbandonoArt910 (montoExigidoSirviente : CentavosUSD) : Bool :=
  decide (montoExigidoSirviente.valor == 0)

/-- Art. 911 CC: beneficiario de aguas debe construir obras para no impedir comunicación o riegos. -/
def obrasComunicacionRiegoCumplidasArt911 (dificultaComunicacionORiegos construyoPuentesYCanales : Bool) : Bool :=
  !dificultaComunicacionORiegos || construyoPuentesYCanales

/-- Art. 912 CC: regla de `1` sola acequia en el predio sirviente; `2` o más solo con informe técnico,
    resolución competente y sin disminuir apreciablemente el valor comercial. -/
def maxAcequiasOrdinariasArt912 : Nat := 1

def numeroAcequiasPermitidoArt912
    (cantidadAcequias : Nat)
    (autorizacionCompetenteConInforme noDisminuyeValorComercial : Bool) : Bool :=
  if cantidadAcequias == 0 then false
  else if cantidadAcequias ≤ maxAcequiasOrdinariasArt912 then true
  else autorizacionCompetenteConInforme && noDisminuyeValorComercial

/-- Art. 913 CC: legitimación para tomar agua de ríos, lagunas o fuentes públicas o comunes. -/
def legitimadoTomaAguaPublicaArt913 (esPropietarioFundoOEstableceMaquinasOVecinosPoblacion : Bool) : Bool :=
  esPropietarioFundoOEstableceMaquinasOVecinosPoblacion

/-- Art. 914 CC: aguas llevadas a hoya hidrográfica distinta deben devolverse tras uso a cauce público. -/
def usoAguaOtraHoyaValidoArt914 (puedeRestituirseCaucePrimitivo devueltaAOtroCaucePublico : Bool) : Bool :=
  puedeRestituirseCaucePrimitivo || devueltaAOtroCaucePublico

/-- Art. 916 CC: abandono de toma o acequia por más de `1` año implica renuncia al derecho. -/
def aniosAbandonoTomaRenunciaArt916 : Anios := ⟨1⟩

def renunciaTomaPorAbandonoArt916 (aniosAbandono : Anios) : Bool :=
  decide (aniosAbandono.valor > aniosAbandonoTomaRenunciaArt916.valor)

/-- Art. 917 CC: la servidumbre legal de luz da luz a espacio cerrado y techado, sin vista al vecino. -/
def objetoServidumbreLuzValidoArt917 (o : ObjetoServidumbreLuzArt917) : Bool :=
  o.espacioCerradoYTechado && !o.daVistaSobrePredioVecino

/-- Art. 918 CC: apertura de ventana/tronera prohibida en pared medianera sin consentimiento; libre en
    pared o sección no medianera. -/
def aperturaVentanaPermitidaArt918 (esParedOSectorMedianero consentimientoCondueño : Bool) : Bool :=
  !esParedOSectorMedianero || consentimientoCondueño

/-- Art. 919 CC: ventana de luz requiere rejas, malla de máximo `3` cm de abertura y altura mínima
    de `3` metros (`30` decímetros) desde el suelo de la vivienda. -/
def maxAberturaMallaCmArt919 : Nat := 3
def minAlturaVentanaDmArt919 : Nat := 30

def ventanaLuzCumpleArt919 (tieneRejasHierro : Bool) (aberturaMallaCm alturaSueloDm : Nat) : Bool :=
  tieneRejasHierro &&
  decide (aberturaMallaCm ≤ maxAberturaMallaCmArt919) &&
  decide (alturaSueloDm ≥ minAlturaVentanaDmArt919)

/-- Art. 920 CC: quien goza de servidumbre de luz no puede impedir que el vecino levante pared. -/
def puedeImpedirParedVecinaPorLuzArt920 (_gozaServidumbreLuz : Bool) : Bool :=
  false

/-- Art. 921 CC: si la pared divisoria se hace medianera, cesa la servidumbre legal de luz y solo
    cabe servidumbre voluntaria por mutuo consentimiento. -/
def subsisteLuzTrasMedianeriaArt921 (paredDivisoriaEsMedianera mutuoConsentimientoVoluntario : Bool) : Bool :=
  !paredDivisoriaEsMedianera || mutuoConsentimientoVoluntario

/-- Art. 922 CC: ventanas, balcones o miradores con vista al vecino exigen `3` metros (`30` dm)
    de distancia mínima al plano vertical de la línea divisoria. -/
def minDistanciaVistaDmArt922 : Nat := 30

def ventanaVistaPermitidaArt922 (daVistaPredioVecino : Bool) (distanciaMinimaDm : Nat) : Bool :=
  !daVistaPredioVecino || decide (distanciaMinimaDm ≥ minDistanciaVistaDmArt922)

/-- Art. 923 CC: inexistencia de servidumbre legal de aguas lluvias; vertido en predio propio o vía pública. -/
def vertidoAguasLluviasValidoArt923 (d : DestinoAguasLluviasArt923) : Bool :=
  match d with
  | .predioPropio => true
  | .calleOCaminoPublicoOVecinal => true
  | .predioAjenoConVoluntadDueno => true
  | .predioAjenoSinVoluntad => false

/-- Art. 924 CC: constitución de servidumbres voluntarias sin dañar ornato público ni contravenir leyes. -/
def servidumbreVoluntariaValidaArt924
    (voluntadDuenosOSentenciaLegal danaOrnatoPublico contravieneLeyes : Bool) : Bool :=
  voluntadDuenosOSentenciaLegal && !danaOrnatoPublico && !contravieneLeyes

/-- Art. 925 CC: subsistencia de servicio continuo y aparente por destinación del padre de familia
    tras enajenación o partición, salvo pacto expreso en contrario. -/
def subsistePorDestinacionArt925
    (servicioContinuoYAparente enajenacionOParticion pactoExpresoEnContrario : Bool) : Bool :=
  servicioContinuoYAparente && enajenacionOParticion && !pactoExpresoEnContrario

/-- Art. 926 CC: servidumbres discontinuas y continuas no aparentes solo por título; continuas y
    aparentes por título o prescripción de `5` años. -/
def aniosPrescripcionServidumbreArt926 : Anios := ⟨5⟩

def adquisicionServidumbreValidaArt926
    (clase : ClaseServidumbreArt926) (tieneTitulo : Bool) (aniosPosesion : Anios) : Bool :=
  match clase with
  | .continuaAparente =>
      tieneTitulo || decide (aniosPosesion.valor ≥ aniosPrescripcionServidumbreArt926.valor)
  | .continuaNoAparente => tieneTitulo
  | .discontinua => tieneTitulo

/-- Art. 927 CC: título constitutivo puede suplirse por reconocimiento expreso del dueño sirviente
    o por destinación del Art. 925. -/
def tituloServidumbreSuplidoArt927 (reconocimientoExpresoSirviente destinacionArt925 : Bool) : Bool :=
  reconocimientoExpresoSirviente || destinacionArt925

/-- Art. 929 CC: extinción de servidumbres y regla de no uso por `10` años (sin confusión durante
    sociedad conyugal mientras no se adjudiquen ambos predios a la misma persona). -/
def aniosNoUsoExtincionArt929 : Anios := ⟨10⟩

def servidumbreExtinguidaArt929
    (causal : CausalExtincionServidumbreArt929)
    (enSociedadConyugalSinAdjudicarMismoDueno : Bool)
    (aniosNoUso : Anios) : Bool :=
  match causal with
  | .confusionIrrevocable => !enSociedadConyugalSinAdjudicarMismoDueno
  | .noUsoDiezAnios => decide (aniosNoUso.valor ≥ aniosNoUsoExtincionArt929.valor)
  | _ => true

/-- Art. 930 CC: en predio dominante proindiviso, el goce o suspensión de uno aprovecha a todos. -/
def prescripcionExtintivaCorreProindivisoArt930
    (gozaAlgunCondueño suspensaRespectoAlgunCondueño : Bool) : Bool :=
  !gozaAlgunCondueño && !suspensaRespectoAlgunCondueño

/-- Art. 931 CC: servidumbre cesada por imposibilidad física revive si cesa antes de `10` años. -/
def maxAniosRevivirServidumbreArt931 : Anios := ⟨10⟩

def servidumbreReviveArt931 (cesaImposibilidad : Bool) (aniosTranscurridos : Anios) : Bool :=
  cesaImposibilidad && decide (aniosTranscurridos.valor < maxAniosRevivirServidumbreArt931.valor)

/-- Art. 932 CC: adquisición y pérdida por prescripción de un modo particular de ejercer la servidumbre. -/
def modoEjercicioPrescritoArt932 (aniosEjercicioOOmision : Anios) : Bool :=
  decide (aniosEjercicioOOmision.valor ≥ aniosNoUsoExtincionArt929.valor)

/-- Art. 933 CC: requisitos estructurales de la acción reivindicatoria o de dominio. -/
def cumpleConceptoReivindicacionArt933 (a : AccionReivindicatoriaArt933) : Bool :=
  a.esDueno && a.esCosaSingular && a.noEstaEnPosesion

/-- Art. 934 CC: reivindicación de cosas corporales; compra en feria, tienda, almacén o industria
    del ramo exige reembolso de precio y gastos de reparación y mejora. -/
def obligacionRestituirMuebleArt934
    (compradoEnFeriaTiendaOAlmacen reembolsadoPrecioYGastos : Bool) : Bool :=
  !compradoEnFeriaTiendaOAlmacen || reembolsadoPrecioYGastos

/-- Art. 935 CC: otros derechos reales reivindicables excepto el derecho de herencia. -/
def derechoRealReivindicableArt935 (esDerechoDeHerencia : Bool) : Bool :=
  !esDerechoDeHerencia

/-- Art. 936 CC: procedencia de reivindicación sobre cuota determinada proindiviso de cosa singular. -/
def reivindicacionCuotaProindivisoArt936 (cuotaDeterminada cosaSingular : Bool) : Bool :=
  cuotaDeterminada && cosaSingular

/-- Art. 937 CC: legitimación activa del propietario pleno, nudo, absoluto o fiduciario. -/
def legitimadoActivoReivindicacionArt937 (_t : TipoPropiedadReivindicanteArt937) : Bool :=
  true

/-- Art. 938 CC: acción publiciana para poseedor regular en vía de prescripción, improcedente contra
    verdadero dueño o quien posea con igual o mejor derecho. -/
def accionPublicianaProcedeArt938
    (perdioPosesionRegular enCasoGanarPrescripcion contraVerdaderoDueno contraIgualOMejorDerecho : Bool) : Bool :=
  perdioPosesionRegular && enCasoGanarPrescripcion && !contraVerdaderoDueno && !contraIgualOMejorDerecho

/-- Art. 939 CC: legitimación pasiva ordinaria contra el actual poseedor. -/
def legitimadoPasivoActualPoseedorArt939 (esActualPoseedor : Bool) : Bool :=
  esActualPoseedor

/-- Art. 940 CC: obligación del mero tenedor de declarar nombre y residencia del poseedor. -/
def deberMeroTenedorCumplidoArt940 (esMeroTenedor declaroNombreYResidencia : Bool) : Bool :=
  !esMeroTenedor || declaroNombreYResidencia

/-- Art. 941 CC: condena de perjuicios contra quien de mala fe se da por poseedor sin serlo. -/
def condenaFalsoPoseedorArt941 (deMalaFe seDaPorPoseedorSinSerlo : Bool) : Bool :=
  deMalaFe && seDaPorPoseedorSinSerlo

/-- Art. 942 CC: acción contra el enajenador por precio e indemnización si actuó a sabiendas;
    aceptar el precio confirma la enajenación. -/
def accionContraEnajenadorProcedeArt942
    (enajenoCosa persecucionImposibleODificil actorRecibioPrecio : Bool) : Bool :=
  enajenoCosa && persecucionImposibleODificil && !actorRecibioPrecio

/-- Art. 943 CC: acción contra heredero por la parte que posea; frutos y deterioros a prorrata. -/
def parteDemandableHerederoArt943 (poseeParteCosa : Bool) : Bool :=
  poseeParteCosa

/-- Art. 944 CC: enajenación o pérdida culposa de posesión y pago del valor sin obligación de saneamiento. -/
def accionFictaPorPerdidaPosesionArt944
    (poseiaMalaFeYPerdioPorCulpa buenaFeSeImposibilitoEnJuicioPorCulpa : Bool) : Bool :=
  poseiaMalaFeYPerdioPorCulpa || buenaFeSeImposibilitoEnJuicioPorCulpa

/-- Art. 945 CC: secuestro de cosa mueble reivindicada salvo que poseedor dé seguridad suficiente. -/
def procedeSecuestroMuebleArt945 (temorPerdidaODeterioro dioSeguridadSuficiente : Bool) : Bool :=
  temorPerdidaODeterioro && !dioSeguridadSuficiente

/-- Art. 946 CC: goce del inmueble por poseedor durante juicio y providencias precautorias. -/
def providenciasPrecautoriasInmuebleArt946 (justoTemorDeterioro faltaGarantiaDemandado : Bool) : Bool :=
  justoTemorDeterioro || faltaGarantiaDemandado

/-- Art. 947 CC: extensión de la reivindicación al embargo del precio o permuta debido por tercero. -/
def procedeEmbargoPrecioTerceroArt947 (terceroDebePrecioOPermuta : Bool) : Bool :=
  terceroDebePrecioOPermuta

/-- Art. 948 CC: reembolso de gastos de secuestre por parte del poseedor vencido de mala fe. -/
def reembolsoSecuestreExigibleArt948 (poseedorVencidoDeMalaFe actorPagoSecuestre : Bool) : Bool :=
  poseedorVencidoDeMalaFe && actorPagoSecuestre

/-- Art. 949 CC: restitución comprende inmuebles por conexión, llaves de edificio y títulos. -/
def restitucionCompletaArt949 (incluyeInmueblesConexion incluyeLlaves incluyeTitulosEnPoder : Bool) : Bool :=
  incluyeInmueblesConexion && incluyeLlaves && incluyeTitulosEnPoder

/-- Art. 950 CC: responsabilidad por deterioros (mala fe por hecho/culpa; buena fe solo en cuanto aprovechó). -/
def respondePorDeterioroArt950 (esMalaFe hechoOCulpa seAprovecho : Bool) : Bool :=
  if esMalaFe then hechoOCulpa else seAprovecho

/-- Art. 951 CC: restitución de frutos (mala fe incluso los que pudo percibir; buena fe solo desde citación),
    con abono de gastos ordinarios de producción. -/
def debeRestituirFrutoArt951 (esMalaFe percibidoAntesCitacion : Bool) : Bool :=
  esMalaFe || !percibidoAntesCitacion

/-- Art. 952 CC: abono de expensas necesarias al poseedor vencido (valor actual en obras permanentes,
    utilidad con mediana inteligencia y economía en las demás). -/
def montoAbonoExpensaNecesariaArt952
    (tipo : TipoExpensaNecesariaArt952) (invertido valorActualOProvecho : CentavosUSD) : CentavosUSD :=
  match tipo with
  | .obraPermanente => ⟨Nat.min invertido.valor valorActualOProvecho.valor⟩
  | .defensaOActoNoPermanente => valorActualOProvecho

/-- Art. 953 CC: derecho del poseedor de buena fe a abono de mejoras útiles hechas antes de citación. -/
def abonoMejorasUtilesProcedeArt953 (buenaFeAlHacerlas hechasAntesCitacion aumentoValorVenal : Bool) : Bool :=
  buenaFeAlHacerlas && hechasAntesCitacion && aumentoValorVenal

/-- Art. 954 CC: poseedor de mala fe no cobra mejoras útiles, pero puede retirar materiales sin detrimento
    si el propietario rehúsa pagar su valor separado. -/
def retiroMaterialesMalaFePermitidoArt954 (sinDetrimento propietarioRehusaPagarSeparados : Bool) : Bool :=
  sinDetrimento && propietarioRehusaPagarSeparados

/-- Art. 955 CC: mejoras voluptuarias no se pagan ni al poseedor de buena ni al de mala fe; solo retiro. -/
def pagoMejoraVoluptuariaExigibleArt955 (_esBuenaFe : Bool) : Bool :=
  false

/-- Art. 956 CC: concepto de detrimento y excepción por reposición inmediata con allanamiento. -/
def separacionSinDetrimentoArt956 (dejaEnPeorEstado reponeInmediatamenteYSeAllana : Bool) : Bool :=
  !dejaEnPeorEstado || reponeInmediatamenteYSeAllana

/-- Art. 957 CC: referencia temporal de buena o mala fe (percepción para frutos; ejecución para mejoras). -/
def calificacionFeEsAlMomentoArt957 (esParaFrutos buenaFeEnPercepcion buenaFeEnHecho : Bool) : Bool :=
  if esParaFrutos then buenaFeEnPercepcion else buenaFeEnHecho

/-- Art. 958 CC: derecho de retención del poseedor vencido mientras exista saldo impago y no asegurado. -/
def puedeRetenerCosaArt958 (saldoExpensasOMejorasImpago pagoAseguradoASatisfaccion : Bool) : Bool :=
  saldoExpensasOMejorasImpago && !pagoAseguradoASatisfaccion

/-- Art. 960 CC: acciones posesorias solo proceden sobre bienes raíces o derechos reales constituidos en ellos. -/
def objetoPosesoriaValidoArt960 (obj : ObjetoAccionPosesoriaArt960) : Bool :=
  match obj with
  | .conservarBienRaizODerechoReal => true
  | .recuperarBienRaizODerechoReal => true
  | .bienMueble => false

/-- Art. 961 CC: improcedencia de acciones posesorias sobre cosas imprescriptibles. -/
def cosaAdmiteAccionPosesoriaArt961 (puedeGanarsePorPrescripcion : Bool) : Bool :=
  puedeGanarsePorPrescripcion

/-- Art. 962 CC: requisito de posesión tranquila y no interrumpida durante `1` año completo. -/
def aniosMinimosPosesionAccionArt962 : Anios := ⟨1⟩

def legitimadoPosesoriaPorTiempoArt962
    (aniosPosesion : Anios) (tranquila noInterrumpida : Bool) : Bool :=
  tranquila && noInterrumpida && decide (aniosPosesion.valor ≥ aniosMinimosPosesionAccionArt962.valor)

/-- Art. 963 CC: transmisibilidad de acciones posesorias al heredero. -/
def herederoLegitimadoPosesoriaArt963 (antecesorTendriaAccion : Bool) : Bool :=
  antecesorTendriaAccion

/-- Art. 964 CC: prescripción de `1` año completo de las acciones de conservación y recuperación. -/
def aniosPrescripcionPosesoriaArt964 : Anios := ⟨1⟩

def accionPosesoriaEnPlazoArt964 (aniosDesdeMolestiaOPerdidaOCeseViolencia : Anios) : Bool :=
  decide (aniosDesdeMolestiaOPerdidaOCeseViolencia.valor ≤ aniosPrescripcionPosesoriaArt964.valor)

/-- Art. 965 CC: pretensiones de cese de turbación/despojo, indemnización y seguridad contra temor fundado. -/
def pretensionPosesoriaAdmisibleArt965 (pideCeseTurbacion pideIndemnizacion pideSeguridad : Bool) : Bool :=
  pideCeseTurbacion || pideIndemnizacion || pideSeguridad

/-- Art. 966 CC: legitimación del usufructuario, usuario y habitador; oponibilidad de sentencia al propietario. -/
def sentenciaObligaPropietarioArt966 (trataPosesionDominioFinca propietarioIntervino : Bool) : Bool :=
  !trataPosesionDominioFinca || propietarioIntervino

/-- Art. 967 CC: exclusión del debate de dominio en juicio posesorio salvo exhibición sumaria de títulos. -/
def tituloAdmisibleEnPosesorioArt967 (pruebaSumaria existenciaYDefectoSumarios : Bool) : Bool :=
  pruebaSumaria && existenciaYDefectoSumarios

/-- Art. 968 CC: inscripción de `1` año completo excluye prueba de posesión impugnatoria. -/
def aniosInscripcionInimpugnableArt968 : Anios := ⟨1⟩

def inscripcionExcluyeImpugnacionArt968 (inscripcionSubsiste : Bool) (aniosInscripcion : Anios) : Bool :=
  inscripcionSubsiste && decide (aniosInscripcion.valor ≥ aniosInscripcionInimpugnableArt968.valor)

/-- Art. 970 CC: derecho de restitución e indemnización por privación injusta de la posesión. -/
def procedeRestitucionPorDespojoArt970 (privadoInjustamentePosesion : Bool) : Bool :=
  privadoInjustamentePosesion

/-- Art. 971 CC: acción restitutoria contra usurpador y sucesores; perjuicios solidarios solo contra
    usurpador o tercero de mala fe. -/
def obligadoAPerjuiciosSolidariosArt971 (esUsurpador esTerceroMalaFe : Bool) : Bool :=
  esUsurpador || esTerceroMalaFe

/-- Art. 972 CC: querella de restablecimiento por despojo violento prescribe en `6` meses. -/
def mesesPrescripcionDespojoViolentoArt972 : Meses := ⟨6⟩

def querellaRestablecimientoEnPlazoArt972 (despojoViolento : Bool) (mesesDesdeDespojo : Meses) : Bool :=
  despojoViolento && decide (mesesDesdeDespojo.valor ≤ mesesPrescripcionDespojoViolentoArt972.valor)

/-- Art. 974 CC: prohibición de obra nueva con excepción de obras necesarias para precaver ruina
    y limpieza de caminos/acequias. -/
def denunciaObraNuevaProcedeArt974 (esObraParaPrecaverRuinaConRestitucion esLimpiezaCaminoOAcequia : Bool) : Bool :=
  !esObraParaPrecaverRuinaConRestitucion && !esLimpiezaCaminoOAcequia

/-- Art. 975 CC: causales específicas de obra nueva denunciable (servidumbre, apoyo ajeno, voladizo). -/
def esObraNuevaDenunciableArt975 (_c : CausalObraNuevaDenunciableArt975) : Bool :=
  true

/-- Art. 976 CC: medida judicial ante amenaza de ruina de edificio vecino. -/
def medidaObraRuinosaArt976 (e : EstadoEdificioRuinosoArt976) : MedidaObraRuinosaArt976 :=
  match e with
  | .irreparable => .derriboACostaQuerellado
  | .reparableDanoGrave => .reparacionInmediata
  | .danoNoGrave => .caucionResarcimiento

/-- Art. 977 CC: conservación de forma y dimensiones en reparación por tercero, salvo peligro. -/
def alteracionFormaPermitidaArt977 (necesariaPrecaverPeligro compatibleObjetoQuerella : Bool) : Bool :=
  necesariaPrecaverPeligro && compatibleObjetoQuerella

/-- Art. 978 CC: indemnización por caída tras citación de querella; excepción caso fortuito puro. -/
def indemnizacionCaidaEdificioArt978
    (precedioCitacionQuerella esCasoFortuito sinMalEstadoHabriaCaido : Bool) : Bool :=
  precedioCitacionQuerella && (!esCasoFortuito || !sinMalEstadoHabriaCaido)

/-- Art. 980 CC: deshacer o modificar obras que tuerzan aguas corrientes causando daño o privación. -/
def procedeDemolicionDesvioAguasArt980 (derramaOHumedadAjenos privaBeneficioAPredios : Bool) : Bool :=
  derramaOHumedadAjenos || privaBeneficioAPredios

/-- Art. 981 CC: imprescriptibilidad de obras que corrompan el aire haciéndolo conocidamente dañoso. -/
def obraAguasOPoligonoPrescriptibleArt981 (corrompeAireDanoso : Bool) : Bool :=
  !corrompeAireDanoso

/-- Art. 982 CC: exención de responsabilidad por obras defensivas contra aguas no debidas sin dolo. -/
def responsablePorAtajarAguasNoDebidasArt982 (obligadoARecibirlas intencionDeDanar : Bool) : Bool :=
  obligadoARecibirlas || intencionDeDanar

/-- Art. 983 CC: derecho a exigir remoción de embarazo natural del curso de agua. -/
def procedeRemocionEmbarazoAguaArt983 (aguaEstancadaOTorcida duenoNoRemuevePorSi : Bool) : Bool :=
  aguaEstancadaOTorcida && duenoNoRemuevePorSi

/-- Art. 984 CC: resarcimiento simple por derrame negligente y doble (`* 2`) en caso de reincidencia. -/
def multiplicadorReincidenciaDerrameArt984 : Nat := 2

def indemnizacionDerrameNegligenteArt984 (esReincidencia : Bool) (perjuicio : CentavosUSD) : CentavosUSD :=
  if esReincidencia then ⟨perjuicio.valor * multiplicadorReincidenciaDerrameArt984⟩ else perjuicio

/-- Art. 985 CC: distancias mínimas de plantación (`15` dm árboles, `5` dm hortalizas/flores, máx `5` m =
    `50` dm ordenados por juez para raíces extensas), salvo plantación anterior a las paredes. -/
def minDistanciaArbolesDmArt985 : Nat := 15
def minDistanciaHortalizasDmArt985 : Nat := 5
def maxDistanciaRaicesJuezDmArt985 : Nat := 50

def plantacionPermitidaArt985
    (esArbol plantaPrecedioAPared : Bool)
    (distanciaDm distanciaOrdenadaJuezDm : Nat) : Bool :=
  plantaPrecedioAPared ||
  (if esArbol then
      decide (distanciaDm ≥ minDistanciaArbolesDmArt985) &&
      decide (distanciaOrdenadaJuezDm ≤ maxDistanciaRaicesJuezDmArt985) &&
      decide (distanciaDm ≥ distanciaOrdenadaJuezDm)
   else
      decide (distanciaDm ≥ minDistanciaHortalizasDmArt985))

/-- Art. 986 CC: corte de ramas excedentes y raíces que penetran en suelo ajeno, aun a distancia debida. -/
def procedeCorteRamasYRaicesArt986 (invadeSueloOAereoAjeno : Bool) : Bool :=
  invadeSueloOAereoAjeno

/-- Art. 987 CC: propiedad de frutos de ramas tendidas y permiso en días/horas oportunas si cerrado. -/
def accesoARecogerFrutosArt987 (terrenoCerrado diasYHorasOportunasSinDano : Bool) : Bool :=
  !terrenoCerrado || diasYHorasOportunasSinDano

/-- Art. 988 CC: solidaridad procesal pasiva e indemnización individual o con personería en pluralidad. -/
def legitimacionActivaIndemnizacionPluralArt988 (danoPadecidoPropio legitimaPersoneriaOtros : Bool) : Bool :=
  danoPadecidoPropio || legitimaPersoneriaOtros

/-- Art. 989 CC: improcedencia de acciones posesorias especiales contra servidumbre legítima. -/
def procedeAccionEspecialContraServidumbreArt989 (servidumbreLegitimamenteConstituida : Bool) : Bool :=
  !servidumbreLegitimamenteConstituida

/-- Art. 990 CC: acción popular a favor de caminos, plazas y lugares públicos: recompensa entre
    la décima (`1/10`) y la tercera parte (`1/3`) del costo y mitad (`1/2`) de la pena pecuniaria. -/
def divisorMinRecompensaArt990 : Nat := 10
def divisorMaxRecompensaArt990 : Nat := 3
def divisorMitadPenaArt990 : Nat := 2

def recompensaAccionPopularValidaArt990 (costoObraODano recompensaActor : CentavosUSD) : Bool :=
  decide (recompensaActor.valor * divisorMinRecompensaArt990 ≥ costoObraODano.valor) &&
  decide (recompensaActor.valor * divisorMaxRecompensaArt990 ≤ costoObraODano.valor)

def partePenaPecuniariaActorArt990 (penaPecuniaria : CentavosUSD) : CentavosUSD :=
  ⟨penaPecuniaria.valor / divisorMitadPenaArt990⟩

/-- Art. 992 CC: prescripción de `1` año para indemnización del daño y obra nueva posesoria;
    imprescriptibilidad de acciones preventivas mientras haya justo motivo de temer daño. -/
def aniosPrescripcionAccionesEspecialesArt992 : Anios := ⟨1⟩

def accionEspecialEnPlazoArt992
    (esPreventiva hayJustoMotivoTemor : Bool)
    (aniosTranscurridos : Anios) : Bool :=
  if esPreventiva then hayJustoMotivoTemor
  else decide (aniosTranscurridos.valor ≤ aniosPrescripcionAccionesEspecialesArt992.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque09 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-884", categoria := .regla_mixta, resumen := "Regulación por peritos del importe indemnizatorio y ejercicio de la servidumbre de tránsito a falta de convenio.", funcionesAsociadas := ["regulacionServidumbreTransitoArt884"] }
  , { unidadId := "art-885", categoria := .regla_derrotable, resumen := "Exoneración de servidumbre de tránsito cuando deja de ser indispensable, restituyendo el valor del terreno.", funcionesAsociadas := ["exoneracionServidumbreTransitoArt885"] }
  , { unidadId := "art-886", categoria := .regla_determinista, resumen := "Servidumbre de tránsito sin indemnización por venta, permuta o adjudicación proindiviso que aísla parte del predio.", funcionesAsociadas := ["indemnizacionTransitoPorDivisionArt886"] }
  , { unidadId := "art-887", categoria := .definicion, resumen := "Definición de la servidumbre legal de medianería sobre paredes, fosos o cercas divisorias comunes.", funcionesAsociadas := ["ObjetoMedianeriaArt887"] }
  , { unidadId := "art-888", categoria := .regla_determinista, resumen := "Derecho de medianería por acuerdo y expensas comunes en el cerramiento.", funcionesAsociadas := ["derechoMedianeriaComunArt888"] }
  , { unidadId := "art-889", categoria := .regla_derrotable, resumen := "Presunciones legales de medianería en paredes de edificios y cerramientos entre corrales, jardines y campos.", funcionesAsociadas := ["TipoCerramientoArt889", "presuncionMedianeriaArt889"] }
  , { unidadId := "art-890", categoria := .regla_determinista, resumen := "Derecho potestativo a adquirir medianería pagando la mitad del terreno y del cerramiento.", funcionesAsociadas := ["fraccionMitadBpsArt890", "costoAdquisicionMedianeriaArt890"] }
  , { unidadId := "art-891", categoria := .regla_mixta, resumen := "Edificación sobre pared medianera, maderos hasta 1 dm de la superficie opuesta y recorte hasta la mitad.", funcionesAsociadas := ["distanciaMinSuperficieOpuestaDmArt891", "edificacionEnParedMedianeraValidaArt891"] }
  , { unidadId := "art-892", categoria := .no_operativa, resumen := "Remisión normativa a ordenanzas generales o locales sobre obras y depósitos potencialmente dañosos.", funcionesAsociadas := [] }
  , { unidadId := "art-893", categoria := .regla_mixta, resumen := "Siete reglas para elevar la pared medianera y adquisición ulterior de la parte elevada por mitad de costo y terreno.", funcionesAsociadas := ["elevacionParedMedianeraValidaArt893", "costoAdquisicionParteElevadaArt893"] }
  , { unidadId := "art-894", categoria := .regla_derrotable, resumen := "Expensas de cerramiento a prorrata y facultad de exoneración por abandono salvo pared que sostenga edificio.", funcionesAsociadas := ["exoneracionCargasMedianeriaArt894"] }
  , { unidadId := "art-895", categoria := .regla_mixta, resumen := "Reglas supletorias de contribución y reedificación cuando los pisos de una casa pertenecen a distintos dueños.", funcionesAsociadas := ["ParteEdificioDivisoArt895", "contribucionProrrataComunArt895", "accionAnteRuinaEdificioArt895"] }
  , { unidadId := "art-896", categoria := .regla_determinista, resumen := "Régimen de árboles medianeros: derecho de derribo por daño probado y consentimiento para reposición.", funcionesAsociadas := ["derriboOReposicionArbolMedianeroArt896"] }
  , { unidadId := "art-897", categoria := .no_operativa, resumen := "Cláusula de remisión y reserva de derechos adquiridos conforme a la Ley de Aguas.", funcionesAsociadas := [] }
  , { unidadId := "art-898", categoria := .regla_derrotable, resumen := "Sujeción a servidumbre de acueducto para cultivo, pueblo o industria bajo requisitos de la Ley de Aguas.", funcionesAsociadas := ["FinalidadAcueductoArt898", "procedeServidumbreAcueductoArt898"] }
  , { unidadId := "art-899", categoria := .regla_determinista, resumen := "Exención de casas, corrales, patios, huertas y jardines dependientes frente a la servidumbre de acueducto.", funcionesAsociadas := ["predioSujetoAAcueductoArt899"] }
  , { unidadId := "art-900", categoria := .regla_derrotable, resumen := "Inoponibilidad de construcciones posteriores a la citación salvo suspensión o inejecución de 1 año.", funcionesAsociadas := ["plazoCaducidadObraAcueductoAniosArt900", "exencionPosteriorDemandaAplicaArt900"] }
  , { unidadId := "art-901", categoria := .regla_determinista, resumen := "Obligación de conducción de aguas sin derrames, estancamiento ni acumulación de basuras.", funcionesAsociadas := ["conduccionAcueductoConformeArt901"] }
  , { unidadId := "art-902", categoria := .regla_derrotable, resumen := "Construcción de puentes y canales de mampostería para el predio sirviente salvo convenio de otro material.", funcionesAsociadas := ["obrasProteccionPredioSirvienteArt902"] }
  , { unidadId := "art-903", categoria := .regla_mixta, resumen := "Reglas de trazado del acueducto y presunción del rumbo más corto como menos perjudicial.", funcionesAsociadas := ["rumboAcueductoAdmisibleArt903"] }
  , { unidadId := "art-904", categoria := .regla_determinista, resumen := "Indemnización por acueducto: terreno, franja lateral mínima de 1 metro y recargo del 10 %.", funcionesAsociadas := ["anchuraMinimaLateralMetrosArt904", "recargoAcueductoBpsArt904", "indemnizacionAcueductoArt904"] }
  , { unidadId := "art-905", categoria := .regla_determinista, resumen := "Paso de trabajadores e inspector/cuidador para limpia y reparación con aviso previo.", funcionesAsociadas := ["entradaLimpiezaAcueductoPermitidaArt905"] }
  , { unidadId := "art-906", categoria := .regla_determinista, resumen := "Facultad del dueño del acueducto para impedir plantaciones u obras en la franja lateral.", funcionesAsociadas := ["obraEnEspacioLateralPermitidaArt906"] }
  , { unidadId := "art-907", categoria := .regla_derrotable, resumen := "Oposición a nuevo acueducto ofreciendo paso por el propio y prorrata sin recargo del 10 %.", funcionesAsociadas := ["oposicionConPasoPorAcueductoPropioArt907", "costoEnsanchePasoExistenteArt907"] }
  , { unidadId := "art-908", categoria := .regla_determinista, resumen := "Introducción de mayor volumen de agua indemnizando perjuicios y aplicando Art. 904 a nuevas obras.", funcionesAsociadas := ["mayorVolumenAguaPermitidoArt908"] }
  , { unidadId := "art-909", categoria := .no_operativa, resumen := "Extensión por remisión de las reglas de acueducto a canales de desagüe y aguas sobrantes.", funcionesAsociadas := [] }
  , { unidadId := "art-910", categoria := .regla_determinista, resumen := "Reversión del terreno por abandono del acueducto sin restitución del precio pagado.", funcionesAsociadas := ["restitucionPrecioPorAbandonoArt910"] }
  , { unidadId := "art-911", categoria := .regla_determinista, resumen := "Obligación de construir puentes y canales cuando las aguas dificulten comunicación o riegos.", funcionesAsociadas := ["obrasComunicacionRiegoCumplidasArt911"] }
  , { unidadId := "art-912", categoria := .regla_derrotable, resumen := "Límite ordinario de 1 acequia y autorización excepcional de múltiples con informe técnico.", funcionesAsociadas := ["maxAcequiasOrdinariasArt912", "numeroAcequiasPermitidoArt912"] }
  , { unidadId := "art-913", categoria := .regla_determinista, resumen := "Legitimación para captar aguas de ríos, lagunas o fuentes públicas o comunes.", funcionesAsociadas := ["legitimadoTomaAguaPublicaArt913"] }
  , { unidadId := "art-914", categoria := .regla_determinista, resumen := "Obligación de restituir aguas llevadas a otra hoya hidrográfica a un cauce público.", funcionesAsociadas := ["usoAguaOtraHoyaValidoArt914"] }
  , { unidadId := "art-915", categoria := .no_operativa, resumen := "Remisión pura a la Ley de Aguas para obras de acrecentamiento en vertientes ajenas.", funcionesAsociadas := [] }
  , { unidadId := "art-916", categoria := .regla_determinista, resumen := "Renuncia presunta de toma o acequia por abandono superior a 1 año.", funcionesAsociadas := ["aniosAbandonoTomaRenunciaArt916", "renunciaTomaPorAbandonoArt916"] }
  , { unidadId := "art-917", categoria := .definicion, resumen := "Definición y objeto exclusivo de la servidumbre legal de luz sin derecho de vista.", funcionesAsociadas := ["ObjetoServidumbreLuzArt917", "objetoServidumbreLuzValidoArt917"] }
  , { unidadId := "art-918", categoria := .regla_determinista, resumen := "Prohibición de abrir ventanas en pared medianera sin consentimiento y libertad en pared no medianera.", funcionesAsociadas := ["aperturaVentanaPermitidaArt918"] }
  , { unidadId := "art-919", categoria := .regla_determinista, resumen := "Condiciones de servidumbre de luz: rejas, malla máximo 3 cm y altura mínima 3 metros.", funcionesAsociadas := ["maxAberturaMallaCmArt919", "minAlturaVentanaDmArt919", "ventanaLuzCumpleArt919"] }
  , { unidadId := "art-920", categoria := .regla_determinista, resumen := "Inoponibilidad de la servidumbre de luz para impedir pared edificada en suelo vecino.", funcionesAsociadas := ["puedeImpedirParedVecinaPorLuzArt920"] }
  , { unidadId := "art-921", categoria := .regla_determinista, resumen := "Cese de la servidumbre legal de luz al volverse medianera la pared divisoria.", funcionesAsociadas := ["subsisteLuzTrasMedianeriaArt921"] }
  , { unidadId := "art-922", categoria := .regla_determinista, resumen := "Prohibición de ventanas o miradores con vista al vecino sin distancia mínima de 3 metros.", funcionesAsociadas := ["minDistanciaVistaDmArt922", "ventanaVistaPermitidaArt922"] }
  , { unidadId := "art-923", categoria := .regla_derrotable, resumen := "Inexistencia de servidumbre legal de aguas lluvias y vertido obligatorio en predio propio o vía pública.", funcionesAsociadas := ["DestinoAguasLluviasArt923", "vertidoAguasLluviasValidoArt923"] }
  , { unidadId := "art-924", categoria := .regla_derrotable, resumen := "Constitución de servidumbres voluntarias sin daño al ornato público ni contravención legal.", funcionesAsociadas := ["servidumbreVoluntariaValidaArt924"] }
  , { unidadId := "art-925", categoria := .regla_derrotable, resumen := "Constitución por destinación del dueño anterior de servicio continuo y aparente salvo pacto.", funcionesAsociadas := ["subsistePorDestinacionArt925"] }
  , { unidadId := "art-926", categoria := .regla_determinista, resumen := "Adquisición por título de servidumbres discontinuas/no aparentes y prescripción de 5 años en continuas aparentes.", funcionesAsociadas := ["ClaseServidumbreArt926", "aniosPrescripcionServidumbreArt926", "adquisicionServidumbreValidaArt926"] }
  , { unidadId := "art-927", categoria := .regla_determinista, resumen := "Suplencia del título constitutivo de servidumbre por reconocimiento expreso o destinación.", funcionesAsociadas := ["tituloServidumbreSuplidoArt927"] }
  , { unidadId := "art-928", categoria := .no_operativa, resumen := "Regla remisoria que sujeta los derechos y obligaciones al título o posesión de Art. 926.", funcionesAsociadas := [] }
  , { unidadId := "art-929", categoria := .regla_determinista, resumen := "Causales de extinción de servidumbres, confusión en sociedad conyugal y no uso por 10 años.", funcionesAsociadas := ["CausalExtincionServidumbreArt929", "aniosNoUsoExtincionArt929", "servidumbreExtinguidaArt929"] }
  , { unidadId := "art-930", categoria := .regla_determinista, resumen := "Extensión de interrupción y suspensión de prescripción entre copropietarios proindiviso.", funcionesAsociadas := ["prescripcionExtintivaCorreProindivisoArt930"] }
  , { unidadId := "art-931", categoria := .regla_determinista, resumen := "Reviviscencia de servidumbre cesada por imposibilidad si cesa antes de 10 años.", funcionesAsociadas := ["maxAniosRevivirServidumbreArt931", "servidumbreReviveArt931"] }
  , { unidadId := "art-932", categoria := .regla_determinista, resumen := "Prescripción adquisitiva o extintiva de un modo particular de ejercer la servidumbre.", funcionesAsociadas := ["modoEjercicioPrescritoArt932"] }
  , { unidadId := "art-933", categoria := .definicion, resumen := "Definición de la reivindicación o acción de dominio sobre cosa singular no poseída.", funcionesAsociadas := ["AccionReivindicatoriaArt933", "cumpleConceptoReivindicacionArt933"] }
  , { unidadId := "art-934", categoria := .regla_derrotable, resumen := "Cosas corporales reivindicables y derecho de reembolso cuando el mueble se compró en feria o tienda.", funcionesAsociadas := ["obligacionRestituirMuebleArt934"] }
  , { unidadId := "art-935", categoria := .regla_determinista, resumen := "Reivindicabilidad de otros derechos reales con exclusión del derecho de herencia.", funcionesAsociadas := ["derechoRealReivindicableArt935"] }
  , { unidadId := "art-936", categoria := .regla_determinista, resumen := "Reivindicación de cuota determinada proindiviso de una cosa singular.", funcionesAsociadas := ["reivindicacionCuotaProindivisoArt936"] }
  , { unidadId := "art-937", categoria := .regla_determinista, resumen := "Legitimación activa de la propiedad plena, nuda, absoluta o fiduciaria.", funcionesAsociadas := ["TipoPropiedadReivindicanteArt937", "legitimadoActivoReivindicacionArt937"] }
  , { unidadId := "art-938", categoria := .regla_derrotable, resumen := "Acción publiciana para el poseedor regular en vía de prescripción e inoponibilidad al dueño o mejor derecho.", funcionesAsociadas := ["accionPublicianaProcedeArt938"] }
  , { unidadId := "art-939", categoria := .regla_determinista, resumen := "Regla de legitimación pasiva contra el actual poseedor.", funcionesAsociadas := ["legitimadoPasivoActualPoseedorArt939"] }
  , { unidadId := "art-940", categoria := .regla_determinista, resumen := "Deber del mero tenedor de declarar nombre y residencia del poseedor a cuyo nombre tiene.", funcionesAsociadas := ["deberMeroTenedorCumplidoArt940"] }
  , { unidadId := "art-941", categoria := .regla_determinista, resumen := "Indemnización de perjuicios contra el falso poseedor que engaña de mala fe.", funcionesAsociadas := ["condenaFalsoPoseedorArt941"] }
  , { unidadId := "art-942", categoria := .regla_derrotable, resumen := "Acción por el precio e indemnización contra el enajenador y confirmación al recibir el precio.", funcionesAsociadas := ["accionContraEnajenadorProcedeArt942"] }
  , { unidadId := "art-943", categoria := .regla_determinista, resumen := "Reivindicación contra herederos por su cuota posesoria y prestaciones a prorrata.", funcionesAsociadas := ["parteDemandableHerederoArt943"] }
  , { unidadId := "art-944", categoria := .regla_determinista, resumen := "Responsabilidad ficta por pérdida culposa de posesión y subrogación sin saneamiento.", funcionesAsociadas := ["accionFictaPorPerdidaPosesionArt944"] }
  , { unidadId := "art-945", categoria := .regla_derrotable, resumen := "Secuestro preventivo de mueble reivindicado salvo caución suficiente del poseedor.", funcionesAsociadas := ["procedeSecuestroMuebleArt945"] }
  , { unidadId := "art-946", categoria := .regla_derrotable, resumen := "Goce del inmueble hasta sentencia ejecutoriada con providencias precautorias por temor de deterioro.", funcionesAsociadas := ["providenciasPrecautoriasInmuebleArt946"] }
  , { unidadId := "art-947", categoria := .regla_determinista, resumen := "Extensión de la reivindicación al embargo de precio o permuta debido por tercero.", funcionesAsociadas := ["procedeEmbargoPrecioTerceroArt947"] }
  , { unidadId := "art-948", categoria := .regla_determinista, resumen := "Plazo de restitución y pago de gastos de secuestre reembolsables por poseedor de mala fe.", funcionesAsociadas := ["reembolsoSecuestreExigibleArt948"] }
  , { unidadId := "art-949", categoria := .regla_determinista, resumen := "Extensión de la restitución a inmuebles por conexión, llaves del edificio y títulos.", funcionesAsociadas := ["restitucionCompletaArt949"] }
  , { unidadId := "art-950", categoria := .regla_derrotable, resumen := "Responsabilidad por deterioros según buena o mala fe del poseedor.", funcionesAsociadas := ["respondePorDeterioroArt950"] }
  , { unidadId := "art-951", categoria := .regla_determinista, resumen := "Reglas de restitución de frutos naturales y civiles y abono de gastos ordinarios.", funcionesAsociadas := ["debeRestituirFrutoArt951"] }
  , { unidadId := "art-952", categoria := .regla_mixta, resumen := "Abono de expensas necesarias permanentes e inmateriales al poseedor vencido.", funcionesAsociadas := ["TipoExpensaNecesariaArt952", "montoAbonoExpensaNecesariaArt952"] }
  , { unidadId := "art-953", categoria := .regla_determinista, resumen := "Abono de mejoras útiles al poseedor de buena fe anteriores a la citación.", funcionesAsociadas := ["abonoMejorasUtilesProcedeArt953"] }
  , { unidadId := "art-954", categoria := .regla_derrotable, resumen := "Exclusión de abono de mejoras útiles al poseedor de mala fe y facultad de retirar materiales.", funcionesAsociadas := ["retiroMaterialesMalaFePermitidoArt954"] }
  , { unidadId := "art-955", categoria := .regla_determinista, resumen := "Improcedencia de pago de mejoras voluptuarias y facultad de retiro de materiales.", funcionesAsociadas := ["pagoMejoraVoluptuariaExigibleArt955"] }
  , { unidadId := "art-956", categoria := .regla_derrotable, resumen := "Criterio de detrimento en separación de materiales y excepción por reposición inmediata.", funcionesAsociadas := ["separacionSinDetrimentoArt956"] }
  , { unidadId := "art-957", categoria := .regla_determinista, resumen := "Momento de calificación de la buena o mala fe respecto de frutos, expensas y mejoras.", funcionesAsociadas := ["calificacionFeEsAlMomentoArt957"] }
  , { unidadId := "art-958", categoria := .regla_determinista, resumen := "Derecho de retención del poseedor vencido por saldo impago de expensas y mejoras.", funcionesAsociadas := ["puedeRetenerCosaArt958"] }
  , { unidadId := "art-959", categoria := .no_operativa, resumen := "Remisión extensiva de las reglas de reivindicación contra el mero tenedor que retiene indebidamente.", funcionesAsociadas := [] }
  , { unidadId := "art-960", categoria := .definicion, resumen := "Definición y objeto exclusivo de las acciones posesorias sobre bienes raíces o derechos reales.", funcionesAsociadas := ["ObjetoAccionPosesoriaArt960", "objetoPosesoriaValidoArt960"] }
  , { unidadId := "art-961", categoria := .regla_determinista, resumen := "Improcedencia de acciones posesorias sobre cosas no susceptibles de prescripción.", funcionesAsociadas := ["cosaAdmiteAccionPosesoriaArt961"] }
  , { unidadId := "art-962", categoria := .regla_determinista, resumen := "Requisito de posesión tranquila y no interrumpida durante 1 año completo.", funcionesAsociadas := ["aniosMinimosPosesionAccionArt962", "legitimadoPosesoriaPorTiempoArt962"] }
  , { unidadId := "art-963", categoria := .regla_determinista, resumen := "Sucesión activa y pasiva del heredero en acciones posesorias.", funcionesAsociadas := ["herederoLegitimadoPosesoriaArt963"] }
  , { unidadId := "art-964", categoria := .regla_determinista, resumen := "Prescripción anual (1 año completo) de acciones posesorias de conservación y recuperación.", funcionesAsociadas := ["aniosPrescripcionPosesoriaArt964", "accionPosesoriaEnPlazoArt964"] }
  , { unidadId := "art-965", categoria := .regla_determinista, resumen := "Contenido de la acción posesoria: cese de turbación o despojo, indemnización y seguridad.", funcionesAsociadas := ["pretensionPosesoriaAdmisibleArt965"] }
  , { unidadId := "art-966", categoria := .regla_derrotable, resumen := "Legitimación de usufructuario, usuario y habitador y límites de oponibilidad al propietario.", funcionesAsociadas := ["sentenciaObligaPropietarioArt966"] }
  , { unidadId := "art-967", categoria := .regla_derrotable, resumen := "Exclusión del debate petitorio en juicio posesorio salvo exhibición sumaria de títulos.", funcionesAsociadas := ["tituloAdmisibleEnPosesorioArt967"] }
  , { unidadId := "art-968", categoria := .regla_determinista, resumen := "Inimpugnabilidad de la posesión de derechos inscritos subsistente por 1 año completo.", funcionesAsociadas := ["aniosInscripcionInimpugnableArt968", "inscripcionExcluyeImpugnacionArt968"] }
  , { unidadId := "art-969", categoria := .estandar_abierto { unidadId := "art-969", conceptoIndeterminado := "Hechos positivos de significación posesoria equivalentes a dominio sobre el suelo", motivoAbstencion := "La enumeración legal es meramente ejemplificativa ('y otros de igual significación') y requiere valoración probatoria fáctica.", autoridadInterprete := "Juez de lo Civil competente" }, resumen := "Estándar probatorio abierto sobre hechos positivos posesorios del suelo.", funcionesAsociadas := [] }
  , { unidadId := "art-970", categoria := .regla_determinista, resumen := "Derecho de restitución e indemnización por privación injusta de la posesión.", funcionesAsociadas := ["procedeRestitucionPorDespojoArt970"] }
  , { unidadId := "art-971", categoria := .regla_determinista, resumen := "Restitución contra sucesores y solidaridad indemnizatoria de usurpador y terceros de mala fe.", funcionesAsociadas := ["obligadoAPerjuiciosSolidariosArt971"] }
  , { unidadId := "art-972", categoria := .regla_determinista, resumen := "Querella de restablecimiento por despojo violento con prescripción de 6 meses.", funcionesAsociadas := ["mesesPrescripcionDespojoViolentoArt972", "querellaRestablecimientoEnPlazoArt972"] }
  , { unidadId := "art-973", categoria := .no_operativa, resumen := "Remisión punitiva pura a las penas aplicables del Código Penal por actos violentos.", funcionesAsociadas := [] }
  , { unidadId := "art-974", categoria := .regla_derrotable, resumen := "Denuncia de obra nueva y excepciones por obras urgentes de ruina y limpieza de vías/acequias.", funcionesAsociadas := ["denunciaObraNuevaProcedeArt974"] }
  , { unidadId := "art-975", categoria := .regla_determinista, resumen := "Supuestos específicos de obra nueva denunciable, incluida obra voladiza sobre plano divisorio.", funcionesAsociadas := ["CausalObraNuevaDenunciableArt975", "esObraNuevaDenunciableArt975"] }
  , { unidadId := "art-976", categoria := .regla_mixta, resumen := "Querella de obra ruinosa: derribo, reparación inmediata o caución según gravedad.", funcionesAsociadas := ["EstadoEdificioRuinosoArt976", "MedidaObraRuinosaArt976", "medidaObraRuinosaArt976"] }
  , { unidadId := "art-977", categoria := .regla_derrotable, resumen := "Conservación de forma y dimensiones al reparar por tercero, salvo peligro inevitable.", funcionesAsociadas := ["alteracionFormaPermitidaArt977"] }
  , { unidadId := "art-978", categoria := .regla_derrotable, resumen := "Indemnización por caída de edificio tras citación y exención por caso fortuito puro.", funcionesAsociadas := ["indemnizacionCaidaEdificioArt978"] }
  , { unidadId := "art-979", categoria := .no_operativa, resumen := "Extensión remisoria de la querella de obra ruinosa a construcciones y árboles mal arraigados.", funcionesAsociadas := [] }
  , { unidadId := "art-980", categoria := .regla_determinista, resumen := "Demolición o modificación de obras que tuercen aguas corrientes dañando predios vecinos.", funcionesAsociadas := ["procedeDemolicionDesvioAguasArt980"] }
  , { unidadId := "art-981", categoria := .regla_derrotable, resumen := "Aplicación a obras ya hechas salvo prescripción, e imprescriptibilidad si corrompen el aire.", funcionesAsociadas := ["obraAguasOPoligonoPrescriptibleArt981"] }
  , { unidadId := "art-982", categoria := .regla_derrotable, resumen := "Irresponsabilidad por atajar aguas no debidas sin intención de dañar.", funcionesAsociadas := ["responsablePorAtajarAguasNoDebidasArt982"] }
  , { unidadId := "art-983", categoria := .regla_determinista, resumen := "Facultad de remover obstrucciones del curso de agua si el dueño no lo hace por sí.", funcionesAsociadas := ["procedeRemocionEmbarazoAguaArt983"] }
  , { unidadId := "art-984", categoria := .regla_determinista, resumen := "Indemnización por derrame negligente de aguas y pago doble en reincidencia.", funcionesAsociadas := ["multiplicadorReincidenciaDerrameArt984", "indemnizacionDerrameNegligenteArt984"] }
  , { unidadId := "art-985", categoria := .regla_derrotable, resumen := "Distancias mínimas de plantación (15 dm árboles, 5 dm hortalizas/flores, máx 5 m judicial).", funcionesAsociadas := ["minDistanciaArbolesDmArt985", "minDistanciaHortalizasDmArt985", "maxDistanciaRaicesJuezDmArt985", "plantacionPermitidaArt985"] }
  , { unidadId := "art-986", categoria := .regla_determinista, resumen := "Derecho a exigir corte de ramas invasoras y cortar raíces aun a distancia debida.", funcionesAsociadas := ["procedeCorteRamasYRaicesArt986"] }
  , { unidadId := "art-987", categoria := .regla_mixta, resumen := "Propiedad de frutos de ramas tendidas y acceso en terreno cerrado en días y horas oportunas.", funcionesAsociadas := ["accesoARecogerFrutosArt987"] }
  , { unidadId := "art-988", categoria := .regla_determinista, resumen := "Régimen de pluralidad activa y pasiva en denuncias e indemnizaciones por obra dañosa.", funcionesAsociadas := ["legitimacionActivaIndemnizacionPluralArt988"] }
  , { unidadId := "art-989", categoria := .regla_determinista, resumen := "Improcedencia de acciones posesorias especiales contra servidumbre legítima.", funcionesAsociadas := ["procedeAccionEspecialContraServidumbreArt989"] }
  , { unidadId := "art-990", categoria := .regla_determinista, resumen := "Acción popular en lugares públicos con recompensa entre 1/10 y 1/3 del costo y 1/2 de multa.", funcionesAsociadas := ["divisorMinRecompensaArt990", "divisorMaxRecompensaArt990", "divisorMitadPenaArt990", "recompensaAccionPopularValidaArt990", "partePenaPecuniariaActorArt990"] }
  , { unidadId := "art-991", categoria := .no_operativa, resumen := "Cláusula de reserva de acciones individuales de inmediatos interesados frente a acción popular.", funcionesAsociadas := [] }
  , { unidadId := "art-992", categoria := .regla_determinista, resumen := "Prescripción anual de acciones indemnizatorias y de obra nueva, e imprescriptibilidad preventiva.", funcionesAsociadas := ["aniosPrescripcionAccionesEspecialesArt992", "accionEspecialEnPlazoArt992"] }
  , { unidadId := "art-993", categoria := .definicion, resumen := "Definición de sucesión a título universal y a título singular.", funcionesAsociadas := ["TituloSucesorioArt993"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b9_expropiacion_medianeria_mitad_art890 :
    ∀ (t c : CentavosUSD),
      (costoAdquisicionMedianeriaArt890 t c).valor ≤ t.valor + c.valor := by
  intro t c
  unfold costoAdquisicionMedianeriaArt890 fraccionMitadBpsArt890 aplicarPuntosBase
  dsimp only
  omega

theorem thm_cc_b9_indemnizacion_acueducto_nula_bajo_un_metro_art904 :
    ∀ (t p : CentavosUSD),
      indemnizacionAcueductoArt904 0 t p = none := by
  intro t p
  rfl

theorem thm_cc_b9_luz_no_impide_pared_vecina_art920 :
    ∀ (g : Bool), puedeImpedirParedVecinaPorLuzArt920 g = false := by
  intro g
  rfl

theorem thm_cc_b9_voluptuarias_nunca_exigibles_art955 :
    ∀ (bf : Bool), pagoMejoraVoluptuariaExigibleArt955 bf = false := by
  intro bf
  rfl

theorem thm_cc_b9_reincidencia_derrame_duplica_perjuicio_art984 :
    ∀ (p : CentavosUSD),
      (indemnizacionDerrameNegligenteArt984 true p).valor = 2 * p.valor := by
  intro p
  unfold indemnizacionDerrameNegligenteArt984 multiplicadorReincidenciaDerrameArt984
  simp [Nat.mul_comm]

theorem thm_cc_b9_recompensa_popular_acotada_art990 :
    ∀ (c r : CentavosUSD),
      recompensaAccionPopularValidaArt990 c r = true →
      c.valor ≤ 10 * r.valor ∧ 3 * r.valor ≤ c.valor := by
  intro c r hr
  unfold recompensaAccionPopularValidaArt990 divisorMinRecompensaArt990 divisorMaxRecompensaArt990 at hr
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hr
  omega

theorem thm_cc_b9_herencia_excluida_reivindicacion_art935 :
    derechoRealReivindicableArt935 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    regulacionServidumbreTransitoArt884 false true = true ∧
    regulacionServidumbreTransitoArt884 false false = false ∧
    exoneracionServidumbreTransitoArt885 true true true = true ∧
    exoneracionServidumbreTransitoArt885 true true false = false ∧
    indemnizacionTransitoPorDivisionArt886 true true ⟨0⟩ = true ∧
    indemnizacionTransitoPorDivisionArt886 true true ⟨1⟩ = false ∧
    derechoMedianeriaComunArt888 true true = true ∧
    derechoMedianeriaComunArt888 true false = false ∧
    presuncionMedianeriaArt889 .cerramientoEntreDosCerrados = true ∧
    presuncionMedianeriaArt889 .cerramientoSoloUnoCerrado = false ∧
    costoAdquisicionMedianeriaArt890 ⟨10000⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    costoAdquisicionMedianeriaArt890 ⟨1000⟩ ⟨1⟩ = ⟨500⟩ ∧
    edificacionEnParedMedianeraValidaArt891 true false 0 = false ∧
    edificacionEnParedMedianeraValidaArt891 true false 1 = true ∧
    edificacionEnParedMedianeraValidaArt891 true false 2 = true ∧
    elevacionParedMedianeraValidaArt893 true true true true true = true ∧
    elevacionParedMedianeraValidaArt893 true true true false true = false ∧
    costoAdquisicionParteElevadaArt893 ⟨400⟩ ⟨200⟩ = ⟨300⟩ ∧
    exoneracionCargasMedianeriaArt894 true false = true ∧
    exoneracionCargasMedianeriaArt894 true true = false ∧
    contribucionProrrataComunArt895 .paredMaestraOTechoComun = true ∧
    contribucionProrrataComunArt895 .sueloPavimentoPropio = false ∧
    accionAnteRuinaEdificioArt895 true true false = true ∧
    accionAnteRuinaEdificioArt895 true false true = false ∧
    derriboOReposicionArbolMedianeroArt896 true true false = true ∧
    derriboOReposicionArbolMedianeroArt896 false false false = false := by
  decide

example :
    procedeServidumbreAcueductoArt898 .cultivoSementerasPastos true true = true ∧
    procedeServidumbreAcueductoArt898 .establecimientoIndustrial true false = false ∧
    predioSujetoAAcueductoArt899 false = true ∧
    predioSujetoAAcueductoArt899 true = false ∧
    exencionPosteriorDemandaAplicaArt900 true ⟨0⟩ ⟨0⟩ = false ∧
    exencionPosteriorDemandaAplicaArt900 true ⟨1⟩ ⟨0⟩ = true ∧
    exencionPosteriorDemandaAplicaArt900 true ⟨0⟩ ⟨2⟩ = true ∧
    conduccionAcueductoConformeArt901 true true true = true ∧
    conduccionAcueductoConformeArt901 true false true = false ∧
    obrasProteccionPredioSirvienteArt902 true true true false = true ∧
    obrasProteccionPredioSirvienteArt902 true true false false = false ∧
    rumboAcueductoAdmisibleArt903 true true true false = true ∧
    rumboAcueductoAdmisibleArt903 true true false false = false ∧
    indemnizacionAcueductoArt904 0 ⟨10000⟩ ⟨50⟩ = none ∧
    indemnizacionAcueductoArt904 1 ⟨10000⟩ ⟨50⟩ = some ⟨11050⟩ ∧
    indemnizacionAcueductoArt904 2 ⟨10000⟩ ⟨50⟩ = some ⟨11050⟩ ∧
    entradaLimpiezaAcueductoPermitidaArt905 true true = true ∧
    entradaLimpiezaAcueductoPermitidaArt905 false true = false ∧
    obraEnEspacioLateralPermitidaArt906 true = true ∧
    obraEnEspacioLateralPermitidaArt906 false = false ∧
    oposicionConPasoPorAcueductoPropioArt907 true false = true ∧
    oposicionConPasoPorAcueductoPropioArt907 true true = false ∧
    costoEnsanchePasoExistenteArt907 ⟨100⟩ ⟨200⟩ ⟨50⟩ ⟨25⟩ = ⟨375⟩ ∧
    mayorVolumenAguaPermitidoArt908 true true = true ∧
    mayorVolumenAguaPermitidoArt908 true false = false ∧
    restitucionPrecioPorAbandonoArt910 ⟨0⟩ = true ∧
    restitucionPrecioPorAbandonoArt910 ⟨1⟩ = false := by
  decide

example :
    obrasComunicacionRiegoCumplidasArt911 true true = true ∧
    obrasComunicacionRiegoCumplidasArt911 true false = false ∧
    numeroAcequiasPermitidoArt912 0 true true = false ∧
    numeroAcequiasPermitidoArt912 1 false false = true ∧
    numeroAcequiasPermitidoArt912 2 false false = false ∧
    numeroAcequiasPermitidoArt912 2 true true = true ∧
    legitimadoTomaAguaPublicaArt913 true = true ∧
    legitimadoTomaAguaPublicaArt913 false = false ∧
    usoAguaOtraHoyaValidoArt914 false true = true ∧
    usoAguaOtraHoyaValidoArt914 false false = false ∧
    renunciaTomaPorAbandonoArt916 ⟨0⟩ = false ∧
    renunciaTomaPorAbandonoArt916 ⟨1⟩ = false ∧
    renunciaTomaPorAbandonoArt916 ⟨2⟩ = true ∧
    objetoServidumbreLuzValidoArt917 ⟨true, false⟩ = true ∧
    objetoServidumbreLuzValidoArt917 ⟨true, true⟩ = false ∧
    aperturaVentanaPermitidaArt918 true false = false ∧
    aperturaVentanaPermitidaArt918 false false = true ∧
    ventanaLuzCumpleArt919 true 2 30 = true ∧
    ventanaLuzCumpleArt919 true 3 30 = true ∧
    ventanaLuzCumpleArt919 true 4 30 = false ∧
    ventanaLuzCumpleArt919 true 3 29 = false ∧
    ventanaLuzCumpleArt919 true 3 31 = true ∧
    puedeImpedirParedVecinaPorLuzArt920 true = false ∧
    subsisteLuzTrasMedianeriaArt921 true false = false ∧
    subsisteLuzTrasMedianeriaArt921 true true = true ∧
    ventanaVistaPermitidaArt922 true 29 = false ∧
    ventanaVistaPermitidaArt922 true 30 = true ∧
    ventanaVistaPermitidaArt922 true 31 = true ∧
    vertidoAguasLluviasValidoArt923 .predioPropio = true ∧
    vertidoAguasLluviasValidoArt923 .predioAjenoSinVoluntad = false := by
  decide

example :
    servidumbreVoluntariaValidaArt924 true false false = true ∧
    servidumbreVoluntariaValidaArt924 true true false = false ∧
    subsistePorDestinacionArt925 true true false = true ∧
    subsistePorDestinacionArt925 true true true = false ∧
    adquisicionServidumbreValidaArt926 .continuaAparente false ⟨4⟩ = false ∧
    adquisicionServidumbreValidaArt926 .continuaAparente false ⟨5⟩ = true ∧
    adquisicionServidumbreValidaArt926 .continuaAparente false ⟨6⟩ = true ∧
    adquisicionServidumbreValidaArt926 .discontinua false ⟨10⟩ = false ∧
    adquisicionServidumbreValidaArt926 .discontinua true ⟨0⟩ = true ∧
    tituloServidumbreSuplidoArt927 true false = true ∧
    tituloServidumbreSuplidoArt927 false false = false ∧
    servidumbreExtinguidaArt929 .noUsoDiezAnios false ⟨9⟩ = false ∧
    servidumbreExtinguidaArt929 .noUsoDiezAnios false ⟨10⟩ = true ∧
    servidumbreExtinguidaArt929 .noUsoDiezAnios false ⟨11⟩ = true ∧
    servidumbreExtinguidaArt929 .confusionIrrevocable true ⟨0⟩ = false ∧
    prescripcionExtintivaCorreProindivisoArt930 false false = true ∧
    prescripcionExtintivaCorreProindivisoArt930 true false = false ∧
    servidumbreReviveArt931 true ⟨9⟩ = true ∧
    servidumbreReviveArt931 true ⟨10⟩ = false ∧
    servidumbreReviveArt931 true ⟨11⟩ = false ∧
    modoEjercicioPrescritoArt932 ⟨9⟩ = false ∧
    modoEjercicioPrescritoArt932 ⟨10⟩ = true ∧
    cumpleConceptoReivindicacionArt933 ⟨true, true, true⟩ = true ∧
    cumpleConceptoReivindicacionArt933 ⟨true, false, true⟩ = false ∧
    obligacionRestituirMuebleArt934 true false = false ∧
    obligacionRestituirMuebleArt934 true true = true := by
  decide

example :
    derechoRealReivindicableArt935 false = true ∧
    derechoRealReivindicableArt935 true = false ∧
    reivindicacionCuotaProindivisoArt936 true true = true ∧
    reivindicacionCuotaProindivisoArt936 false true = false ∧
    legitimadoActivoReivindicacionArt937 .nuda = true ∧
    accionPublicianaProcedeArt938 true true false false = true ∧
    accionPublicianaProcedeArt938 true true true false = false ∧
    legitimadoPasivoActualPoseedorArt939 true = true ∧
    legitimadoPasivoActualPoseedorArt939 false = false ∧
    deberMeroTenedorCumplidoArt940 true true = true ∧
    deberMeroTenedorCumplidoArt940 true false = false ∧
    condenaFalsoPoseedorArt941 true true = true ∧
    condenaFalsoPoseedorArt941 false true = false ∧
    accionContraEnajenadorProcedeArt942 true true false = true ∧
    accionContraEnajenadorProcedeArt942 true true true = false ∧
    parteDemandableHerederoArt943 true = true ∧
    parteDemandableHerederoArt943 false = false ∧
    accionFictaPorPerdidaPosesionArt944 true false = true ∧
    accionFictaPorPerdidaPosesionArt944 false false = false ∧
    procedeSecuestroMuebleArt945 true false = true ∧
    procedeSecuestroMuebleArt945 true true = false ∧
    providenciasPrecautoriasInmuebleArt946 true false = true ∧
    providenciasPrecautoriasInmuebleArt946 false false = false ∧
    procedeEmbargoPrecioTerceroArt947 true = true ∧
    reembolsoSecuestreExigibleArt948 true true = true ∧
    restitucionCompletaArt949 true true true = true ∧
    restitucionCompletaArt949 true false true = false := by
  decide

example :
    respondePorDeterioroArt950 true true false = true ∧
    respondePorDeterioroArt950 false true false = false ∧
    debeRestituirFrutoArt951 false true = false ∧
    debeRestituirFrutoArt951 true true = true ∧
    montoAbonoExpensaNecesariaArt952 .obraPermanente ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    abonoMejorasUtilesProcedeArt953 true true true = true ∧
    abonoMejorasUtilesProcedeArt953 true false true = false ∧
    retiroMaterialesMalaFePermitidoArt954 true true = true ∧
    retiroMaterialesMalaFePermitidoArt954 false true = false ∧
    pagoMejoraVoluptuariaExigibleArt955 true = false ∧
    separacionSinDetrimentoArt956 false false = true ∧
    separacionSinDetrimentoArt956 true false = false ∧
    calificacionFeEsAlMomentoArt957 true true false = true ∧
    calificacionFeEsAlMomentoArt957 false true false = false ∧
    puedeRetenerCosaArt958 true false = true ∧
    puedeRetenerCosaArt958 true true = false ∧
    objetoPosesoriaValidoArt960 .conservarBienRaizODerechoReal = true ∧
    objetoPosesoriaValidoArt960 .bienMueble = false ∧
    cosaAdmiteAccionPosesoriaArt961 true = true ∧
    cosaAdmiteAccionPosesoriaArt961 false = false ∧
    legitimadoPosesoriaPorTiempoArt962 ⟨0⟩ true true = false ∧
    legitimadoPosesoriaPorTiempoArt962 ⟨1⟩ true true = true ∧
    legitimadoPosesoriaPorTiempoArt962 ⟨2⟩ true true = true ∧
    herederoLegitimadoPosesoriaArt963 true = true ∧
    accionPosesoriaEnPlazoArt964 ⟨0⟩ = true ∧
    accionPosesoriaEnPlazoArt964 ⟨1⟩ = true ∧
    accionPosesoriaEnPlazoArt964 ⟨2⟩ = false := by
  decide

example :
    pretensionPosesoriaAdmisibleArt965 true false false = true ∧
    pretensionPosesoriaAdmisibleArt965 false false false = false ∧
    sentenciaObligaPropietarioArt966 true false = false ∧
    sentenciaObligaPropietarioArt966 true true = true ∧
    tituloAdmisibleEnPosesorioArt967 true true = true ∧
    tituloAdmisibleEnPosesorioArt967 true false = false ∧
    inscripcionExcluyeImpugnacionArt968 true ⟨0⟩ = false ∧
    inscripcionExcluyeImpugnacionArt968 true ⟨1⟩ = true ∧
    inscripcionExcluyeImpugnacionArt968 true ⟨2⟩ = true ∧
    procedeRestitucionPorDespojoArt970 true = true ∧
    obligadoAPerjuiciosSolidariosArt971 false true = true ∧
    obligadoAPerjuiciosSolidariosArt971 false false = false ∧
    querellaRestablecimientoEnPlazoArt972 true ⟨5⟩ = true ∧
    querellaRestablecimientoEnPlazoArt972 true ⟨6⟩ = true ∧
    querellaRestablecimientoEnPlazoArt972 true ⟨7⟩ = false ∧
    denunciaObraNuevaProcedeArt974 false false = true ∧
    denunciaObraNuevaProcedeArt974 true false = false ∧
    esObraNuevaDenunciableArt975 .voladizaAtraviesaPlanoDivisorio = true ∧
    medidaObraRuinosaArt976 .irreparable = .derriboACostaQuerellado ∧
    medidaObraRuinosaArt976 .danoNoGrave = .caucionResarcimiento ∧
    alteracionFormaPermitidaArt977 true true = true ∧
    alteracionFormaPermitidaArt977 true false = false ∧
    indemnizacionCaidaEdificioArt978 true false false = true ∧
    indemnizacionCaidaEdificioArt978 false false false = false := by
  decide

example :
    procedeDemolicionDesvioAguasArt980 true false = true ∧
    procedeDemolicionDesvioAguasArt980 false false = false ∧
    obraAguasOPoligonoPrescriptibleArt981 false = true ∧
    obraAguasOPoligonoPrescriptibleArt981 true = false ∧
    responsablePorAtajarAguasNoDebidasArt982 false false = false ∧
    responsablePorAtajarAguasNoDebidasArt982 false true = true ∧
    procedeRemocionEmbarazoAguaArt983 true true = true ∧
    procedeRemocionEmbarazoAguaArt983 true false = false ∧
    indemnizacionDerrameNegligenteArt984 false ⟨100⟩ = ⟨100⟩ ∧
    indemnizacionDerrameNegligenteArt984 true ⟨100⟩ = ⟨200⟩ ∧
    plantacionPermitidaArt985 true false 14 10 = false ∧
    plantacionPermitidaArt985 true false 15 10 = true ∧
    plantacionPermitidaArt985 true false 16 10 = true ∧
    plantacionPermitidaArt985 true false 50 49 = true ∧
    plantacionPermitidaArt985 true false 50 50 = true ∧
    plantacionPermitidaArt985 true false 51 51 = false ∧
    plantacionPermitidaArt985 false false 4 0 = false ∧
    plantacionPermitidaArt985 false false 5 0 = true ∧
    plantacionPermitidaArt985 false false 6 0 = true ∧
    procedeCorteRamasYRaicesArt986 true = true ∧
    accesoARecogerFrutosArt987 true true = true ∧
    accesoARecogerFrutosArt987 true false = false ∧
    legitimacionActivaIndemnizacionPluralArt988 false true = true ∧
    procedeAccionEspecialContraServidumbreArt989 true = false ∧
    recompensaAccionPopularValidaArt990 ⟨100⟩ ⟨10⟩ = true ∧
    recompensaAccionPopularValidaArt990 ⟨95⟩ ⟨9⟩ = false ∧
    recompensaAccionPopularValidaArt990 ⟨99⟩ ⟨33⟩ = true ∧
    recompensaAccionPopularValidaArt990 ⟨100⟩ ⟨34⟩ = false ∧
    partePenaPecuniariaActorArt990 ⟨100⟩ = ⟨50⟩ ∧
    partePenaPecuniariaActorArt990 ⟨1⟩ = ⟨0⟩ ∧
    accionEspecialEnPlazoArt992 false false ⟨0⟩ = true ∧
    accionEspecialEnPlazoArt992 false false ⟨1⟩ = true ∧
    accionEspecialEnPlazoArt992 false false ⟨2⟩ = false ∧
    accionEspecialEnPlazoArt992 true true ⟨20⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque09
