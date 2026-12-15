import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque04

Formalización granular integral de las 125 unidades del Bloque04 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Libro III, Título III, Cap. III (final): Modelos de utilidad (reducción del 50 % de plazos
  de tramitación, publicación a 12 meses y protección de 10 años) (Arts. 324–325)
- Libro III, Título III, Cap. IV: Esquemas de trazado de circuitos integrados (originalidad,
  plazo de registro de 2 años tras explotación, protección de 10 años y caducidad a 15 años,
  ingeniería inversa, creación independiente y buena fe) (Arts. 326–344)
- Libro III, Título III, Cap. V: Diseños industriales (novedad, prohibiciones, protección de
  10 años, exclusiones funcionales y agotamiento internacional) (Arts. 345–358)
- Libro III, Título III, Cap. VI: Marcas (19 prohibiciones absolutas y distintividad adquirida,
  9 prohibiciones relativas, renovación 6 meses antes / 6 meses de gracia, cancelación por
  falta de uso de 3 años, derecho preferente en 3 meses, 60 días de contestación, nulidad
  relativa 5 años y prueba en 2+2 meses) (Arts. 359–394)
- Libro III, Título III, Caps. VII–XI: Lemas comerciales, marcas colectivas (>= 2 personas),
  marcas de certificación y marca país, nombres comerciales (10 años renovables con prueba
  de uso), rótulos o enseñas y apariencias distintivas (Arts. 396–427)
- Libro III, Título III, Caps. XII–XIII: Denominaciones de origen (corte vitícola 01/01/1995,
  autorización de uso por 10 años renovable, vinos y bebidas espirituosas con regla de 10 años
  antes del 15/04/1994) y Especialidades Tradicionales Garantizadas (ETG) (Arts. 428–454).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-324", "art-325", "art-326", "art-327", "art-328", "art-329", "art-330", "art-331"
  , "art-332", "art-333", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339"
  , "art-340", "art-341", "art-342", "art-343", "art-344", "art-345", "art-346", "art-347"
  , "art-348", "art-349", "art-350", "art-351", "art-352", "art-353", "art-354", "art-355"
  , "art-356", "art-357", "art-358", "art-359", "art-360", "art-361", "art-363", "art-364"
  , "art-366", "art-367", "art-368", "art-371", "art-372", "art-373", "art-374", "art-375"
  , "art-376", "art-377", "art-378", "art-379", "art-380", "art-381", "art-382", "art-383"
  , "art-384", "art-385", "art-386", "art-387", "art-388", "art-389", "art-390", "art-391"
  , "art-392", "art-393", "art-394", "art-396", "art-397", "art-398", "art-399", "art-400"
  , "art-401", "art-402", "art-403", "art-404", "art-405", "art-406", "art-407", "art-408"
  , "art-409", "art-410", "art-411", "art-412", "art-413", "art-414", "art-415", "art-417"
  , "art-418", "art-419", "art-420", "art-421", "art-422", "art-423", "art-424", "art-425"
  , "art-426", "art-427", "art-428", "art-429", "art-430", "art-431", "art-432", "art-433"
  , "art-434", "art-435", "art-436", "art-437", "art-438", "art-439", "art-440", "art-441"
  , "art-442", "art-443", "art-444", "art-445", "art-446", "art-447", "art-448", "art-449"
  , "art-450", "art-451", "art-452", "art-453", "art-454"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 336 COESC: cuatro excepciones al derecho sobre esquemas de trazado. -/
inductive ExcepcionEsquemaTrazadoArt336 where
  | ambitoPrivadoNoComercial
  | evaluacionAnalisisOExperimentacion
  | ensenanzaOInvestigacionCientifica
  | convenioParisArt5to
  deriving DecidableEq, Repr, BEq

/-- Art. 342 COESC: cuatro causales de nulidad absoluta de registro de esquema de trazado. -/
inductive CausalNulidadEsquemaArt342 where
  | noConstituyeEsquemaTrazado
  | incumpleOriginalidadArt326
  | presentadoFueraPlazoExplotacionArt330
  | causalNulidadAbsolutaActoAdmin
  deriving DecidableEq, Repr, BEq

/-- Art. 347 COESC: cuatro causales de no registrabilidad de diseños industriales. -/
inductive CausalNoRegistroDisenoArt347 where
  | moralUOrdenPublicoNecesario
  | aparienciaDictadaPorFuncionTecnicaSinAporte
  | formaNecesariaMontajeNoModular
  | expresionCulturaOConocimientoTradicional
  deriving DecidableEq, Repr, BEq

/-- Art. 356 COESC: cuatro causales de nulidad absoluta de registro de diseño industrial. -/
inductive CausalNulidadDisenoArt356 where
  | noConstituyeDisenoIndustrial
  | incumpleRequisitosProteccion
  | materiaExcluidaProteccion
  | causalNulidadAbsolutaActoAdmin
  deriving DecidableEq, Repr, BEq

/-- Art. 359 COESC: diez categorías enunciativas de signos marcarios. -/
inductive TipoSignoMarcarioArt359 where
  | palabrasOCombinacion
  | imagenFiguraSimboloGraficoLogotipoEscudo
  | sonidoOlorOSabor
  | letrasYNumeros
  | colorDelimitadoOCombinacionColores
  | formaProductosEnvasesEnvolturas
  | relievesYTexturasTacto
  | animacionesGestosMovimientos
  | hologramas
  | combinacionAnteriores
  deriving DecidableEq, Repr, BEq

/-- Art. 360 COESC: diecinueve causales absolutas de irregistrabilidad marcaria. -/
inductive CausalProhibicionAbsolutaMarcaArt360 where
  | noConstituyeMarcaArt359
  | careceDistintividad
  | formaUsualONaturalOFuncional
  | ventajaFuncionalOTecnica
  | descriptivoOLaudatorio
  | nombreGenericoOTecnico
  | designacionComunOUsual
  | colorAisladoSinForma
  | enganosoParaComercioOPublico
  | reproduceOImitaDOParaConfundirOAsociar
  | contieneDOVinosOBebidasEspirituosas
  | emblemaEstadoUOrgInternacionalSinPermiso
  | punzonOSelloOficialSinPermiso
  | nombreSimboloEstadoOMarcaPaisSinAutoridad
  | signoNormalizacionSinOrganismoCompetente
  | monedaBilleteTituloValorOTimbreFiscal
  | denominacionVariedadVegetalProtegida
  | contrarioLeyMoralOrdenPublico
  | denominacionETGProtegida
  deriving DecidableEq, Repr, BEq

/-- Art. 361 COESC: nueve causales relativas de irregistrabilidad por derechos de terceros. -/
inductive CausalProhibicionRelativaMarcaArt361 where
  | marcaAnteriorConfundible
  | nombreComercialORotuloPrevio
  | lemaComercialPrevio
  | representanteODistribuidorNoAutorizado
  | signoNotoriamenteConocido
  | identidadONombreImagenPersonaSinConsentimiento
  | infraccionPropiedadIndustrialOAutorTercero
  | pueblosComunidadesIndigenasAfroLocalesSinConsentimiento
  | medallasPremiosDiplomasSinOtorgante
  deriving DecidableEq, Repr, BEq

/-- Art. 367 COESC: seis facultades de exclusión del titular marcario frente a terceros. -/
inductive ActoExclusivoMarcaArt367 where
  | aplicarSignoSobreProductoOEnvase
  | suprimirOModificarMarcaComercialmente
  | fabricarOComercializarEtiquetasOEnvases
  | usoComercialRiesgoConfusionOAsociacion
  | usoComercialContraMarcaNotoria
  | usoPublicoNoComercialContraMarcaNotoria
  deriving DecidableEq, Repr, BEq

/-- Art. 388 COESC: cuatro causales de nulidad absoluta de registro marcario. -/
inductive CausalNulidadAbsolutaMarcaArt388 where
  | datosODocumentosFalsosEsenciales
  | contravencionArt359OArt360
  | causalNulidadAbsolutaActoAdmin
  | otraViolacionSustancialInducente
  deriving DecidableEq, Repr, BEq

/-- Art. 389 COESC: tres causales de nulidad relativa de registro marcario. -/
inductive CausalNulidadRelativaMarcaArt389 where
  | contravencionArt361
  | registroDeMalaFe
  | perpetracionCompetenciaDesleal
  deriving DecidableEq, Repr, BEq

/-- Art. 418 COESC: seis causales de prohibición de registro o protección de nombre comercial. -/
inductive CausalProhibicionNombreComercialArt418 where
  | noCumpleDefinicionArt415
  | identicoOSemejanteASignoTercero
  | infringePIOAutorTerceroSinConsentimiento
  | confusionSobreIdentidadOGiroPersona
  | confusionSobreProcedenciaOOrigenProductos
  | contrarioLeyMoralOrdenPublico
  deriving DecidableEq, Repr, BEq

/-- Art. 429 COESC: seis prohibiciones para declarar denominaciones de origen. -/
inductive CausalProhibicionDOArt429 where
  | noAjustaDefinicionArt428
  | contrariaLeyMoralOrdenPublico
  | induceAErrorAlPublico
  | indicacionComunOGenericaEnEcuador
  | marcaSolicitadaORegistradaBuenaFePrevia
  | variedadUvaExistenteAlCorte1995
  deriving DecidableEq, Repr, BEq

/-- Art. 452 COESC: ocho elementos mínimos del pliego de condiciones de una ETG. -/
inductive ElementoPliegoETGArt452 where
  | nombreEspecificoTradicionalNoEnganoso
  | descripcionCaracteristicasFisicoQuimicasOrganolepticas
  | descripcionMetodoComposicionElaboracion
  | naturalezaYCaracteristicasMateriaPrima
  | metodoElaboracionProducto
  | elementosClaveCaracteristicasEspecificas
  | elementosClaveCaracterTradicional
  | requisitosMinimosYControlRegulacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales exactas y funciones ejecutables puras
-- ============================================================================

-- ---- Modelos de utilidad (Arts. 324–325) ----

def porcentajeReduccionPlazoModeloUtilidadBpsArt324 : PuntosBase := ⟨5000⟩
def plazoPublicacionModeloUtilidadMesesArt324 : Meses := ⟨12⟩

/-- Art. 324 COESC: reducción a la mitad de plazos de trámite y publicación a los 12 meses. -/
def tramiteYPublicacionModeloUtilidadArt324 (plazoPatenteDias : Dias)
    (mesesDesdeSolicitudOPrioridad : Meses) (concluyoExamenFormaYSolicitaAntes : Bool) :
    Dias × Bool :=
  let plazoReducido : Dias :=
    ⟨aplicarPuntosBase plazoPatenteDias.valor porcentajeReduccionPlazoModeloUtilidadBpsArt324⟩
  let publicable :=
    mesesDesdeSolicitudOPrioridad.valor ≥ plazoPublicacionModeloUtilidadMesesArt324.valor ||
    concluyoExamenFormaYSolicitaAntes
  (plazoReducido, publicable)

def plazoProteccionModeloUtilidadAniosArt325 : Anios := ⟨10⟩

/-- Art. 325 COESC: duración de 10 años de protección para modelos de utilidad. -/
def modeloUtilidadVigenteArt325 (aniosDesdePresentacion : Anios) : Bool :=
  aniosDesdePresentacion.valor ≤ plazoProteccionModeloUtilidadAniosArt325.valor

-- ---- Esquemas de trazado de circuitos integrados (Arts. 326–344) ----

/-- Art. 326 COESC: requisito de originalidad de esquema de trazado (y combinaciones). -/
def esquemaTrazadoOriginalArt326 (esfuerzoPropio : Bool) (corrienteEnIndustria : Bool)
    (combinacionElementosCorrientes combinacionConjuntoOriginal : Bool) : Bool :=
  if combinacionElementosCorrientes then combinacionConjuntoOriginal
  else esfuerzoPropio && !corrienteEnIndustria

/-- Art. 327 COESC: titularidad originaria o derivada del diseñador y codiseñadores en común. -/
def legitimoSolicitanteEsquemaArt327 (esDisenadorOHerederoOCesionario
    codisenadoresEnComun : Bool) : Bool :=
  esDisenadorOHerederoOCesionario && codisenadoresEnComun

def plazoRegistroTrasExplotacionEsquemaAniosArt330 : Anios := ⟨2⟩

/-- Art. 330 COESC: plazo máximo de 2 años desde primera explotación comercial para solicitar registro. -/
def solicitudEsquemaEnPlazoArt330 (yaExplotadoComercialmente : Bool)
    (aniosDesdePrimeraExplotacion : Anios) : Bool :=
  !yaExplotadoComercialmente ||
  aniosDesdePrimeraExplotacion.valor ≤ plazoRegistroTrasExplotacionEsquemaAniosArt330.valor

def plazoEsquemaDesdeEventoAniosArt332 : Anios := ⟨10⟩
def plazoCaducidadAbsolutaEsquemaAniosArt332 : Anios := ⟨15⟩

/-- Art. 332 COESC: protección de 10 años desde explotación/solicitud con caducidad tope a 15 años desde creación. -/
def esquemaTrazadoVigenteArt332 (aniosDesdeExplotacionOSolicitudMasAntigua
    aniosDesdeFinAnioCreacion : Anios) : Bool :=
  aniosDesdeExplotacionOSolicitudMasAntigua.valor ≤ plazoEsquemaDesdeEventoAniosArt332.valor &&
  aniosDesdeFinAnioCreacion.valor ≤ plazoCaducidadAbsolutaEsquemaAniosArt332.valor

/-- Art. 333 COESC: protección independiente de la incorporación física en circuito o artículo. -/
def proteccionEsquemaIndependienteSoporteArt333 (esquemaRegistrado
    incorporadoEnCircuitoOArticulo : Bool) : Bool :=
  esquemaRegistrado && (incorporadoEnCircuitoOArticulo || !incorporadoEnCircuitoOArticulo)

/-- Art. 334 COESC: facultades de exclusión del titular de esquema registrado con fines comerciales. -/
def titularEsquemaPuedeImpedirArt334 (conFinesComerciales tieneConsentimiento
    reproduceParteOriginal incorporaEnCircuitoOArticulo : Bool) : Bool :=
  conFinesComerciales && !tieneConsentimiento &&
  (reproduceParteOriginal || incorporaEnCircuitoOArticulo)

/-- Art. 335 COESC: exclusión de ideas, algoritmos, conceptos, sistemas o información codificada. -/
def elementoEsquemaProtegibleArt335 (esEsquemaTrazadoPropio esIdeaAlgoritmoOProceso : Bool) : Bool :=
  esEsquemaTrazadoPropio && !esIdeaAlgoritmoOProceso

/-- Art. 336 COESC: procedencia de las cuatro excepciones sobre esquemas de trazado. -/
def excepcionEsquemaTrazadoArt336 (ex : ExcepcionEsquemaTrazadoArt336)
    (conFinesComerciales : Bool) : Bool :=
  match ex with
  | .ambitoPrivadoNoComercial => !conFinesComerciales
  | _ => true

/-- Art. 337 COESC: agotamiento internacional de esquemas tras introducción comercial en cualquier país. -/
def agotamientoEsquemaAplicaArt337 (introducidoEnComercioCualquierPais : Bool) : Bool :=
  introducidoEnComercioCualquierPais

/-- Art. 338 COESC: licitud de explotación de segundo esquema original creado por evaluación/análisis. -/
def segundoEsquemaPorEvaluacionLicitoArt338 (creadoPorEvaluacionOAnalisis
    cumpleOriginalidadArt326 : Bool) : Bool :=
  creadoPorEvaluacionOAnalisis && cumpleOriginalidadArt326

/-- Art. 339 COESC: licitud de esquema original creado independientemente aun siendo idéntico. -/
def esquemaIndependienteIdenticoLicitoArt339 (creadoIndependientemente cumpleOriginalidad : Bool) : Bool :=
  creadoIndependientemente && cumpleOriginalidad

/-- Art. 340 COESC: régimen de adquirente de buena fe antes y después de aviso suficiente. -/
def actoAdquirenteEsquemaPermitidoArt340 (desconociaIlicitudAlAdquirir recibioAvisoSuficiente
    productoEnExistenciaOPedidoPrevio pagaRegaliaRazonable : Bool) : Bool :=
  if !desconociaIlicitudAlAdquirir then false
  else if !recibioAvisoSuficiente then true
  else productoEnExistenciaOPedidoPrevio && pagaRegaliaRazonable

/-- Art. 342 COESC: procedencia de nulidad absoluta (total o parcial) de registro de esquema. -/
def procedeNulidadAbsolutaEsquemaArt342 (causal : Option CausalNulidadEsquemaArt342)
    (soloAfectaParte restanteCumpleOriginalidad : Bool) : Bool × Bool :=
  match causal with
  | none => (false, false)
  | some _ => (true, soloAfectaParte && restanteCumpleOriginalidad)

/-- Art. 344 COESC: uso estatal o licencia obligatoria de esquema por falta de uso, emergencia o competencia. -/
def licenciaObligatoriaEsquemaProcedeArt344 (faltaExplotacionOInteresPublicoOAnticomp
    cumpleCondicionesPatentes : Bool) : Bool :=
  faltaExplotacionOInteresPublicoOAnticomp && cumpleCondicionesPatentes

-- ---- Diseños industriales (Arts. 345–358) ----

/-- Art. 345 COESC: definición de diseño industrial sin alterar destino o finalidad del producto. -/
def esDisenoIndustrialDefinidoArt345 (aparienciaParticular2Do3D cambiaDestinoOFinalidad : Bool) : Bool :=
  aparienciaParticular2Do3D && !cambiaDestinoOFinalidad

/-- Art. 346 COESC: novedad del diseño industrial (no accesible ni meras diferencias secundarias). -/
def disenoIndustrialEsNuevoArt346 (accesibleAntesSolicitudOPrioridad
    soloDiferenciasSecundarias : Bool) : Bool :=
  !accesibleAntesSolicitudOPrioridad && !soloDiferenciasSecundarias

/-- Art. 347 COESC: verificador de registrabilidad de diseño industrial (4 prohibiciones). -/
def disenoIndustrialEsRegistrableArt347 (causal : Option CausalNoRegistroDisenoArt347)
    (esSistemaModular : Bool) : Bool :=
  match causal with
  | none => true
  | some .formaNecesariaMontajeNoModular => esSistemaModular
  | some _ => false

/-- Art. 348 COESC: titularidad del diseño por diseñador o primer solicitante/prioridad. -/
def derechoRegistroDisenoCorrespondeArt348 (esDisenadorOCesionario
    primeraSolicitudOPrioridadMasAntigua : Bool) : Bool :=
  esDisenadorOCesionario && primeraSolicitudOPrioridadMasAntigua

def plazoProteccionDisenoAniosArt352 : Anios := ⟨10⟩

/-- Art. 352 COESC: vigencia de 10 años del registro de diseño industrial desde solicitud o prioridad. -/
def disenoIndustrialVigenteArt352 (aniosDesdePresentacionOPrioridad : Anios) : Bool :=
  aniosDesdePresentacionOPrioridad.valor ≤ plazoProteccionDisenoAniosArt352.valor

/-- Art. 353 COESC: exclusión de fabricación, venta o importación comercial incluso con diferencias secundarias. -/
def titularDisenoPuedeImpedirArt353 (tieneConsentimiento conFinesComerciales
    incorporaIgualOSimilarOSecundaria : Bool) : Bool :=
  !tieneConsentimiento && conFinesComerciales && incorporaIgualOSimilarOSecundaria

/-- Art. 354 COESC: exclusión del alcance de diseño por función técnica o montaje mecánico no modular. -/
def alcanceDisenoCubreCaracteristicaArt354 (dictadaPorFuncionTecnicaSinAporte
    necesariaParaMontaje esSistemaModular : Bool) : Bool :=
  !dictadaPorFuncionTecnicaSinAporte && (!necesariaParaMontaje || esSistemaModular)

/-- Art. 355 COESC: agotamiento internacional de diseños industriales (incluye vínculo económico). -/
def agotamientoDisenoAplicaArt355 (introducidoConConsentimientoOVinculado : Bool) : Bool :=
  introducidoConConsentimientoOVinculado

/-- Art. 356 COESC: procedencia de nulidad absoluta de registro de diseño industrial. -/
def procedeNulidadAbsolutaDisenoArt356 (causal : Option CausalNulidadDisenoArt356)
    (deOficioOInteresLegitimo : Bool) : Bool :=
  causal.isSome && deOficioOInteresLegitimo

-- ---- Marcas (Arts. 359–394) ----

/-- Art. 359 COESC: aptitud distintiva, representación gráfica y reglas de marcas del sector público. -/
def signoAptoParaMarcaArt359 (_tipo : TipoSignoMarcarioArt359)
    (aptoParaDistinguir susceptibleRepresentacionGrafica esEntidadPublica
    reflejaIdentidadCultural decisionMotivadaMaxAutoridad esGAD aprobadoPorConsejoGAD : Bool) : Bool :=
  aptoParaDistinguir && susceptibleRepresentacionGrafica &&
  (!esEntidadPublica ||
   (reflejaIdentidadCultural && decisionMotivadaMaxAutoridad && (!esGAD || aprobadoPorConsejoGAD)))

/-- Art. 360 COESC: verificación de 19 prohibiciones absolutas y excepción por distintividad adquirida. -/
def marcaSuperaProhibicionAbsolutaArt360 (causal : Option CausalProhibicionAbsolutaMarcaArt360)
    (adquirioDistintividadUsoConstante esEnvase3DNoNaturalNoTecnicoNiValorSustancial : Bool) : Bool :=
  match causal with
  | none => true
  | some .careceDistintividad => adquirioDistintividadUsoConstante
  | some .descriptivoOLaudatorio => adquirioDistintividadUsoConstante
  | some .designacionComunOUsual => adquirioDistintividadUsoConstante
  | some .colorAisladoSinForma => adquirioDistintividadUsoConstante
  | some .formaUsualONaturalOFuncional =>
      adquirioDistintividadUsoConstante && esEnvase3DNoNaturalNoTecnicoNiValorSustancial
  | some _ => false

/-- Art. 361 COESC: verificación de 9 prohibiciones relativas frente a derechos de terceros. -/
def marcaSuperaProhibicionRelativaArt361 (causal : Option CausalProhibicionRelativaMarcaArt361)
    (tieneConsentimientoTitularOComunidadUOtorgante : Bool) : Bool :=
  match causal with
  | none => true
  | some .identidadONombreImagenPersonaSinConsentimiento => tieneConsentimientoTitularOComunidadUOtorgante
  | some .infraccionPropiedadIndustrialOAutorTercero => tieneConsentimientoTitularOComunidadUOtorgante
  | some .pueblosComunidadesIndigenasAfroLocalesSinConsentimiento => tieneConsentimientoTitularOComunidadUOtorgante
  | some .medallasPremiosDiplomasSinOtorgante => tieneConsentimientoTitularOComunidadUOtorgante
  | some _ => false

/-- Art. 364 COESC: adquisición por registro y uso conforme sin alterar carácter distintivo. -/
def usoMarcaConformeRegistroArt364 (marcaRegistrada variacionesAlteranDistintividad : Bool) : Bool :=
  marcaRegistrada && !variacionesAlteranDistintividad

def plazoRenovacionAnticipadaMarcaMesesArt366 : Meses := ⟨6⟩
def plazoGraciaRenovacionMarcaMesesArt366 : Meses := ⟨6⟩

/-- Art. 366 COESC: oportunidad de solicitud de renovación de marca (6 meses antes o 6 de gracia). -/
def renovacionMarcaEnPlazoArt366 (antesDeExpiracion : Bool) (mesesDesdeOAntesVencimiento : Meses) : Bool :=
  if antesDeExpiracion then
    mesesDesdeOAntesVencimiento.valor ≤ plazoRenovacionAnticipadaMarcaMesesArt366.valor
  else
    mesesDesdeOAntesVencimiento.valor ≤ plazoGraciaRenovacionMarcaMesesArt366.valor

/-- Art. 367 COESC: facultades de exclusión del titular de marca frente a actos de terceros. -/
def titularMarcaPuedeImpedirArt367 (acto : ActoExclusivoMarcaArt367)
    (tieneConsentimiento signoYProductosIdenticos riesgoConfusionODilucion : Bool) : Bool :=
  if tieneConsentimiento then false
  else
    match acto with
    | .usoComercialRiesgoConfusionOAsociacion => signoYProductosIdenticos || riesgoConfusionODilucion
    | .usoComercialContraMarcaNotoria => riesgoConfusionODilucion
    | .usoPublicoNoComercialContraMarcaNotoria => riesgoConfusionODilucion
    | _ => true

/-- Art. 368 COESC: calificación de actos de uso de un signo en el comercio. -/
def constituyeUsoComercioMarcaArt368 (introduceVendeDistribuye
    importaExportaAlmacenaTransporta empleaEnPublicidadODocs : Bool) : Bool :=
  introduceVendeDistribuye || importaExportaAlmacenaTransporta || empleaEnPublicidadODocs

/-- Art. 371 COESC: agotamiento internacional de marca tras introducción comercial en cualquier país. -/
def agotamientoMarcaAplicaArt371 (introducidoEnComercioCualquierPais : Bool) : Bool :=
  introducidoEnComercioCualquierPais

/-- Art. 372 COESC: marcas homónimas en distintos países y excepción de no uso local (Art. 380). -/
def comercializacionMarcaExtranjeraPermitidaArt372 (existeAcuerdoInscritoSinConfusion
    marcaLocalEnUso causaJustificadaNoUso : Bool) : Bool :=
  existeAcuerdoInscritoSinConfusion || (!marcaLocalEnUso && !causaJustificadaNoUso)

/-- Art. 373 COESC: obligación de indicar origen visible en marcas con nombre geográfico. -/
def comercializacionMarcaGeograficaLicitaArt373 (marcaEsNombreGeografico
    indicaOrigenVisibleYLegible : Bool) : Bool :=
  !marcaEsNombreGeografico || indicaOrigenVisibleYLegible

/-- Art. 374 COESC: transferencia de marca (escrita, inscrita y sin riesgo de confusión/asociación). -/
def transferenciaMarcaEficazArt374 (constaPorEscrito inscritaAnteAutoridad
    acarreaRiesgoConfusionOAsociacion : Bool) : Bool :=
  constaPorEscrito && inscritaAnteAutoridad && !acarreaRiesgoConfusionOAsociacion

/-- Art. 375 COESC: eficacia de licencia de marca condicionada a inscripción ante autoridad. -/
def licenciaMarcaEficazArt375 (inscritaAnteAutoridad : Bool) : Bool :=
  inscritaAnteAutoridad

/-- Art. 376 COESC: control de competencia en contratos de marca y autorización expresa en sub-licencia. -/
def contratoYSublicenciaMarcaValidaArt376 (ajustaRegimenComunYCompetencia esSublicencia
    autorizacionExpresaTitular : Bool) : Bool :=
  ajustaRegimenComunYCompetencia && (!esSublicencia || autorizacionExpresaTitular)

/-- Art. 377 COESC: validez de notificaciones al registro ante omisión de inscribir cambios. -/
def notificacionMarcaValidaArt377 (cambioInscrito notificadoADatosEnRegistro : Bool) : Bool :=
  cambioInscrito || notificadoADatosEnRegistro

def plazoFaltaUsoMarcaAniosArt378 : Anios := ⟨3⟩
def plazoEsperaInicioCancelacionAniosArt378 : Anios := ⟨3⟩

/-- Art. 378 COESC: procedencia de cancelación de marca por 3 años consecutivos de falta de uso. -/
def procedeCancelacionPorFaltaUsoArt378 (aniosDesdeResolucionRegistro aniosConsecutivosSinUso : Anios)
    (motivoJustificado : Bool) : Bool :=
  !motivoJustificado &&
  aniosDesdeResolucionRegistro.valor ≥ plazoEsperaInicioCancelacionAniosArt378.valor &&
  aniosConsecutivosSinUso.valor ≥ plazoFaltaUsoMarcaAniosArt378.valor

/-- Art. 379 COESC: eximentes de cancelación por fuerza mayor, caso fortuito o limitaciones oficiales. -/
def faltaUsoJustificadaArt379 (fuerzaMayor casoFortuito limitacionOficialBienesServicios : Bool) : Bool :=
  fuerzaMayor || casoFortuito || limitacionOficialBienesServicios

/-- Art. 380 COESC: determinación de uso efectivo de marca (incluye terceros genuinos y exportación). -/
def marcaSeEncuentraEnUsoArt380 (disponibleEnCantidadYModoNormal
    productosGenuinosPorTerceros soloParaExportacionDesdeEcuador : Bool) : Bool :=
  disponibleEnCantidadYModoNormal || productosGenuinosPorTerceros || soloParaExportacionDesdeEcuador

/-- Art. 381 COESC: variaciones no esenciales que no alteran carácter distintivo evitan cancelación. -/
def usoConVariacionNoDistintivaProtegidoArt381 (difiereDeRegistro alteraCaracterDistintivo : Bool) : Bool :=
  !difiereDeRegistro || !alteraCaracterDistintivo

/-- Art. 382 COESC: acreditación probatoria del uso de marca por el titular. -/
def titularAcreditaUsoMarcaArt382 (presentoFacturasContabilidadOAuditoriaRegularidadYCantidad : Bool) : Bool :=
  presentoFacturasContabilidadOAuditoriaRegularidadYCantidad

/-- Art. 383 COESC: procedencia de cancelación parcial o reducción de lista de productos/servicios. -/
def reduccionParcialMarcaProcedeArt383 (faltaUsoSoloAlgunosProductos : Bool) : Bool :=
  faltaUsoSoloAlgunosProductos

def plazoDerechoPreferenteCancelacionMesesArt384 : Meses := ⟨3⟩

/-- Art. 384 COESC: vigencia del derecho preferente hasta 3 meses tras firmeza de cancelación. -/
def derechoPreferenteCancelacionVigenteArt384 (resolucionFavorable
    solicitoDentroDe3MesesDesdeFirmeza : Bool) (mesesDesdeFirmeza : Meses) : Bool :=
  resolucionFavorable && solicitoDentroDe3MesesDesdeFirmeza &&
  mesesDesdeFirmeza.valor ≤ plazoDerechoPreferenteCancelacionMesesArt384.valor

/-- Art. 385 COESC: cancelación por vulgarización (tolerancia/provocación + 3 requisitos copulativos). -/
def procedeCancelacionPorGenerificacionArt385 (titularProvocoOTolero necesidadCompetidores
    usoGeneralizadoComoGenerico desconocimientoProcedenciaEmpresarial : Bool) : Bool :=
  titularProvocoOTolero && necesidadCompetidores &&
  usoGeneralizadoComoGenerico && desconocimientoProcedenciaEmpresarial

def plazoContestacionCancelacionMarcaDiasArt386 : Dias := ⟨60⟩

/-- Art. 386 COESC: oportunidad de contestación del titular dentro del término de 60 días. -/
def contestacionCancelacionEnPlazoArt386 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor ≤ plazoContestacionCancelacionMarcaDiasArt386.valor

/-- Art. 387 COESC: admisibilidad y eficacia de renuncia total o parcial a registro de marca. -/
def renunciaMarcaAdmisibleYEficazArt387 (existenEmbargosODerechosInscritos
    consentimientoExpresoTerceros inscritaAnteAutoridad : Bool) : Bool :=
  (!existenEmbargosODerechosInscritos || consentimientoExpresoTerceros) && inscritaAnteAutoridad

/-- Art. 388 COESC: procedencia imprescriptible de nulidad absoluta de registro de marca. -/
def procedeNulidadAbsolutaMarcaArt388 (causal : Option CausalNulidadAbsolutaMarcaArt388)
    (deOficioOInteresLegitimo : Bool) : Bool :=
  causal.isSome && deOficioOInteresLegitimo

def plazoNulidadRelativaMarcaAniosArt389 : Anios := ⟨5⟩

/-- Art. 389 COESC: procedencia y prescripción de 5 años de acción de nulidad relativa de marca. -/
def nulidadRelativaMarcaProcedeArt389 (causal : Option CausalNulidadRelativaMarcaArt389)
    (aniosDesdeConcesion : Anios) : Bool :=
  causal.isSome && aniosDesdeConcesion.valor ≤ plazoNulidadRelativaMarcaAniosArt389.valor

/-- Art. 390 COESC: convalidación si la causal dejó de ser aplicable al resolverse. -/
def causalNulidadSubsisteAlResolverArt390 (aplicableAlResolverse : Bool) : Bool :=
  aplicableAlResolverse

/-- Art. 391 COESC: nulidad parcial limitada a los productos o servicios afectados. -/
def nulidadParcialMarcaAplicaArt391 (causalSoloAfectaAlgunos : Bool) : Bool :=
  causalSoloAfectaAlgunos

def plazoPruebasNulidadMarcaMesesArt392 : Meses := ⟨2⟩
def prorrogaPruebasNulidadMarcaMesesArt392 : Meses := ⟨2⟩

/-- Art. 392 COESC: plazo de 2 meses prorrogable por 2 meses adicionales en nulidad de marca. -/
def pruebasNulidadMarcaEnPlazoArt392 (mesesDesdeNotificacion : Meses)
    (solicitoProrrogaAntesVencimiento : Bool) : Bool :=
  let tope :=
    if solicitoProrrogaAntesVencimiento then
      plazoPruebasNulidadMarcaMesesArt392.valor + prorrogaPruebasNulidadMarcaMesesArt392.valor
    else
      plazoPruebasNulidadMarcaMesesArt392.valor
  mesesDesdeNotificacion.valor ≤ tope

/-- Art. 394 COESC: caducidad de pleno derecho de la marca si no se renueva incluido período de gracia. -/
def marcaCaducadaPorFaltaRenovacionArt394 (solicitoRenovacionEnTerminoIncluyendoGracia : Bool) : Bool :=
  !solicitoRenovacionEnTerminoIncluyendoGracia

-- ---- Lemas comerciales, marcas colectivas, certificación y marca país (Arts. 396–414) ----

/-- Art. 396 COESC: prohibición de alusiones o expresiones perjudiciales en lemas comerciales. -/
def lemaComercialRegistrableArt396 (contieneAlusionesOExpresionesPerjudiciales : Bool) : Bool :=
  !contieneAlusionesOExpresionesPerjudiciales

/-- Art. 397 COESC: deber de especificar la marca registrada o en trámite complementada. -/
def solicitudLemaEspecificaMarcaArt397 (especificaMarcaRegistradaOEnTramite : Bool) : Bool :=
  especificaMarcaRegistradaOEnTramite

/-- Art. 398 COESC: transferencia o licencia conjunta obligatoria del lema con su marca. -/
def disposicionConjuntaLemaValidaArt398 (conjuntaConMarcaComplementada : Bool) : Bool :=
  conjuntaConMarcaComplementada

/-- Art. 399 COESC: sujeción de vigencia del lema comercial a vigencia de la marca complementada. -/
def lemaComercialVigenteArt399 (marcaComplementadaVigente : Bool) : Bool :=
  marcaComplementadaVigente

/-- Art. 400 COESC: prueba conjunta del uso del lema con la marca (incluye publicidad y mercado). -/
def usoLemaAcreditadoArt400 (acreditadoConUsoMarca acreditadoEnPublicidadOMercado : Bool) : Bool :=
  acreditadoConUsoMarca && acreditadoEnPublicidadOMercado

def minPersonasMarcaColectivaArt401 : Nat := 2

/-- Art. 401 COESC: definición de marca colectiva para 2 o más personas bajo control de titular. -/
def esMarcaColectivaValidaArt401 (numPersonasOEmpresas : Nat) (bajoControlTitular : Bool) : Bool :=
  numPersonasOEmpresas ≥ minPersonasMarcaColectivaArt401 && bajoControlTitular

/-- Art. 402 COESC: entidades asociativas, cooperativas y EPS legalmente establecidas legitimadas. -/
def legitimadoMarcaColectivaArt402 (asociacionOrganizacionCooperativaOEPS legalmenteEstablecida : Bool) : Bool :=
  asociacionOrganizacionCooperativaOEPS && legalmenteEstablecida

/-- Art. 404 COESC: uso reservado a integrantes, prohibición de sub-licencias e inscripción obligatoria. -/
def usoYLicenciaMarcaColectivaValidaArt404 (usoPorIntegrantes esSublicencia
    inscritaAnteAutoridad : Bool) : Bool :=
  usoPorIntegrantes && !esSublicencia && inscritaAnteAutoridad

/-- Art. 406 COESC: definición de marca de certificación de calidad, origen u otra característica. -/
def esMarcaCertificacionValidaArt406 (certificaCalidadOrigenOCaracteristica : Bool) : Bool :=
  certificaCalidadOrigenOCaracteristica

/-- Art. 407 COESC: aptitud del titular (empresa/institución pública/privada u organismo internacional). -/
def titularAptoMarcaCertificacionArt407 (empresaInstitucionPublicaPrivadaUOrgEstatalRegionalInternacional : Bool) : Bool :=
  empresaInstitucionPublicaPrivadaUOrgEstatalRegionalInternacional

/-- Art. 408 COESC: reglas de uso obligatorias e inscripción de reglas y modificaciones. -/
def reglasUsoMarcaCertificacionValidasArt408 (acompanadasConSolicitud definenProductosYControl
    reglasYModificacionesInscritas : Bool) : Bool :=
  acompanadasConSolicitud && definenProductosYControl && reglasYModificacionesInscritas

/-- Art. 409 COESC: autorización abierta según reglas y prohibición de uso para productos propios del titular. -/
def usoAutorizadoMarcaCertificacionValidoArt409 (cumpleReglasUso esProductoOServicioPropioTitular : Bool) : Bool :=
  cumpleReglasUso && !esProductoOServicioPropioTitular

/-- Art. 412 COESC: declaratoria de marca país por decreto ejecutivo previo informe favorable de DI. -/
def declaratoriaMarcaPaisValidaArt412 (porDecretoEjecutivo informeFavorableAutoridadDI
    noAfectaDerechosTerceros : Bool) : Bool :=
  porDecretoEjecutivo && informeFavorableAutoridadDI && noAfectaDerechosTerceros

/-- Art. 413 COESC: titularidad estatal y ejercicio mediante órgano competente del decreto. -/
def gestionMarcaPaisAutorizadaArt413 (titularEstado ejercidaPorOrganoDelDecreto : Bool) : Bool :=
  titularEstado && ejercidaPorOrganoDelDecreto

/-- Art. 414 COESC: registro independiente y prohibición de uso sin autorización del órgano competente. -/
def usoMarcaPaisAutorizadoArt414 (registroIndependiente autorizacionOrganoCompetente : Bool) : Bool :=
  registroIndependiente && autorizacionOrganoCompetente

-- ---- Nombres comerciales, rótulos, apariencias distintivas, DO y ETG (Arts. 415–454) ----

/-- Art. 415 COESC: aptitud identificadora de nombre comercial e independencia de denominación social. -/
def esNombreComercialAptoArt415 (aptoParaIdentificarActividadODistinguir : Bool) : Bool :=
  aptoParaIdentificarActividadODistinguir

/-- Art. 417 COESC: eficacia de renuncia al registro de nombre comercial desde solicitud ante oficina. -/
def renunciaNombreComercialEfectivaArt417 (solicitudPresentadaAnteOficina : Bool) : Bool :=
  solicitudPresentadaAnteOficina

/-- Art. 418 COESC: verificación de seis causales de prohibición de nombre comercial. -/
def nombreComercialProtegibleArt418 (causal : Option CausalProhibicionNombreComercialArt418) : Bool :=
  causal.isNone

def plazoRegistroNombreComercialAniosArt420 : Anios := ⟨10⟩

/-- Art. 420 COESC: vigencia de 10 años y renovación sucesiva previa prueba de uso. -/
def nombreComercialVigenteORenovableArt420 (aniosDesdeConcesionOUltimaRenovacion : Anios)
    (esRenovacion proboUso : Bool) : Bool :=
  aniosDesdeConcesionOUltimaRenovacion.valor ≤ plazoRegistroNombreComercialAniosArt420.valor &&
  (!esRenovacion || proboUso)

/-- Art. 421 COESC: facultad de exclusión del titular de nombre comercial (ordinario vs notorio). -/
def titularNombreComercialPuedeImpedirArt421 (riesgoConfusionOAsociacion esNotorio
    danoEconomicoPorDilucionOAprovechamiento : Bool) : Bool :=
  riesgoConfusionOAsociacion || (esNotorio && danoEconomicoPorDilucionOAprovechamiento)

/-- Art. 422 COESC: transferencia de nombre comercial válida solo conjuntamente con la empresa. -/
def transferenciaNombreComercialValidaArt422 (transferidaConjuntamenteConEmpresa : Bool) : Bool :=
  transferidaConjuntamenteConEmpresa

/-- Art. 424 COESC: definición de rótulo o enseña para distinguir establecimiento de comercio. -/
def esRotuloOEnsenaAptoArt424 (aptoDistinguirEstablecimiento : Bool) : Bool :=
  aptoDistinguirEstablecimiento

/-- Art. 426 COESC: definición de apariencia distintiva de establecimiento o producto. -/
def esAparienciaDistintivaAptaArt426 (conjuntoCaracteristicoAptoDistinguir : Bool) : Bool :=
  conjuntoCaracteristicoAptoDistinguir

/-- Art. 427 COESC: protección de apariencia distintiva por distintividad inherente o adquirida en Ecuador. -/
def aparienciaDistintivaProtegibleArt427 (inherentementeDistintiva
    adquirioDistintividadEnEcuador : Bool) : Bool :=
  inherentementeDistintiva || adquirioDistintividadEnEcuador

/-- Art. 428 COESC: requisitos de denominación de origen y regla de coexistencia equitativa de homónimas. -/
def denominacionOrigenDefinidaYHomominiaArt428 (calidadImputableAMedioGeograficoNaturalYHumano
    esHomonima diferenciacionEquitativaSinEngano : Bool) : Bool :=
  calidadImputableAMedioGeograficoNaturalYHumano &&
  (!esHomonima || diferenciacionEquitativaSinEngano)

def fechaCorteUvaViticulturaArt429 : FechaCalendario := ⟨1995, 1, 1⟩

/-- Art. 429 COESC: prohibiciones para declarar DO (incluye variedad de uva al 1 de enero de 1995). -/
def denominacionOrigenDeclarableArt429 (causal : Option CausalProhibicionDOArt429)
    (esVariedadUva fechaExistenciaUva : FechaCalendario) : Bool :=
  match causal with
  | some _ => false
  | none =>
      !fechaLe fechaExistenciaUva fechaCorteUvaViticulturaArt429 ||
      esVariedadUva.anio == 0

/-- Art. 430 COESC: protección de DO a partir de la declaración de la autoridad competente. -/
def doProtegidaPorDeclaracionArt430 (existeDeclaracionAutoridadDI : Bool) : Bool :=
  existeDeclaracionAutoridadDI

/-- Art. 431 COESC: legitimación para solicitar declaración de DO (oficio, productores, autoridades). -/
def legitimadoSolicitarDeclaracionDOArt431 (deOficio productorOAsociacionDirecta
    autoridadCentralOGADCircunscripcion : Bool) : Bool :=
  deOficio || productorOAsociacionDirecta || autoridadCentralOGADCircunscripcion

/-- Art. 433 COESC: vigencia condicionada a la subsistencia de las condiciones que motivaron la DO. -/
def declaracionDOVigenteArt433 (subsistenCondicionesMotivantes : Bool) : Bool :=
  subsistenCondicionesMotivantes

/-- Art. 434 COESC: modificación de declaración de DO sujeta al procedimiento correspondiente. -/
def modificacionDOProcedenteArt434 (sujetaAProcedimientoDeclaracion : Bool) : Bool :=
  sujetaAProcedimientoDeclaracion

/-- Art. 435 COESC: autorización de uso de DO dentro de la zona geográfica declarada. -/
def habilitadoAutorizacionUsoDOArt435 (dedicadoDirectamenteProduccionExtraccion
    dentroZonaGeograficaDeclarada : Bool) : Bool :=
  dedicadoDirectamenteProduccionExtraccion && dentroZonaGeograficaDeclarada

def plazoAutorizacionUsoDOAniosArt437 : Anios := ⟨10⟩

/-- Art. 437 COESC: vigencia de 10 años de autorización de uso de DO renovable indefinidamente. -/
def autorizacionUsoDOVigenteArt437 (aniosDesdeConcesionORenovacion : Anios) : Bool :=
  aniosDesdeConcesionORenovacion.valor ≤ plazoAutorizacionUsoDOAniosArt437.valor

/-- Art. 438 COESC: cancelación de autorización de uso por utilización contraria a la declaración. -/
def procedeCancelacionUsoDOArt438 (usoNoCorrespondeADeclaracion : Bool) : Bool :=
  usoNoCorrespondeADeclaracion

/-- Art. 439 COESC: nulidad de autorización de uso concedida en contravención del Capítulo XII. -/
def procedeNulidadUsoDOArt439 (concedidaEnContravencionCapitulo : Bool) : Bool :=
  concedidaEnContravencionCapitulo

/-- Art. 440 COESC: exclusividad de uso y empleo de leyenda "DENOMINACIÓN DE ORIGEN". -/
def usoExclusivoYEtiquetaDOValidoArt440 (establecimientoEnZonaGeografica
    autorizadoParaUsarDO empleaLeyendaDO : Bool) : Bool :=
  establecimientoEnZonaGeografica && (!empleaLeyendaDO || autorizadoParaUsarDO)

/-- Art. 441 COESC: autorización de oficina reguladora u agrupación de beneficiarios legalmente reconocida. -/
def oficinaReguladoraDOAutorizableArt441 (legalmenteReconocida cumpleReglamentoYControl : Bool) : Bool :=
  legalmenteReconocida && cumpleReglamentoYControl

/-- Art. 442 COESC: prohibición de uso ajeno a zona geográfica con riesgo de confusión sobre origen. -/
def usoDOAjenoProhibidoArt442 (autorizadoEnZonaGeografica generaRiesgoConfusionOrigen : Bool) : Bool :=
  !autorizadoEnZonaGeografica && generaRiesgoConfusionOrigen

/-- Art. 443 COESC: protección estricta para vinos y bebidas espirituosas incluso con aclaraciones. -/
def usoDOVinoEspirituosaLicitoArt443 (originarioLugarDesignado : Bool) : Bool :=
  originarioLugarDesignado

def fechaCorteVinosADPICArt444 : FechaCalendario := ⟨1994, 4, 15⟩
def plazoUsoContinuoVinoAniosArt444 : Anios := ⟨10⟩

/-- Art. 444 COESC: excepción histórica por uso continuo de 10 años o buena fe antes del 15/04/1994. -/
def excepcionUsoPrevioVinoAplicaArt444 (fechaInicioUso : FechaCalendario)
    (aniosUsoContinuoAntesCorte : Anios) (usoContinuoDeBuenaFe : Bool) : Bool :=
  fechaLt fechaInicioUso fechaCorteVinosADPICArt444 &&
  (aniosUsoContinuoAntesCorte.valor ≥ plazoUsoContinuoVinoAniosArt444.valor || usoContinuoDeBuenaFe)

/-- Art. 445 COESC: reconocimiento de DO extranjera sujeto a convenio, vigencia y uso en país de origen. -/
def doExtranjeraReconocibleArt445 (previstaEnConvenioVigente protegidaEnPaisOrigen
    enUsoEnPaisOrigen : Bool) : Bool :=
  previstaEnConvenioVigente && protegidaEnPaisOrigen && enUsoEnPaisOrigen

/-- Art. 446 COESC: imposibilidad de considerar genérica una DO mientras subsista su protección. -/
def doPuedeConsiderarseGenericaArt446 (protegidaEnEcuadorOPaisOrigen : Bool) : Bool :=
  !protegidaEnEcuadorOPaisOrigen

/-- Art. 447 COESC: habilitación de mención "Especialidad Tradicional Garantizada" o "ETG". -/
def usoMencionETGValidoArt447 (productoAgricolaOAlimenticioTradicional cuentaConProteccionETG : Bool) : Bool :=
  productoAgricolaOAlimenticioTradicional && cuentaConProteccionETG

/-- Art. 448 COESC: diferenciación tradicional de ETG no ligada exclusivamente a origen geográfico. -/
def etgCumpleDiferenciacionNoGeograficaArt448 (diferenciacionPorMetodoOIngredientesTradicionales
    caracteristicasLimitadasAOrigenGeografico : Bool) : Bool :=
  diferenciacionPorMetodoOIngredientesTradicionales && !caracteristicasLimitadasAOrigenGeografico

/-- Art. 449 COESC: prohibición de declarar ETG si incumple Art. 447 o es variedad vegetal registrada. -/
def etgDeclarableArt449 (ajustaDefinicionArt447 registradoPreviamenteComoVariedadVegetal : Bool) : Bool :=
  ajustaDefinicionArt447 && !registradoPreviamenteComoVariedadVegetal

/-- Art. 450 COESC: legitimación de agrupación productora únicamente para productos que obtenga. -/
def agrupacionLegitimadaETGArt450 (esAgrupacionProductoresOFabricantes
    produceUObtieneElProducto : Bool) : Bool :=
  esAgrupacionProductoresOFabricantes && produceUObtieneElProducto

/-- Art. 451 COESC: sujeción obligatoria del producto ETG al pliego de condiciones. -/
def productoConformePliegoETGArt451 (cinioAPliegoCondiciones : Bool) : Bool :=
  cinioAPliegoCondiciones

/-- Art. 452 COESC: completitud de los ocho elementos obligatorios del pliego de condiciones ETG. -/
def pliegoCondicionesETGValidoArt452 (elementos : List ElementoPliegoETGArt452)
    (nombreMeramenteGeneralOEnganoso : Bool) : Bool :=
  !nombreMeramenteGeneralOEnganoso &&
  [ .nombreEspecificoTradicionalNoEnganoso
  , .descripcionCaracteristicasFisicoQuimicasOrganolepticas
  , .descripcionMetodoComposicionElaboracion
  , .naturalezaYCaracteristicasMateriaPrima
  , .metodoElaboracionProducto
  , .elementosClaveCaracteristicasEspecificas
  , .elementosClaveCaracterTradicional
  , .requisitosMinimosYControlRegulacion ].all (fun e => elementos.contains e)

/-- Art. 454 COESC: legitimación universal de reclamo de alerta ante agrupación de ETG. -/
def reclamoAlertaETGProcedenteArt454 (personaInteresada riesgoIdentidadOEnganoConsumidor : Bool) : Bool :=
  personaInteresada && riesgoIdentidadOEnganoConsumidor

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-324", categoria := .regla_derrotable, resumen := "Aplica normas de patentes a modelos de utilidad reduciendo plazos de trámite al 50 % y publicación a 12 meses.", funcionesAsociadas := ["porcentajeReduccionPlazoModeloUtilidadBpsArt324", "plazoPublicacionModeloUtilidadMesesArt324", "tramiteYPublicacionModeloUtilidadArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Fija duración de protección de 10 años para modelos de utilidad desde la fecha de solicitud.", funcionesAsociadas := ["plazoProteccionModeloUtilidadAniosArt325", "modeloUtilidadVigenteArt325"] }
  , { unidadId := "art-326", categoria := .regla_derrotable, resumen := "Exige originalidad de esquema de trazado (esfuerzo propio y no corriente, o combinación original).", funcionesAsociadas := ["esquemaTrazadoOriginalArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Atribuye derecho al registro de esquema de trazado al diseñador y codiseñadores en común.", funcionesAsociadas := ["legitimoSolicitanteEsquemaArt327"] }
  , { unidadId := "art-328", categoria := .no_operativa, resumen := "Norma de remisión pura al artículo 276 sobre titularidad en centros educativos y de investigación.", funcionesAsociadas := [] }
  , { unidadId := "art-329", categoria := .no_operativa, resumen := "Norma de remisión pura al artículo 277 sobre titularidad bajo contrato de obra o relación laboral.", funcionesAsociadas := [] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Impone plazo de 2 años desde primera explotación comercial para solicitar registro de esquema de trazado.", funcionesAsociadas := ["plazoRegistroTrasExplotacionEsquemaAniosArt330", "solicitudEsquemaEnPlazoArt330"] }
  , { unidadId := "art-331", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre contenido y trámite de solicitud de esquema de trazado.", funcionesAsociadas := [] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Fija protección de 10 años desde explotación o solicitud y caducidad tope de 15 años desde creación.", funcionesAsociadas := ["plazoEsquemaDesdeEventoAniosArt332", "plazoCaducidadAbsolutaEsquemaAniosArt332", "esquemaTrazadoVigenteArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Declara protección independiente de si el circuito o artículo incorpora el esquema de trazado.", funcionesAsociadas := ["proteccionEsquemaIndependienteSoporteArt333"] }
  , { unidadId := "art-334", categoria := .regla_derrotable, resumen := "Otorga derecho de exclusión comercial sobre reproducción, importación, venta o distribución de esquemas y artículos.", funcionesAsociadas := ["titularEsquemaPuedeImpedirArt334"] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Excluye de protección ideas, algoritmos, conceptos, procesos, sistemas o información codificada.", funcionesAsociadas := ["elementoEsquemaProtegibleArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Enumera cuatro excepciones al derecho sobre esquemas (privado no comercial, evaluación, enseñanza, Art. 5 París).", funcionesAsociadas := ["ExcepcionEsquemaTrazadoArt336", "excepcionEsquemaTrazadoArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Establece agotamiento internacional de derechos tras introducción comercial del esquema en cualquier país.", funcionesAsociadas := ["agotamientoEsquemaAplicaArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Autoriza explotación de un segundo esquema original desarrollado mediante evaluación o análisis del primero.", funcionesAsociadas := ["segundoEsquemaPorEvaluacionLicitoArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Excluye de impedimento a esquemas originales creados de forma independiente aunque sean idénticos.", funcionesAsociadas := ["esquemaIndependienteIdenticoLicitoArt339"] }
  , { unidadId := "art-340", categoria := .regla_mixta, resumen := "Exime de infracción al adquirente de buena fe y regula liquidación de existencias tras aviso pagando regalía.", funcionesAsociadas := ["actoAdquirenteEsquemaPermitidoArt340"] }
  , { unidadId := "art-341", categoria := .no_operativa, resumen := "Norma de remisión pura a los artículos 297 a 299 sobre transferencia y licencias.", funcionesAsociadas := [] }
  , { unidadId := "art-342", categoria := .regla_derrotable, resumen := "Fija cuatro causales de nulidad absoluta (total o parcial) del registro de esquema de trazado.", funcionesAsociadas := ["CausalNulidadEsquemaArt342", "procedeNulidadAbsolutaEsquemaArt342"] }
  , { unidadId := "art-343", categoria := .no_operativa, resumen := "Norma de remisión pura a los artículos 304 a 307 sobre nulidad relativa y procedimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-344", categoria := .regla_derrotable, resumen := "Habilita uso estatal o licencias obligatorias sobre esquemas por falta de uso, emergencia o anticompetencia.", funcionesAsociadas := ["licenciaObligatoriaEsquemaProcedeArt344"] }
  , { unidadId := "art-345", categoria := .definicion, resumen := "Define diseño industrial como apariencia bidimensional o tridimensional sin variar el destino del producto.", funcionesAsociadas := ["esDisenoIndustrialDefinidoArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Exige novedad absoluta para adquirir diseño industrial descartando diferencias secundarias.", funcionesAsociadas := ["disenoIndustrialEsNuevoArt346"] }
  , { unidadId := "art-347", categoria := .regla_derrotable, resumen := "Establece cuatro prohibiciones de registro de diseños (moral, función técnica, montaje no modular y CT).", funcionesAsociadas := ["CausalNoRegistroDisenoArt347", "disenoIndustrialEsRegistrableArt347"] }
  , { unidadId := "art-348", categoria := .regla_derrotable, resumen := "Atribuye derecho al registro de diseño industrial al diseñador o primer solicitante/prioridad más antigua.", funcionesAsociadas := ["derechoRegistroDisenoCorrespondeArt348"] }
  , { unidadId := "art-349", categoria := .no_operativa, resumen := "Norma de remisión pura al artículo 276 sobre titularidad de diseños en IES.", funcionesAsociadas := [] }
  , { unidadId := "art-350", categoria := .no_operativa, resumen := "Norma de remisión pura al artículo 277 sobre diseños bajo contrato de obra o relación laboral.", funcionesAsociadas := [] }
  , { unidadId := "art-351", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre solicitud y trámite de diseño industrial.", funcionesAsociadas := [] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Fija vigencia de 10 años para el registro de diseño industrial desde solicitud o prioridad.", funcionesAsociadas := ["plazoProteccionDisenoAniosArt352", "disenoIndustrialVigenteArt352"] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Otorga exclusividad frente a fabricación, venta o importación comercial incluso con diferencias secundarias.", funcionesAsociadas := ["titularDisenoPuedeImpedirArt353"] }
  , { unidadId := "art-354", categoria := .regla_derrotable, resumen := "Excluye del alcance del diseño elementos dictados por función técnica o montaje mecánico no modular.", funcionesAsociadas := ["alcanceDisenoCubreCaracteristicaArt354"] }
  , { unidadId := "art-355", categoria := .regla_derrotable, resumen := "Consagra agotamiento internacional de diseños industriales tras introducción comercial consentida o vinculada.", funcionesAsociadas := ["agotamientoDisenoAplicaArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Lista cuatro causales imprescriptibles de nulidad absoluta de registro de diseño industrial.", funcionesAsociadas := ["CausalNulidadDisenoArt356", "procedeNulidadAbsolutaDisenoArt356"] }
  , { unidadId := "art-357", categoria := .no_operativa, resumen := "Norma de remisión pura a los artículos 304 a 307 sobre nulidad.", funcionesAsociadas := [] }
  , { unidadId := "art-358", categoria := .no_operativa, resumen := "Norma de remisión pura a disposiciones de patentes aplicables a diseños industriales.", funcionesAsociadas := [] }
  , { unidadId := "art-359", categoria := .regla_derrotable, resumen := "Define marca con diez categorías de signos, representación gráfica y reglas de identidad cultural pública.", funcionesAsociadas := ["TipoSignoMarcarioArt359", "signoAptoParaMarcaArt359"] }
  , { unidadId := "art-360", categoria := .regla_derrotable, resumen := "Enumera diecinueve prohibiciones absolutas de marca y excepción por distintividad adquirida mediante uso.", funcionesAsociadas := ["CausalProhibicionAbsolutaMarcaArt360", "marcaSuperaProhibicionAbsolutaArt360"] }
  , { unidadId := "art-361", categoria := .regla_derrotable, resumen := "Enumera nueve prohibiciones relativas frente a derechos marcarios, identidad personal y pueblos indígenas/locales.", funcionesAsociadas := ["CausalProhibicionRelativaMarcaArt361", "marcaSuperaProhibicionRelativaArt361"] }
  , { unidadId := "art-363", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre requisitos y trámite de solicitud de marca.", funcionesAsociadas := [] }
  , { unidadId := "art-364", categoria := .regla_derrotable, resumen := "Atribuye exclusividad mediante registro y exige uso de la marca sin alterar su carácter distintivo.", funcionesAsociadas := ["usoMarcaConformeRegistroArt364"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Regula renovación marcaria en 6 meses previos o 6 de gracia sin prueba de uso.", funcionesAsociadas := ["plazoRenovacionAnticipadaMarcaMesesArt366", "plazoGraciaRenovacionMarcaMesesArt366", "renovacionMarcaEnPlazoArt366"] }
  , { unidadId := "art-367", categoria := .regla_derrotable, resumen := "Fija seis facultades de exclusión del titular marcario incluida presunción de confusión y marca notoria.", funcionesAsociadas := ["ActoExclusivoMarcaArt367", "titularMarcaPuedeImpedirArt367"] }
  , { unidadId := "art-368", categoria := .definicion, resumen := "Define los actos que constituyen uso de un signo en el comercio por terceros.", funcionesAsociadas := ["constituyeUsoComercioMarcaArt368"] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Establece agotamiento internacional de marca tras introducción comercial en cualquier país.", funcionesAsociadas := ["agotamientoMarcaAplicaArt371"] }
  , { unidadId := "art-372", categoria := .regla_derrotable, resumen := "Veda comercializar marca extranjera idéntica/similar salvo acuerdo inscrito o falta injustificada de uso local.", funcionesAsociadas := ["comercializacionMarcaExtranjeraPermitidaArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Exige indicar visible y legiblemente el origen cuando la marca consista en nombre geográfico.", funcionesAsociadas := ["comercializacionMarcaGeograficaLicitaArt373"] }
  , { unidadId := "art-374", categoria := .regla_derrotable, resumen := "Regula transferencia escrita e inscrita de marca facultando denegación por riesgo de confusión.", funcionesAsociadas := ["transferenciaMarcaEficazArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Condiciona eficacia de licencias de marca a su inscripción ante la autoridad competente.", funcionesAsociadas := ["licenciaMarcaEficazArt375"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Veda inscribir contratos marcarios anticompetitivos y exige autorización expresa para sub-licencias.", funcionesAsociadas := ["contratoYSublicenciaMarcaValidaArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Obliga a inscribir cambios de datos del titular bajo validez de notificaciones al registro.", funcionesAsociadas := ["notificacionMarcaValidaArt377"] }
  , { unidadId := "art-378", categoria := .regla_derrotable, resumen := "Habilita cancelación por falta de uso durante 3 años consecutivos tras 3 años del registro firme.", funcionesAsociadas := ["plazoFaltaUsoMarcaAniosArt378", "procedeCancelacionPorFaltaUsoArt378"] }
  , { unidadId := "art-379", categoria := .regla_determinista, resumen := "Exime cancelación cuando la falta de uso obedece a fuerza mayor, caso fortuito o limitación oficial.", funcionesAsociadas := ["faltaUsoJustificadaArt379"] }
  , { unidadId := "art-380", categoria := .regla_derrotable, resumen := "Define uso efectivo de marca incluyendo distribución por terceros de genuinos y exportación.", funcionesAsociadas := ["marcaSeEncuentraEnUsoArt380"] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Protege uso marcario que difiera solo en elementos que no alteran el carácter distintivo.", funcionesAsociadas := ["usoConVariacionNoDistintivaProtegidoArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Asigna carga de la prueba del uso marcario al titular mediante facturas, contabilidad o auditoría.", funcionesAsociadas := ["titularAcreditaUsoMarcaArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Dispone reducción parcial de lista de productos o servicios cuando la falta de uso no es total.", funcionesAsociadas := ["reduccionParcialMarcaProcedeArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Concede derecho preferente al registro invocable hasta 3 meses tras firmeza de cancelación.", funcionesAsociadas := ["plazoDerechoPreferenteCancelacionMesesArt384", "derechoPreferenteCancelacionVigenteArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Dispone cancelación por generificación cuando concurren tolerancia y tres elementos de vulgarización.", funcionesAsociadas := ["procedeCancelacionPorGenerificacionArt385"] }
  , { unidadId := "art-386", categoria := .regla_determinista, resumen := "Otorga término de 60 días desde notificación para contestar y probar en cancelación de marca.", funcionesAsociadas := ["plazoContestacionCancelacionMarcaDiasArt386", "contestacionCancelacionEnPlazoArt386"] }
  , { unidadId := "art-387", categoria := .regla_derrotable, resumen := "Permite renuncia total o parcial inscrita, vedada ante embargos o derechos sin consentimiento.", funcionesAsociadas := ["renunciaMarcaAdmisibleYEficazArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Establece cuatro causales imprescriptibles de nulidad absoluta de registro de marca.", funcionesAsociadas := ["CausalNulidadAbsolutaMarcaArt388", "procedeNulidadAbsolutaMarcaArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Fija tres causales de nulidad relativa de marca con prescripción de 5 años desde concesión.", funcionesAsociadas := ["CausalNulidadRelativaMarcaArt389", "plazoNulidadRelativaMarcaAniosArt389", "nulidadRelativaMarcaProcedeArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Prohíbe declarar nulidad de marca por causales que dejaron de ser aplicables al resolver.", funcionesAsociadas := ["causalNulidadSubsisteAlResolverArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Limita la declaración de nulidad únicamente a los productos o servicios afectados.", funcionesAsociadas := ["nulidadParcialMarcaAplicaArt391"] }
  , { unidadId := "art-392", categoria := .regla_derrotable, resumen := "Fija plazo de 2 meses prorrogable por 2 meses adicionales para pruebas en nulidad de marca.", funcionesAsociadas := ["pruebasNulidadMarcaEnPlazoArt392"] }
  , { unidadId := "art-393", categoria := .no_operativa, resumen := "Cláusula de reserva de acciones por daños y perjuicios.", funcionesAsociadas := [] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Dispone caducidad de pleno derecho de la marca por falta de solicitud de renovación oportuna.", funcionesAsociadas := ["marcaCaducadaPorFaltaRenovacionArt394"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Prohíbe adquirir lemas comerciales con alusiones o expresiones perjudiciales a productos o marcas.", funcionesAsociadas := ["lemaComercialRegistrableArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Exige especificar en la solicitud de lema la marca registrada o en trámite complementada.", funcionesAsociadas := ["solicitudLemaEspecificaMarcaArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Impone transferencia o licencia conjunta del lema comercial con la marca complementada.", funcionesAsociadas := ["disposicionConjuntaLemaValidaArt398"] }
  , { unidadId := "art-399", categoria := .regla_determinista, resumen := "Sujeta la vigencia del lema comercial a la vigencia del registro de marca complementada.", funcionesAsociadas := ["lemaComercialVigenteArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Exige probar uso del lema conjuntamente con su marca incluyendo uso publicitario o de mercado.", funcionesAsociadas := ["usoLemaAcreditadoArt400"] }
  , { unidadId := "art-401", categoria := .definicion, resumen := "Define marca colectiva para productos o servicios de dos o más personas bajo control de titular.", funcionesAsociadas := ["minPersonasMarcaColectivaArt401", "esMarcaColectivaValidaArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Legitima a asociaciones, grupos, cooperativas y EPS legalmente establecidas para adquirir marcas colectivas.", funcionesAsociadas := ["legitimadoMarcaColectivaArt402"] }
  , { unidadId := "art-403", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre solicitud y trámite de marca colectiva.", funcionesAsociadas := [] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Reserva uso de marca colectiva a integrantes, prohíbe sub-licencias y exige inscripción.", funcionesAsociadas := ["usoYLicenciaMarcaColectivaValidaArt404"] }
  , { unidadId := "art-405", categoria := .no_operativa, resumen := "Norma de remisión supletoria al Capítulo VI sobre marcas.", funcionesAsociadas := [] }
  , { unidadId := "art-406", categoria := .definicion, resumen := "Define marca de certificación como signo sobre calidad, origen o característica certificada por titular.", funcionesAsociadas := ["esMarcaCertificacionValidaArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Habilita como titular de marca de certificación a empresas privadas/públicas u organismos internacionales.", funcionesAsociadas := ["titularAptoMarcaCertificacionArt407"] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Exige acompañar e inscribir reglas de uso de marca de certificación y sus modificaciones.", funcionesAsociadas := ["reglasUsoMarcaCertificacionValidasArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Autoriza uso a quien cumpla reglas y prohíbe usar marca de certificación en productos propios del titular.", funcionesAsociadas := ["usoAutorizadoMarcaCertificacionValidoArt409"] }
  , { unidadId := "art-410", categoria := .no_operativa, resumen := "Norma de remisión supletoria al Capítulo VI sobre marcas.", funcionesAsociadas := [] }
  , { unidadId := "art-411", categoria := .definicion, resumen := "Define marca país como signo de identidad cultural, socio-económica, política y biodiversidad nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Dispone declaratoria de marca país mediante decreto ejecutivo previo informe favorable de DI.", funcionesAsociadas := ["declaratoriaMarcaPaisValidaArt412"] }
  , { unidadId := "art-413", categoria := .regla_determinista, resumen := "Atribuye titularidad estatal y gestión al órgano designado en el decreto de marca país.", funcionesAsociadas := ["gestionMarcaPaisAutorizadaArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Ordena registro independiente de marca país y veda su uso sin autorización del órgano competente.", funcionesAsociadas := ["usoMarcaPaisAutorizadoArt414"] }
  , { unidadId := "art-415", categoria := .definicion, resumen := "Define nombre comercial como signo identificador de actividad mercantil independiente de razón social.", funcionesAsociadas := ["esNombreComercialAptoArt415"] }
  , { unidadId := "art-417", categoria := .regla_determinista, resumen := "Dispone eficacia de la renuncia a nombre comercial desde la solicitud ante la oficina competente.", funcionesAsociadas := ["renunciaNombreComercialEfectivaArt417"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Enumera seis causales de no protección y prohibición de registro de nombres comerciales.", funcionesAsociadas := ["CausalProhibicionNombreComercialArt418", "nombreComercialProtegibleArt418"] }
  , { unidadId := "art-419", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria y al procedimiento de registro de marcas.", funcionesAsociadas := [] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Fija duración de 10 años del registro de nombre comercial renovable sucesivamente previa prueba de uso.", funcionesAsociadas := ["plazoRegistroNombreComercialAniosArt420", "nombreComercialVigenteORenovableArt420"] }
  , { unidadId := "art-421", categoria := .regla_derrotable, resumen := "Concede exclusión ante riesgo de confusión y protección reforzada por dilución a nombres notorios.", funcionesAsociadas := ["titularNombreComercialPuedeImpedirArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Limita la transferencia de un nombre comercial a su enajenación conjunta con la empresa.", funcionesAsociadas := ["transferenciaNombreComercialValidaArt422"] }
  , { unidadId := "art-423", categoria := .no_operativa, resumen := "Norma de remisión supletoria al Capítulo VI sobre marcas.", funcionesAsociadas := [] }
  , { unidadId := "art-424", categoria := .definicion, resumen := "Define rótulo o enseña como signo apto para distinguir un establecimiento de comercio.", funcionesAsociadas := ["esRotuloOEnsenaAptoArt424"] }
  , { unidadId := "art-425", categoria := .no_operativa, resumen := "Norma de remisión pura al régimen de protección y registro de nombres comerciales.", funcionesAsociadas := [] }
  , { unidadId := "art-426", categoria := .definicion, resumen := "Define apariencia distintiva como conjunto característico de colores, formas y presentaciones.", funcionesAsociadas := ["esAparienciaDistintivaAptaArt426"] }
  , { unidadId := "art-427", categoria := .regla_derrotable, resumen := "Equipara apariencia distintiva a marcas cuando sea inherentemente distintiva o adquiera aptitud en Ecuador.", funcionesAsociadas := ["aparienciaDistintivaProtegibleArt427"] }
  , { unidadId := "art-428", categoria := .regla_derrotable, resumen := "Define denominación de origen por vínculo geográfico y regula coexistencia equitativa de homónimas.", funcionesAsociadas := ["denominacionOrigenDefinidaYHomominiaArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Fija seis prohibiciones para declarar DO incluyendo marca previa de buena fe y uva al 01/01/1995.", funcionesAsociadas := ["fechaCorteUvaViticulturaArt429", "CausalProhibicionDOArt429", "denominacionOrigenDeclarableArt429"] }
  , { unidadId := "art-430", categoria := .regla_determinista, resumen := "Establece inicio de protección de DO a partir de declaración emitida por la autoridad competente.", funcionesAsociadas := ["doProtegidaPorDeclaracionArt430"] }
  , { unidadId := "art-431", categoria := .regla_determinista, resumen := "Legitima declaración de DO de oficio, por productores/asociaciones o autoridades centrales y GAD.", funcionesAsociadas := ["legitimadoSolicitarDeclaracionDOArt431"] }
  , { unidadId := "art-432", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria y al procedimiento de registro de marcas.", funcionesAsociadas := [] }
  , { unidadId := "art-433", categoria := .regla_derrotable, resumen := "Sujeta vigencia de declaración de DO a subsistencia de condiciones motivantes con posibilidad de restablecer.", funcionesAsociadas := ["declaracionDOVigenteArt433"] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Habilita modificación de declaración de DO siguiendo el procedimiento de declaración.", funcionesAsociadas := ["modificacionDOProcedenteArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Permite autorizar uso de DO a quienes produzcan, extraigan o elaboren directamente en la zona.", funcionesAsociadas := ["habilitadoAutorizacionUsoDOArt435"] }
  , { unidadId := "art-436", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre solicitud de autorización de uso de DO.", funcionesAsociadas := [] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Fija duración de 10 años renovables indefinidamente para la autorización de uso de DO.", funcionesAsociadas := ["plazoAutorizacionUsoDOAniosArt437", "autorizacionUsoDOVigenteArt437"] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Ordena cancelar autorización de uso de DO cuando se utilice en desacuerdo con la declaración.", funcionesAsociadas := ["procedeCancelacionUsoDOArt438"] }
  , { unidadId := "art-439", categoria := .regla_determinista, resumen := "Dispone nulidad de autorización de uso de DO concedida en contravención del Capítulo XII.", funcionesAsociadas := ["procedeNulidadUsoDOArt439"] }
  , { unidadId := "art-440", categoria := .regla_determinista, resumen := "Reserva uso de DO y mención DENOMINACIÓN DE ORIGEN a productores autorizados en la zona geográfica.", funcionesAsociadas := ["usoExclusivoYEtiquetaDOValidoArt440"] }
  , { unidadId := "art-441", categoria := .regla_determinista, resumen := "Habilita autorización de oficinas reguladoras o agrupaciones para control efectivo de DO.", funcionesAsociadas := ["oficinaReguladoraDOAutorizableArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Prohíbe uso de DO por ajenos a la zona cuando origine riesgo de confusión sobre el origen.", funcionesAsociadas := ["usoDOAjenoProhibidoArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Prohíbe absolutamente usar DO de vinos o espirituosas por no originarios incluso con expresiones tipo o estilo.", funcionesAsociadas := ["usoDOVinoEspirituosaLicitoArt443"] }
  , { unidadId := "art-444", categoria := .regla_derrotable, resumen := "Exime uso continuo de vinos/espirituosas por >= 10 años o buena fe antes del 15 de abril de 1994.", funcionesAsociadas := ["fechaCorteVinosADPICArt444", "plazoUsoContinuoVinoAniosArt444", "excepcionUsoPrevioVinoAplicaArt444"] }
  , { unidadId := "art-445", categoria := .regla_derrotable, resumen := "Condiciona reconocimiento de DO extranjera a convenio internacional y vigencia/uso en su país de origen.", funcionesAsociadas := ["doExtranjeraReconocibleArt445"] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Impide considerar genéricas o comunes las DO mientras subsista su protección en Ecuador u origen.", funcionesAsociadas := ["doPuedeConsiderarseGenericaArt446"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Define ETG por tradición cultural de materias o elaboración y otorga derecho a usar siglas ETG.", funcionesAsociadas := ["usoMencionETGValidoArt447"] }
  , { unidadId := "art-448", categoria := .regla_determinista, resumen := "Exige diferenciación tradicional en ETG y prohíbe registro basado únicamente en origen geográfico.", funcionesAsociadas := ["etgCumpleDiferenciacionNoGeograficaArt448"] }
  , { unidadId := "art-449", categoria := .regla_determinista, resumen := "Prohíbe declarar ETG si incumple definición Art. 447 o ya fue registrada como variedad vegetal.", funcionesAsociadas := ["etgDeclarableArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Reserva solicitud de ETG a agrupaciones productoras y solo para los productos que obtengan.", funcionesAsociadas := ["agrupacionLegitimadaETGArt450"] }
  , { unidadId := "art-451", categoria := .regla_determinista, resumen := "Exige ceñimiento estricto del producto ETG al pliego de condiciones de la agrupación.", funcionesAsociadas := ["productoConformePliegoETGArt451"] }
  , { unidadId := "art-452", categoria := .regla_determinista, resumen := "Fija ocho elementos obligatorios del pliego de condiciones ETG y veda nombres generales o engañosos.", funcionesAsociadas := ["ElementoPliegoETGArt452", "pliegoCondicionesETGValidoArt452"] }
  , { unidadId := "art-453", categoria := .no_operativa, resumen := "Norma de remisión al procedimiento de indicaciones geográficas y reglamento.", funcionesAsociadas := [] }
  , { unidadId := "art-454", categoria := .regla_determinista, resumen := "Habilita reclamo de alerta de cualquier interesado ante agrupación ETG para evitar engaño.", funcionesAsociadas := ["reclamoAlertaETGProcedenteArt454"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b4_modelo_utilidad_plazos_mitad_art324 :
    ∀ (d : Dias) (m : Meses) (sol : Bool),
      (tramiteYPublicacionModeloUtilidadArt324 d m sol).1.valor ≤ d.valor := by
  intro d m sol
  unfold tramiteYPublicacionModeloUtilidadArt324 aplicarPuntosBase
    porcentajeReduccionPlazoModeloUtilidadBpsArt324
  dsimp only
  omega

theorem thm_coesc_b4_esquema_trazado_caduca_a_los_15_anios_art332 :
    ∀ (aExp aCre : Anios),
      aCre.valor > 15 →
      esquemaTrazadoVigenteArt332 aExp aCre = false := by
  intro aExp aCre hcre
  unfold esquemaTrazadoVigenteArt332 plazoCaducidadAbsolutaEsquemaAniosArt332
  have hfalse : decide (aCre.valor ≤ 15) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hfalse]

theorem thm_coesc_b4_marca_colectiva_prohibe_sublicencias_art404 :
    ∀ (integ insc : Bool),
      usoYLicenciaMarcaColectivaValidaArt404 integ true insc = false := by
  intro integ insc
  cases integ <;> simp [usoYLicenciaMarcaColectivaValidaArt404]

theorem thm_coesc_b4_marca_certificacion_prohibida_productos_propios_art409 :
    ∀ (cumple : Bool),
      usoAutorizadoMarcaCertificacionValidoArt409 cumple true = false := by
  intro cumple
  cases cumple <;> rfl

theorem thm_coesc_b4_nombre_comercial_solo_transfiere_con_empresa_art422 :
    transferenciaNombreComercialValidaArt422 false = false ∧
    transferenciaNombreComercialValidaArt422 true = true := by
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b4_do_vinos_protegida_sin_origen_nunca_licita_art443 :
    usoDOVinoEspirituosaLicitoArt443 false = false ∧
    usoDOVinoEspirituosaLicitoArt443 true = true := by
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b4_do_protegida_nunca_generica_art446 :
    doPuedeConsiderarseGenericaArt446 true = false ∧
    doPuedeConsiderarseGenericaArt446 false = true := by
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b4_etg_no_puede_basarse_solo_en_geografia_art448 :
    ∀ (trad : Bool),
      etgCumpleDiferenciacionNoGeograficaArt448 trad true = false := by
  intro trad
  cases trad <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    -- Arts. 324–344 fronteras 5000 bps, 12 meses, 10 años, 2 años, 15 años
    (tramiteYPublicacionModeloUtilidadArt324 ⟨10000⟩ ⟨11⟩ false).1 = ⟨5000⟩ ∧
    (tramiteYPublicacionModeloUtilidadArt324 ⟨10000⟩ ⟨11⟩ false).2 = false ∧
    (tramiteYPublicacionModeloUtilidadArt324 ⟨10000⟩ ⟨12⟩ false).2 = true ∧
    (tramiteYPublicacionModeloUtilidadArt324 ⟨10000⟩ ⟨13⟩ false).2 = true ∧
    modeloUtilidadVigenteArt325 ⟨9⟩ = true ∧
    modeloUtilidadVigenteArt325 ⟨10⟩ = true ∧
    modeloUtilidadVigenteArt325 ⟨11⟩ = false ∧
    esquemaTrazadoOriginalArt326 true false false false = true ∧
    esquemaTrazadoOriginalArt326 true false true false = false ∧
    legitimoSolicitanteEsquemaArt327 true true = true ∧
    legitimoSolicitanteEsquemaArt327 false true = false ∧
    solicitudEsquemaEnPlazoArt330 true ⟨1⟩ = true ∧
    solicitudEsquemaEnPlazoArt330 true ⟨2⟩ = true ∧
    solicitudEsquemaEnPlazoArt330 true ⟨3⟩ = false ∧
    esquemaTrazadoVigenteArt332 ⟨9⟩ ⟨14⟩ = true ∧
    esquemaTrazadoVigenteArt332 ⟨10⟩ ⟨15⟩ = true ∧
    esquemaTrazadoVigenteArt332 ⟨11⟩ ⟨15⟩ = false ∧
    esquemaTrazadoVigenteArt332 ⟨10⟩ ⟨16⟩ = false ∧
    proteccionEsquemaIndependienteSoporteArt333 true true = true ∧
    proteccionEsquemaIndependienteSoporteArt333 false true = false ∧
    titularEsquemaPuedeImpedirArt334 true false true false = true ∧
    titularEsquemaPuedeImpedirArt334 true true true false = false ∧
    elementoEsquemaProtegibleArt335 true false = true ∧
    elementoEsquemaProtegibleArt335 true true = false ∧
    excepcionEsquemaTrazadoArt336 .ambitoPrivadoNoComercial false = true ∧
    excepcionEsquemaTrazadoArt336 .ambitoPrivadoNoComercial true = false ∧
    agotamientoEsquemaAplicaArt337 true = true ∧
    agotamientoEsquemaAplicaArt337 false = false ∧
    segundoEsquemaPorEvaluacionLicitoArt338 true true = true ∧
    segundoEsquemaPorEvaluacionLicitoArt338 true false = false ∧
    esquemaIndependienteIdenticoLicitoArt339 true true = true ∧
    esquemaIndependienteIdenticoLicitoArt339 false true = false ∧
    actoAdquirenteEsquemaPermitidoArt340 true true true true = true ∧
    actoAdquirenteEsquemaPermitidoArt340 true true true false = false ∧
    procedeNulidadAbsolutaEsquemaArt342 (some .incumpleOriginalidadArt326) true true = (true, true) ∧
    procedeNulidadAbsolutaEsquemaArt342 none false false = (false, false) ∧
    licenciaObligatoriaEsquemaProcedeArt344 true true = true ∧
    licenciaObligatoriaEsquemaProcedeArt344 true false = false := by
  decide

example :
    -- Arts. 345–377 fronteras 10 años, 6 meses antes/después
    esDisenoIndustrialDefinidoArt345 true false = true ∧
    esDisenoIndustrialDefinidoArt345 true true = false ∧
    disenoIndustrialEsNuevoArt346 false false = true ∧
    disenoIndustrialEsNuevoArt346 false true = false ∧
    disenoIndustrialEsRegistrableArt347 none false = true ∧
    disenoIndustrialEsRegistrableArt347 (some .formaNecesariaMontajeNoModular) true = true ∧
    disenoIndustrialEsRegistrableArt347 (some .formaNecesariaMontajeNoModular) false = false ∧
    derechoRegistroDisenoCorrespondeArt348 true true = true ∧
    derechoRegistroDisenoCorrespondeArt348 true false = false ∧
    disenoIndustrialVigenteArt352 ⟨9⟩ = true ∧
    disenoIndustrialVigenteArt352 ⟨10⟩ = true ∧
    disenoIndustrialVigenteArt352 ⟨11⟩ = false ∧
    titularDisenoPuedeImpedirArt353 false true true = true ∧
    titularDisenoPuedeImpedirArt353 true true true = false ∧
    alcanceDisenoCubreCaracteristicaArt354 false true true = true ∧
    alcanceDisenoCubreCaracteristicaArt354 false true false = false ∧
    agotamientoDisenoAplicaArt355 true = true ∧
    agotamientoDisenoAplicaArt355 false = false ∧
    procedeNulidadAbsolutaDisenoArt356 (some .materiaExcluidaProteccion) true = true ∧
    procedeNulidadAbsolutaDisenoArt356 none true = false ∧
    signoAptoParaMarcaArt359 .palabrasOCombinacion true true true true true true true = true ∧
    signoAptoParaMarcaArt359 .palabrasOCombinacion true true true false true true true = false ∧
    marcaSuperaProhibicionAbsolutaArt360 (some .careceDistintividad) true false = true ∧
    marcaSuperaProhibicionAbsolutaArt360 (some .careceDistintividad) false false = false ∧
    marcaSuperaProhibicionRelativaArt361 (some .pueblosComunidadesIndigenasAfroLocalesSinConsentimiento) true = true ∧
    marcaSuperaProhibicionRelativaArt361 (some .pueblosComunidadesIndigenasAfroLocalesSinConsentimiento) false = false ∧
    usoMarcaConformeRegistroArt364 true false = true ∧
    usoMarcaConformeRegistroArt364 true true = false ∧
    renovacionMarcaEnPlazoArt366 true ⟨5⟩ = true ∧
    renovacionMarcaEnPlazoArt366 true ⟨6⟩ = true ∧
    renovacionMarcaEnPlazoArt366 true ⟨7⟩ = false ∧
    renovacionMarcaEnPlazoArt366 false ⟨5⟩ = true ∧
    renovacionMarcaEnPlazoArt366 false ⟨6⟩ = true ∧
    renovacionMarcaEnPlazoArt366 false ⟨7⟩ = false ∧
    titularMarcaPuedeImpedirArt367 .usoComercialRiesgoConfusionOAsociacion false true false = true ∧
    titularMarcaPuedeImpedirArt367 .usoComercialRiesgoConfusionOAsociacion true true false = false ∧
    constituyeUsoComercioMarcaArt368 false false true = true ∧
    constituyeUsoComercioMarcaArt368 false false false = false ∧
    agotamientoMarcaAplicaArt371 true = true ∧
    agotamientoMarcaAplicaArt371 false = false ∧
    comercializacionMarcaExtranjeraPermitidaArt372 false false false = true ∧
    comercializacionMarcaExtranjeraPermitidaArt372 false true false = false ∧
    comercializacionMarcaGeograficaLicitaArt373 true true = true ∧
    comercializacionMarcaGeograficaLicitaArt373 true false = false ∧
    transferenciaMarcaEficazArt374 true true false = true ∧
    transferenciaMarcaEficazArt374 true true true = false ∧
    licenciaMarcaEficazArt375 true = true ∧
    licenciaMarcaEficazArt375 false = false ∧
    contratoYSublicenciaMarcaValidaArt376 true true true = true ∧
    contratoYSublicenciaMarcaValidaArt376 true true false = false ∧
    notificacionMarcaValidaArt377 false true = true ∧
    notificacionMarcaValidaArt377 false false = false := by
  decide

example :
    -- Arts. 378–409 fronteras 3 años, 3 meses, 60 días, 5 años, 2+2 meses, 2 personas
    procedeCancelacionPorFaltaUsoArt378 ⟨2⟩ ⟨3⟩ false = false ∧
    procedeCancelacionPorFaltaUsoArt378 ⟨3⟩ ⟨2⟩ false = false ∧
    procedeCancelacionPorFaltaUsoArt378 ⟨3⟩ ⟨3⟩ false = true ∧
    procedeCancelacionPorFaltaUsoArt378 ⟨4⟩ ⟨4⟩ false = true ∧
    faltaUsoJustificadaArt379 false false true = true ∧
    faltaUsoJustificadaArt379 false false false = false ∧
    marcaSeEncuentraEnUsoArt380 false true false = true ∧
    marcaSeEncuentraEnUsoArt380 false false false = false ∧
    usoConVariacionNoDistintivaProtegidoArt381 true false = true ∧
    usoConVariacionNoDistintivaProtegidoArt381 true true = false ∧
    titularAcreditaUsoMarcaArt382 true = true ∧
    titularAcreditaUsoMarcaArt382 false = false ∧
    reduccionParcialMarcaProcedeArt383 true = true ∧
    reduccionParcialMarcaProcedeArt383 false = false ∧
    derechoPreferenteCancelacionVigenteArt384 true true ⟨2⟩ = true ∧
    derechoPreferenteCancelacionVigenteArt384 true true ⟨3⟩ = true ∧
    derechoPreferenteCancelacionVigenteArt384 true true ⟨4⟩ = false ∧
    procedeCancelacionPorGenerificacionArt385 true true true true = true ∧
    procedeCancelacionPorGenerificacionArt385 true true true false = false ∧
    contestacionCancelacionEnPlazoArt386 ⟨59⟩ = true ∧
    contestacionCancelacionEnPlazoArt386 ⟨60⟩ = true ∧
    contestacionCancelacionEnPlazoArt386 ⟨61⟩ = false ∧
    renunciaMarcaAdmisibleYEficazArt387 true true true = true ∧
    renunciaMarcaAdmisibleYEficazArt387 true false true = false ∧
    procedeNulidadAbsolutaMarcaArt388 (some .datosODocumentosFalsosEsenciales) true = true ∧
    procedeNulidadAbsolutaMarcaArt388 none true = false ∧
    nulidadRelativaMarcaProcedeArt389 (some .registroDeMalaFe) ⟨4⟩ = true ∧
    nulidadRelativaMarcaProcedeArt389 (some .registroDeMalaFe) ⟨5⟩ = true ∧
    nulidadRelativaMarcaProcedeArt389 (some .registroDeMalaFe) ⟨6⟩ = false ∧
    causalNulidadSubsisteAlResolverArt390 true = true ∧
    causalNulidadSubsisteAlResolverArt390 false = false ∧
    nulidadParcialMarcaAplicaArt391 true = true ∧
    nulidadParcialMarcaAplicaArt391 false = false ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨1⟩ false = true ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨2⟩ false = true ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨3⟩ false = false ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨3⟩ true = true ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨4⟩ true = true ∧
    pruebasNulidadMarcaEnPlazoArt392 ⟨5⟩ true = false := by
  decide

example :
    -- Arts. 394–409 fronteras 2 personas
    marcaCaducadaPorFaltaRenovacionArt394 false = true ∧
    marcaCaducadaPorFaltaRenovacionArt394 true = false ∧
    lemaComercialRegistrableArt396 false = true ∧
    lemaComercialRegistrableArt396 true = false ∧
    solicitudLemaEspecificaMarcaArt397 true = true ∧
    solicitudLemaEspecificaMarcaArt397 false = false ∧
    disposicionConjuntaLemaValidaArt398 true = true ∧
    disposicionConjuntaLemaValidaArt398 false = false ∧
    lemaComercialVigenteArt399 true = true ∧
    lemaComercialVigenteArt399 false = false ∧
    usoLemaAcreditadoArt400 true true = true ∧
    usoLemaAcreditadoArt400 true false = false ∧
    esMarcaColectivaValidaArt401 1 true = false ∧
    esMarcaColectivaValidaArt401 2 true = true ∧
    esMarcaColectivaValidaArt401 3 true = true ∧
    legitimadoMarcaColectivaArt402 true true = true ∧
    legitimadoMarcaColectivaArt402 true false = false ∧
    usoYLicenciaMarcaColectivaValidaArt404 true false true = true ∧
    usoYLicenciaMarcaColectivaValidaArt404 true true true = false ∧
    esMarcaCertificacionValidaArt406 true = true ∧
    esMarcaCertificacionValidaArt406 false = false ∧
    titularAptoMarcaCertificacionArt407 true = true ∧
    titularAptoMarcaCertificacionArt407 false = false ∧
    reglasUsoMarcaCertificacionValidasArt408 true true true = true ∧
    reglasUsoMarcaCertificacionValidasArt408 true false true = false ∧
    usoAutorizadoMarcaCertificacionValidoArt409 true false = true ∧
    usoAutorizadoMarcaCertificacionValidoArt409 true true = false := by
  decide

example :
    -- Arts. 412–454 fronteras 10 años nombre comercial, 1995-01-01, 10 años DO, 1994-04-15 y 10 años
    declaratoriaMarcaPaisValidaArt412 true true true = true ∧
    declaratoriaMarcaPaisValidaArt412 true true false = false ∧
    gestionMarcaPaisAutorizadaArt413 true true = true ∧
    gestionMarcaPaisAutorizadaArt413 true false = false ∧
    usoMarcaPaisAutorizadoArt414 true true = true ∧
    usoMarcaPaisAutorizadoArt414 true false = false ∧
    esNombreComercialAptoArt415 true = true ∧
    esNombreComercialAptoArt415 false = false ∧
    renunciaNombreComercialEfectivaArt417 true = true ∧
    renunciaNombreComercialEfectivaArt417 false = false ∧
    nombreComercialProtegibleArt418 none = true ∧
    nombreComercialProtegibleArt418 (some .identicoOSemejanteASignoTercero) = false ∧
    nombreComercialVigenteORenovableArt420 ⟨9⟩ true true = true ∧
    nombreComercialVigenteORenovableArt420 ⟨10⟩ true true = true ∧
    nombreComercialVigenteORenovableArt420 ⟨11⟩ true true = false ∧
    titularNombreComercialPuedeImpedirArt421 false true true = true ∧
    titularNombreComercialPuedeImpedirArt421 false true false = false ∧
    transferenciaNombreComercialValidaArt422 true = true ∧
    transferenciaNombreComercialValidaArt422 false = false ∧
    esRotuloOEnsenaAptoArt424 true = true ∧
    esRotuloOEnsenaAptoArt424 false = false ∧
    esAparienciaDistintivaAptaArt426 true = true ∧
    esAparienciaDistintivaAptaArt426 false = false ∧
    aparienciaDistintivaProtegibleArt427 false true = true ∧
    aparienciaDistintivaProtegibleArt427 false false = false ∧
    denominacionOrigenDefinidaYHomominiaArt428 true true true = true ∧
    denominacionOrigenDefinidaYHomominiaArt428 true true false = false ∧
    denominacionOrigenDeclarableArt429 none ⟨1995, 1, 1⟩ ⟨1994, 12, 31⟩ = false ∧
    denominacionOrigenDeclarableArt429 none ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ = false ∧
    denominacionOrigenDeclarableArt429 none ⟨1995, 1, 1⟩ ⟨1995, 1, 2⟩ = true ∧
    doProtegidaPorDeclaracionArt430 true = true ∧
    doProtegidaPorDeclaracionArt430 false = false ∧
    legitimadoSolicitarDeclaracionDOArt431 false false true = true ∧
    legitimadoSolicitarDeclaracionDOArt431 false false false = false ∧
    declaracionDOVigenteArt433 true = true ∧
    declaracionDOVigenteArt433 false = false ∧
    modificacionDOProcedenteArt434 true = true ∧
    modificacionDOProcedenteArt434 false = false ∧
    habilitadoAutorizacionUsoDOArt435 true true = true ∧
    habilitadoAutorizacionUsoDOArt435 true false = false ∧
    autorizacionUsoDOVigenteArt437 ⟨9⟩ = true ∧
    autorizacionUsoDOVigenteArt437 ⟨10⟩ = true ∧
    autorizacionUsoDOVigenteArt437 ⟨11⟩ = false := by
  decide

example :
    -- Arts. 438–454 fronteras 1994-04-15 y 10 años
    procedeCancelacionUsoDOArt438 true = true ∧
    procedeCancelacionUsoDOArt438 false = false ∧
    procedeNulidadUsoDOArt439 true = true ∧
    procedeNulidadUsoDOArt439 false = false ∧
    usoExclusivoYEtiquetaDOValidoArt440 true true true = true ∧
    usoExclusivoYEtiquetaDOValidoArt440 true false true = false ∧
    oficinaReguladoraDOAutorizableArt441 true true = true ∧
    oficinaReguladoraDOAutorizableArt441 true false = false ∧
    usoDOAjenoProhibidoArt442 false true = true ∧
    usoDOAjenoProhibidoArt442 true true = false ∧
    usoDOVinoEspirituosaLicitoArt443 true = true ∧
    usoDOVinoEspirituosaLicitoArt443 false = false ∧
    excepcionUsoPrevioVinoAplicaArt444 ⟨1994, 4, 14⟩ ⟨9⟩ false = false ∧
    excepcionUsoPrevioVinoAplicaArt444 ⟨1994, 4, 14⟩ ⟨10⟩ false = true ∧
    excepcionUsoPrevioVinoAplicaArt444 ⟨1994, 4, 14⟩ ⟨11⟩ false = true ∧
    excepcionUsoPrevioVinoAplicaArt444 ⟨1994, 4, 15⟩ ⟨10⟩ true = false ∧
    doExtranjeraReconocibleArt445 true true true = true ∧
    doExtranjeraReconocibleArt445 true true false = false ∧
    doPuedeConsiderarseGenericaArt446 true = false ∧
    doPuedeConsiderarseGenericaArt446 false = true ∧
    usoMencionETGValidoArt447 true true = true ∧
    usoMencionETGValidoArt447 true false = false ∧
    etgCumpleDiferenciacionNoGeograficaArt448 true false = true ∧
    etgCumpleDiferenciacionNoGeograficaArt448 true true = false ∧
    etgDeclarableArt449 true false = true ∧
    etgDeclarableArt449 true true = false ∧
    agrupacionLegitimadaETGArt450 true true = true ∧
    agrupacionLegitimadaETGArt450 true false = false ∧
    productoConformePliegoETGArt451 true = true ∧
    productoConformePliegoETGArt451 false = false ∧
    pliegoCondicionesETGValidoArt452
      [ .nombreEspecificoTradicionalNoEnganoso
      , .descripcionCaracteristicasFisicoQuimicasOrganolepticas
      , .descripcionMetodoComposicionElaboracion
      , .naturalezaYCaracteristicasMateriaPrima
      , .metodoElaboracionProducto
      , .elementosClaveCaracteristicasEspecificas
      , .elementosClaveCaracterTradicional
      , .requisitosMinimosYControlRegulacion ] false = true ∧
    pliegoCondicionesETGValidoArt452 [.nombreEspecificoTradicionalNoEnganoso] false = false ∧
    reclamoAlertaETGProcedenteArt454 true true = true ∧
    reclamoAlertaETGProcedenteArt454 true false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque04
