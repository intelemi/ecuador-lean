import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque21

Formalización granular de las 110 unidades del Bloque21 del **Código Civil** (`codigo-civil`, Arts. 2206–2315):
- Título XXXII, Parágrafo 3o.: Del cuasicontrato de comunidad (Arts. 2206–2213)
- Título XXXIII: De los delitos y cuasidelitos (Arts. 2214–2237; Art. 2219 marcado `.no_operativa` por estado inconstitucional en el corpus; Art. 2232 `.estandar_abierto`)
- Título XXXIV: De la fianza (Arts. 2238–2285)
- Título XXXV: Del contrato de prenda (Arts. 2286–2308)
- Título XXXVI: De la hipoteca, parte inicial (Arts. 2309–2315)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque21

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque21"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2206", "art-2207", "art-2208", "art-2209", "art-2210", "art-2211", "art-2212", "art-2213"
  , "art-2214", "art-2215", "art-2216", "art-2217", "art-2218", "art-2219", "art-2220", "art-2221"
  , "art-2222", "art-2223", "art-2224", "art-2225", "art-2226", "art-2227", "art-2228", "art-2229"
  , "art-2230", "art-2231", "art-2232", "art-2233", "art-2234", "art-2235", "art-2236", "art-2237"
  , "art-2238", "art-2239", "art-2240", "art-2241", "art-2242", "art-2243", "art-2244", "art-2245"
  , "art-2246", "art-2247", "art-2248", "art-2249", "art-2250", "art-2251", "art-2252", "art-2253"
  , "art-2254", "art-2255", "art-2256", "art-2257", "art-2258", "art-2259", "art-2260", "art-2261"
  , "art-2262", "art-2263", "art-2264", "art-2265", "art-2266", "art-2267", "art-2268", "art-2269"
  , "art-2270", "art-2271", "art-2272", "art-2273", "art-2274", "art-2275", "art-2276", "art-2277"
  , "art-2278", "art-2279", "art-2280", "art-2281", "art-2282", "art-2283", "art-2284", "art-2285"
  , "art-2286", "art-2287", "art-2288", "art-2289", "art-2290", "art-2291", "art-2292", "art-2293"
  , "art-2294", "art-2295", "art-2296", "art-2297", "art-2298", "art-2299", "art-2300", "art-2301"
  , "art-2302", "art-2303", "art-2304", "art-2305", "art-2306", "art-2307", "art-2308", "art-2309"
  , "art-2310", "art-2311", "art-2312", "art-2313", "art-2314", "art-2315"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoDeudaComunidadArt2207 where
  | contraidaPorUnComunero
  | colectivaSinCuotasSinSolidaridad
  | colectivaConSolidaridad
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionComunidadArt2212 where
  | reunionCuotasEnUnaPersona
  | destruccionCosaComun
  | divisionHaberComun
  deriving DecidableEq, Repr, BEq

inductive TitularAccionDanoArt2215 where
  | duenoPoseedorOHeredero
  | usufructuarioHabitadorUsuario
  | meroTenedorConObligacionResponder
  | terceroSinTitulo
  deriving DecidableEq, Repr, BEq

inductive RelacionCuidadoArt2220 where
  | padresSobreHijosMenoresMismaCasa
  | tutorOCuradorSobrePupilo
  | jefeColegioOEcuelaSobreDiscipulo
  | artesanoOEmpresarioSobreAprendizODependiente
  deriving DecidableEq, Repr, BEq

inductive SupuestoEspecialDanoArt2229 where
  | explosionesOCombustionImprudente
  | disparoImprudenteArmaFuego
  | losasRemovidasEnCalleSinPrecaucion
  | acueductoOPuenteEnEstadoDanino
  | productoDefectuosoEnCirculacion
  deriving DecidableEq, Repr, BEq

inductive BeneficiarioFianzaArt2238 where
  | deudorPrincipal
  | otroFiador
  deriving DecidableEq, Repr, BEq

inductive ModalidadFianzaArt2239 where
  | convencional
  | legal
  | judicial
  deriving DecidableEq, Repr, BEq

inductive NaturalezaObligacionPrincipalArt2241 where
  | civil
  | natural
  deriving DecidableEq, Repr, BEq

inductive CausalExigibilidadFianzaArt2250 where
  | estipuladaPorDeudor
  | disminucionFacultadesPeligroManifiesto
  | temorAusenciaDefinitivaSinBienesSuficientes
  | constitucionPatrimonioFamiliarDesprotegeDeuda
  deriving DecidableEq, Repr, BEq

inductive TipoExcepcionFianzaArt2256 where
  | realInherenteObligacion
  | personalDelDeudor
  deriving DecidableEq, Repr, BEq

structure RequisitosExcursionArt2260 where
  noRenunciadaExpresamente : Bool
  noObligadoComoCodeudorSolidario : Bool
  obligacionProduceAccion : Bool
  fianzaNoOrdenadaPorJuez : Bool
  opuestaAlRequerimientoOSobrevenidos : Bool
  bienesDeudorSenalados : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionFianzaArt2283 where
  | medioGeneralExtincion
  | relevoPorAcreedor
  | perdidaCulpableSubrogacionAcreedor
  | extincionObligacionPrincipal
  deriving DecidableEq, Repr, BEq

structure ContratoPrendaArt2286 where
  esCosaMueble : Bool
  entregadaAlAcreedor : Bool
  seguridadDeCredito : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionPrendaArt2308 where
  | destruccionCompletaCosa
  | propiedadPasaAlAcreedor
  | perdidaDominioPorCondicionResolutoria
  deriving DecidableEq, Repr, BEq

structure ConceptoHipotecaArt2309 where
  sobreInmueble : Bool
  permaneceEnPoderDeudor : Bool
  garantizaObligacion : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2206 CC: si la cosa es universal, cada comunero responde por las deudas como heredero. -/
def obligadoDeudasComunidadUniversalArt2206 (cosaEsUniversal esComunero : Bool) : Bool :=
  cosaEsUniversal && esComunero

/-- Art. 2207 CC: deudas en pro de la comunidad según quien las contrajo y estipulación de solidaridad. -/
def responsabilidadDeudaComunidadArt2207
    (tipo : TipoDeudaComunidadArt2207) (esContratante esComunero : Bool) : Bool :=
  match tipo with
  | .contraidaPorUnComunero => esContratante
  | .colectivaSinCuotasSinSolidaridad => esComunero
  | .colectivaConSolidaridad => esComunero

/-- Art. 2208 CC: el comunero debe lo extraído de la comunidad, intereses corrientes y culpa leve. -/
def responsabilidadComuneroPorExtraccionArt2208
    (montoExtraido interesesCorrientes danosCulpaLeve : CentavosUSD) : CentavosUSD :=
  ⟨montoExtraido.valor + interesesCorrientes.valor + danosCulpaLeve.valor⟩

/-- Art. 2209 CC: contribución proporcional a obras y reparaciones de la comunidad según cuota. -/
def contribucionObrasComunidadArt2209 (costoTotal : CentavosUSD) (cuota : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase costoTotal.valor cuota⟩

/-- Art. 2210 CC: frutos de la cosa común divididos a prorrata de cuotas. -/
def frutosComuneroArt2210 (frutosTotales : CentavosUSD) (cuota : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase frutosTotales.valor cuota⟩

/-- Art. 2211 CC: la cuota del comunero insolvente grava a los otros comuneros solventes. -/
def cuotaInsolventeGravaComunerosArt2211 (existeInsolvenciaComunero esOtroComuneroSolvente : Bool) : Bool :=
  existeInsolvenciaComunero && esOtroComuneroSolvente

/-- Art. 2212 CC: terminación de la comunidad por reunión de cuotas, destrucción o división. -/
def comunidadTerminadaArt2212 (causal : CausalTerminacionComunidadArt2212) (acontecida : Bool) : Bool :=
  match causal with
  | .reunionCuotasEnUnaPersona => acontecida
  | .destruccionCosaComun => acontecida
  | .divisionHaberComun => acontecida

/-- Art. 2214 CC: obligación de indemnizar por delito o cuasidelito que infiere daño. -/
def obligadoIndemnizarDelitoCuasidelitoArt2214 (cometioIlicito infirioDano : Bool) : Bool :=
  cometioIlicito && infirioDano

/-- Art. 2215 CC: legitimación activa para pedir indemnización por daño en la cosa. -/
def legitimadoIndemnizacionDanoArt2215
    (titular : TitularAccionDanoArt2215) (perjuicioADerechoReal duenoAusente : Bool) : Bool :=
  match titular with
  | .duenoPoseedorOHeredero => true
  | .usufructuarioHabitadorUsuario => perjuicioADerechoReal
  | .meroTenedorConObligacionResponder => duenoAusente
  | .terceroSinTitulo => false

/-- Art. 2216 CC: obligación del autor y herederos; receptor de provecho sin complicidad limitado al provecho. -/
def topeProvechoDoloAjenoArt2216 (danoTotal valorProvecho : CentavosUSD) (esComplice : Bool) : CentavosUSD :=
  if esComplice then danoTotal else ⟨Nat.min danoTotal.valor valorProvecho.valor⟩

def obligacionIndemnizarAutorYProvechoArt2216
    (esAutorOHeredero recibioProvechoSinComplicidad : Bool) : Bool :=
  esAutorOHeredero || recibioProvechoSinComplicidad

/-- Art. 2217 CC: solidaridad por delito, cuasidelito, fraude o dolo cometido por `≥ 2` personas,
    salvo excepciones de los Arts. 2223 y 2228. -/
def minPersonasSolidaridadIlicitaArt2217 : Nat := 2

def responsabilidadSolidariaIlicitoPluralArt2217
    (numAutores : Nat) (aplicaExcepcion2223O2228 : Bool) : Bool :=
  decide (numAutores ≥ minPersonasSolidaridadIlicitaArt2217) && !aplicaExcepcion2223O2228

/-- Art. 2218 CC: el ebrio es responsable del daño causado por su delito o cuasidelito. -/
def ebrioResponsableDanoArt2218 (estabaEbrio causoDanoIlicito : Bool) : Bool :=
  estabaEbrio && causoDanoIlicito

/-- Art. 2220 CC: responsabilidad por hecho ajeno bajo cuidado, salvo imposibilidad de impedirlo
    con autoridad y cuidado debido. -/
def responsablePorHechoAjenoArt2220
    (rel : RelacionCuidadoArt2220) (bajoCuidado pudoImpedirConAutoridadYCuidado : Bool) : Bool :=
  match rel with
  | .padresSobreHijosMenoresMismaCasa => bajoCuidado && pudoImpedirConAutoridadYCuidado
  | .tutorOCuradorSobrePupilo => bajoCuidado && pudoImpedirConAutoridadYCuidado
  | .jefeColegioOEcuelaSobreDiscipulo => bajoCuidado && pudoImpedirConAutoridadYCuidado
  | .artesanoOEmpresarioSobreAprendizODependiente => bajoCuidado && pudoImpedirConAutoridadYCuidado

/-- Art. 2221 CC: responsabilidad ineludible de padres por hechos provenientes de mala educación
    o hábitos viciosos dejados adquirir. -/
def responsabilidadPadresMalaEducacionArt2221 (esHijoMenor provieneMalaEducacionOHabitos : Bool) : Bool :=
  esHijoMenor && provieneMalaEducacionOHabitos

/-- Art. 2222 CC: responsabilidad de empleadores por empleados domésticos en sus funciones,
    salvo ejercicio impropio imprevisible e inimpedible con cuidado ordinario. -/
def responsabilidadEmpleadorDomesticoArt2222
    (enEjercicioFunciones ejercicioImpropioInimpedible : Bool) : Bool :=
  enEjercicioFunciones && !ejercicioImpropioInimpedible

/-- Art. 2223 CC: daño por ruina de edificio fuera del Art. 978; si hay `≥ 2` copropietarios
    proindiviso, la indemnización se divide a prorrata de la cuota. -/
def minCondominosProrrataEdificioArt2223 : Nat := 2

def responsabilidadRuinaEdificioArt2223
    (casoArt978 omitioReparacionesOCuidado : Bool) (numPropietarios : Nat)
    (indemnizacionTotal : CentavosUSD) (cuota : PuntosBase) : CentavosUSD :=
  if casoArt978 || !omitioReparacionesOCuidado then ⟨0⟩
  else if numPropietarios ≥ minCondominosProrrataEdificioArt2223 then
    ⟨aplicarPuntosBase indemnizacionTotal.valor cuota⟩
  else indemnizacionTotal

/-- Art. 2225 CC: repetición del responsable contra bienes del dependiente capaz si obró sin orden. -/
def derechoRepeticionContraDependienteArt2225
    (tieneBienesPropios obroSinOrden eraCapazIlicito : Bool) : Bool :=
  tieneBienesPropios && obroSinOrden && eraCapazIlicito

/-- Art. 2226 CC: responsabilidad por daño de animal salvo ausencia de culpa del dueño/dependiente;
    si sirve a usuario, conserva acción contra dueño por vicio oculto conocido/previsible no informado. -/
def responsabilidadDanoAnimalArt2226
    (culpaDuenoODependiente animalSirveAUsuario : Bool) : Bool :=
  culpaDuenoODependiente || animalSirveAUsuario

/-- Art. 2227 CC: daño por animal fiero sin utilidad para guarda o servicio del predio es siempre
    imputable al tenedor sin admitir excusa. -/
def responsabilidadAnimalFieroArt2227 (esAnimalFiero utilidadGuardaOPredio : Bool) : Bool :=
  esAnimalFiero && !utilidadGuardaOPredio

/-- Art. 2228 CC: daño por cosa que cae o se arroja de parte superior de edificio; si no hay culpa
    exclusiva probada responde todo habitante de esa parte; además existe acción popular de remoción. -/
def responsabilidadCosaCaeEdificioArt2228
    (habitaParteSuperior culpableExclusivoProbado esElCulpableExclusivo : Bool) : Bool :=
  if culpableExclusivoProbado then esElCulpableExclusivo
  else habitaParteSuperior

/-- Art. 2229 CC: deber de reparar todo daño imputable a malicia o negligencia, incluidos 5 casos especiales. -/
def obligadoRepararDanoNegligenciaArt2229
    (supuesto : SupuestoEspecialDanoArt2229) (maliciaONegligencia : Bool) : Bool :=
  match supuesto with
  | .explosionesOCombustionImprudente => maliciaONegligencia
  | .disparoImprudenteArmaFuego => maliciaONegligencia
  | .losasRemovidasEnCalleSinPrecaucion => maliciaONegligencia
  | .acueductoOPuenteEnEstadoDanino => maliciaONegligencia
  | .productoDefectuosoEnCirculacion => true

/-- Art. 2230 CC: reducción de la apreciación del daño por exposición imprudente de la víctima. -/
def procedeReduccionPorExposicionImprudenteArt2230 (victimaSeExpusoImprudentemente : Bool) : Bool :=
  victimaSeExpusoImprudentemente

/-- Art. 2231 CC: indemnización pecuniaria (emergente, cesante y moral) por imputaciones injuriosas. -/
def procedeIndemnizacionInjuriasArt2231 (imputacionInjuriosaContraHonraOCredito : Bool) : Bool :=
  imputacionInjuriosaContraHonraOCredito

/-- Art. 2233 CC: legitimación en daño moral: víctima/representante; por imposibilidad física,
    cónyuge o parientes hasta `2`do grado de consanguinidad; si muerte, derechohabientes; en PJ, representantes. -/
def maxGradoConsanguinidadDanoMoralArt2233 : Nat := 2

def legitimadoDanoMoralArt2233
    (esVictimaORepresentante imposibilidadFisicaVictima esConyuge
     fallecioVictima esDerechohabiente esPersonaJuridica esRepresentantePJ : Bool)
    (gradoConsanguinidad : Nat) : Bool :=
  if esPersonaJuridica then esRepresentantePJ
  else if fallecioVictima then esDerechohabiente
  else if esVictimaORepresentante then true
  else imposibilidadFisicaVictima &&
    (esConyuge || (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadDanoMoralArt2233))

/-- Art. 2234 CC: las indemnizaciones por daño moral son independientes de las de muerte o incapacidad laboral. -/
def indemnizacionDanoMoralIndependienteArt2234 (_existeIndemnizacionOtrasLeyes : Bool) : Bool :=
  true

/-- Art. 2235 CC: prescripción en `4` años desde la perpetración del acto por daño o dolo. -/
def aniosPrescripcionAccionDanoArt2235 : Anios := ⟨4⟩

def accionDanoDoloPrescritaArt2235 (aniosDesdePerpetracion : Anios) : Bool :=
  decide (aniosDesdePerpetracion.valor ≥ aniosPrescripcionAccionDanoArt2235.valor)

/-- Art. 2236 CC: acción popular por daño contingente contra personas indeterminadas; restringida si
    solo amenaza a personas determinadas. -/
def legitimadoAccionDanoContingenteArt2236
    (amenazaIndeterminadas esPersonaAmenazada : Bool) : Bool :=
  if amenazaIndeterminadas then true else esPersonaAmenazada

/-- Art. 2237 CC: indemnización de costas, tiempo y diligencia cuando la acción popular resulta fundada. -/
def procedeIndemnizacionAccionPopularArt2237 (accionPopularFundada : Bool) : Bool :=
  accionPopularFundada

/-- Art. 2238 CC: carácter accesorio de la fianza respecto del deudor principal o de otro fiador. -/
def esFianzaAccesoriaArt2238 (b : BeneficiarioFianzaArt2238) (existeObligacionPrincipal : Bool) : Bool :=
  match b with
  | .deudorPrincipal => existeObligacionPrincipal
  | .otroFiador => existeObligacionPrincipal

/-- Art. 2239 CC: sujeción de la fianza convencional, legal o judicial a las reglas convencionales
    salvo disposición especial en ley o COGEP. -/
def sujetaReglasConvencionalesArt2239 (m : ModalidadFianzaArt2239) (hayReglaEspecial : Bool) : Bool :=
  match m with
  | .convencional => true
  | .legal => !hayReglaEspecial
  | .judicial => !hayReglaEspecial

/-- Art. 2240 CC: sustitución de fianza por prenda o hipoteca suficiente permitida solo si es legal o judicial
    o media voluntad del acreedor. -/
def sustitucionFianzaPorGarantiaRealArt2240
    (m : ModalidadFianzaArt2239) (voluntadAcreedor garantiaSuficiente : Bool) : Bool :=
  match m with
  | .convencional => voluntadAcreedor && garantiaSuficiente
  | .legal => garantiaSuficiente
  | .judicial => garantiaSuficiente

/-- Art. 2241 CC: la obligación principal afianzable puede ser civil o natural. -/
def obligacionAfianzableValidaArt2241 (n : NaturalezaObligacionPrincipalArt2241) : Bool :=
  match n with
  | .civil => true
  | .natural => true

/-- Art. 2242 CC: retracto en fianza de obligación futura permitido mientras no exista la obligación principal. -/
def retractoFianzaFuturaValidoArt2242 (esObligacionFutura obligacionPrincipalYaExiste : Bool) : Bool :=
  esObligacionFutura && !obligacionPrincipalYaExiste

/-- Art. 2243 CC: fianza otorgable desde/hasta día cierto o bajo condición suspensiva o resolutoria. -/
def modalidadTemporalCondicionalFianzaArt2243 (_tienePlazoOCondicion : Bool) : Bool :=
  true

/-- Art. 2244 CC: licitud de estipular remuneración pecuniaria entre fiador y deudor. -/
def estipulacionRemuneracionFiadorValidaArt2244 (esRemuneracionPecuniaria : Bool) : Bool :=
  esRemuneracionPecuniaria

/-- Art. 2245 CC: el fiador no puede obligarse a más que el deudor principal; obligarse a cosa distinta no dinero no es fianza. -/
def constituyeFianzaValidaArt2245
    (prestacionFiador valorPrincipal : CentavosUSD) (esDineroOIgualValor : Bool) : Bool :=
  esDineroOIgualValor && decide (prestacionFiador.valor ≤ valorPrincipal.valor)

/-- Art. 2246 CC: prohibición de términos más gravosos que el deudor principal y reducción de exceso;
    se admite modo más eficaz (como hipoteca). -/
def cuantiaFianzaReducidaArt2246 (cuantiaFiador cuantiaPrincipal : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min cuantiaFiador.valor cuantiaPrincipal.valor⟩

def terminosFianzaValidosArt2246
    (cuantiaFiador cuantiaPrincipal : CentavosUSD) (masGravosaTiempoLugarModoPena modoMasEficaz : Bool) : Bool :=
  decide (cuantiaFiador.valor ≤ cuantiaPrincipal.valor) &&
  (!masGravosaTiempoLugarModoPena || modoMasEficaz)

/-- Art. 2247 CC: validez de afianzar sin orden, sin noticia y aun contra la voluntad del deudor principal. -/
def afianzamientoSinConsentimientoDeudorArt2247 (consentimientoFiadorYAcreedor : Bool) : Bool :=
  consentimientoFiadorYAcreedor

/-- Art. 2248 CC: capacidad pasiva de persona jurídica y herencia yacente para ser afianzadas. -/
def sujetoPasivoAfianzableArt2248 (esPersonaJuridica esHerenciaYacente esPersonaNatural : Bool) : Bool :=
  esPersonaJuridica || esHerenciaYacente || esPersonaNatural

/-- Art. 2249 CC: fianza expresa comprende accesorios y costas del primer requerimiento e intimación
    (excluye costas intermedias). -/
def alcanceAccesoriosFianzaArt2249
    (pactadaExpresamente esAccesorioOCostaIntimacion esCostaIntermedia : Bool) : Bool :=
  pactadaExpresamente && esAccesorioOCostaIntimacion && !esCostaIntermedia

/-- Art. 2250 CC: supuestos en que el deudor está obligado a dar fianza a petición del acreedor. -/
def obligadoDarFianzaArt2250 (causal : CausalExigibilidadFianzaArt2250) (acontecida : Bool) : Bool :=
  match causal with
  | .estipuladaPorDeudor => acontecida
  | .disminucionFacultadesPeligroManifiesto => acontecida
  | .temorAusenciaDefinitivaSinBienesSuficientes => acontecida
  | .constitucionPatrimonioFamiliarDesprotegeDeuda => acontecida

/-- Art. 2251 CC: insolvencia del fiador obliga al deudor a prestar nueva fianza. -/
def obligadoNuevaFianzaPorInsolvenciaArt2251 (fiadorCayoEnInsolvencia : Bool) : Bool :=
  fiadorCayoEnInsolvencia

/-- Art. 2252 CC: idoneidad del fiador (capacidad, domicilio jurisdiccional, bienes suficientes no excluidos). -/
def fiadorIdoneoArt2252
    (capaz domiciliadoJurisdiccion inmueblesLibresSuficientes
     esComercialOModica otrosBienesSuficientes bienesConGravamenoLitigio : Bool) : Bool :=
  capaz && domiciliadoJurisdiccion && !bienesConGravamenoLitigio &&
  (inmueblesLibresSuficientes || (esComercialOModica && otrosBienesSuficientes))

/-- Art. 2253 CC: responsabilidad del fiador hasta de la culpa leve. -/
def fiadorRespondeCulpaLeveArt2253 (incurrioCulpaLeveOGraVe : Bool) : Bool :=
  incurrioCulpaLeveOGraVe

/-- Art. 2254 CC: transmisibilidad de derechos y obligaciones de los fiadores a sus herederos. -/
def transmisibleAHerederosFianzaArt2254 (esHerederoDelFiador : Bool) : Bool :=
  esHerederoDelFiador

/-- Art. 2255 CC: facultad del fiador de pagar la deuda antes de ser reconvenido si el deudor podía pagar. -/
def fiadorPuedePagarAntesReconvencionArt2255 (deudorPrincipalPuedePagar : Bool) : Bool :=
  deudorPrincipalPuedePagar

/-- Art. 2256 CC: el fiador puede oponer excepciones reales, mas no las personales del deudor. -/
def excepcionOponiblePorFiadorArt2256 (tipo : TipoExcepcionFianzaArt2256) : Bool :=
  match tipo with
  | .realInherenteObligacion => true
  | .personalDelDeudor => false

/-- Art. 2257 CC: rebaja en la demanda del monto frustrado en subrogación por hecho del acreedor. -/
def rebajaPorImposibilidadSubrogacionArt2257
    (montoDemanda montoSubrogacionFrustrada : CentavosUSD) (imputableAcreedor : Bool) : CentavosUSD :=
  if imputableAcreedor then ⟨montoDemanda.valor - montoSubrogacionFrustrada.valor⟩
  else montoDemanda

/-- Art. 2258 CC: liberación del fiador por insolvencia del deudor sobrevenida tras requerimiento tardío del acreedor. -/
def liberadoPorRetardoAcreedorArt2258
    (deudaExigible fiadorRequirioAcreedor acreedorRetardo insolvenciaSobrevenida : Bool) : Bool :=
  deudaExigible && fiadorRequirioAcreedor && acreedorRetardo && insolvenciaSobrevenida

/-- Art. 2259 CC: procedencia general del beneficio de excusión del fiador reconvenido. -/
def tieneBeneficioExcursionArt2259 (fiadorReconvenido : Bool) : Bool :=
  fiadorReconvenido

/-- Art. 2260 CC: seis condiciones acumulativas para gozar del beneficio de excusión. -/
def cumpleRequisitosExcursionArt2260 (r : RequisitosExcursionArt2260) : Bool :=
  r.noRenunciadaExpresamente && r.noObligadoComoCodeudorSolidario && r.obligacionProduceAccion &&
  r.fianzaNoOrdenadaPorJuez && r.opuestaAlRequerimientoOSobrevenidos && r.bienesDeudorSenalados

/-- Art. 2261 CC: exclusión de bienes fuera del Estado, embargados/litigiosos/dudosos, resolutorios,
    preferentemente hipotecados o inembargables. -/
def bienAptoParaExcursionArt2261
    (enTerritorioEstado libreEmbargoYLitigio sinCondicionResolutoria
     excedeHipotecaPreferente esEmbargable : Bool) : Bool :=
  enTerritorioEstado && libreEmbargoYLitigio && sinCondicionResolutoria &&
  excedeHipotecaPreferente && esEmbargable

/-- Art. 2262 CC: la renuncia del fiador principal no implica renuncia del subfiador. -/
def subfiadorConservaExcursionArt2262 (subfiadorRenuncioExpresamente : Bool) : Bool :=
  !subfiadorRenuncioExpresamente

/-- Art. 2263 CC: anticipación de costos de excusión o realización directa por el fiador en plazo razonable. -/
def gestionCostosExcursionArt2263
    (anticipoCostosConsignado fiadorEjecutaEnPlazoRazonable : Bool) : Bool :=
  anticipoCostosConsignado || fiadorEjecutaEnPlazoRazonable

/-- Art. 2264 CC: excusión se extiende a bienes de todos los codeudores solidarios del afianzado. -/
def excursionCodeudoresSolidariosArt2264 (deudoresSolidarios afianzoAUno : Bool) : Bool :=
  deudoresSolidarios && afianzoAUno

/-- Art. 2265 CC: beneficio de excusión oponible `1` sola vez, salvo bienes posteriormente adquiridos. -/
def maxOposicionesExcursionArt2265 : Nat := 1

def puedeOponerNuevaExcursionArt2265
    (oposicionesPrevias : Nat) (bienesAdquiridosPosteriormente : Bool) : Bool :=
  decide (oposicionesPrevias < maxOposicionesExcursionArt2265) || bienesAdquiridosPosteriormente

/-- Art. 2266 CC: acreedor obligado a aceptar pago parcial de excusión y reconvenir solo por el saldo. -/
def saldoReconvenibleTrasExcursionArt2266 (deudaTotal productoExcursion : CentavosUSD) : CentavosUSD :=
  ⟨deudaTotal.valor - productoExcursion.valor⟩

/-- Art. 2267 CC: responsabilidad reducida al exceso sobre bienes señalados ante omisión/negligencia del acreedor. -/
def responsabilidadTrasNegligenciaExcursionArt2267
    (deudaTotal valorBienesSenalados : CentavosUSD)
    (acreedorNegligente fianzaLimitadaADeficit : Bool) : CentavosUSD :=
  if !acreedorNegligente then deudaTotal
  else if fianzaLimitadaADeficit then ⟨0⟩
  else ⟨deudaTotal.valor - valorBienesSenalados.valor⟩

/-- Art. 2268 CC: el subfiador goza de excusión tanto respecto del fiador como del deudor principal. -/
def subfiadorExcuteFiadorYDeudorArt2268 (esSubfiador : Bool) : Bool :=
  esSubfiador

/-- Art. 2269 CC: beneficio de división entre `≥ 2` fiadores no solidarios, salvo tope expreso y
    gravamen de insolvencia si no hay subfiador solvente. -/
def minFiadoresDivisionArt2269 : Nat := 2

def aplicaBeneficioDivisionArt2269 (numFiadores : Nat) (sonSolidarios : Bool) : Bool :=
  !sonSolidarios && decide (numFiadores ≥ minFiadoresDivisionArt2269)

def cuotaDivisionFiadoresArt2269
    (deudaTotal topeExpreso : CentavosUSD) (numFiadoresSolventes : Nat)
    (sonSolidarios tieneTopeExpreso : Bool) : CentavosUSD :=
  if sonSolidarios then deudaTotal
  else if numFiadoresSolventes < minFiadoresDivisionArt2269 then
    if tieneTopeExpreso then ⟨Nat.min deudaTotal.valor topeExpreso.valor⟩ else deudaTotal
  else
    let parte := deudaTotal.valor / numFiadoresSolventes
    if tieneTopeExpreso then ⟨Nat.min parte topeExpreso.valor⟩ else ⟨parte⟩

/-- Art. 2270 CC: división aplica incluso cuando las fianzas se otorgaron separadamente. -/
def aplicaDivisionFianzasSeparadasArt2270 (mismoDeudor mismaDeuda noSolidarios : Bool) : Bool :=
  mismoDeudor && mismaDeuda && noSolidarios

/-- Art. 2271 CC: derecho a relevo o caución (incluidos `10` años desde otorgamiento), excluido quien
    afianzó contra voluntad del deudor. -/
def aniosRelevoFianzaArt2271 : Anios := ⟨10⟩

def procedeRelevoOCaucionFiadorArt2271
    (aniosDesdeOtorgamiento : Anios) (plazoPrincipalMasLargo duracionIndeterminada
     otraCausalArt2271 afianzoContraVoluntadDeudor : Bool) : Bool :=
  if afianzoContraVoluntadDeudor then false
  else if otraCausalArt2271 then true
  else !plazoPrincipalMasLargo && !duracionIndeterminada &&
    decide (aniosDesdeOtorgamiento.valor ≥ aniosRelevoFianzaArt2271.valor)

/-- Art. 2272 CC: acción de reembolso excluyendo gastos inconsiderados y los anteriores a notificar demanda. -/
def reembolsoProcedenteFiadorArt2272
    (capitalPagado intereses gastosPosterioresANotificacion : CentavosUSD)
    (esGastoInconsiderado : Bool) : CentavosUSD :=
  let gastos := if esGastoInconsiderado then 0 else gastosPosterioresANotificacion.valor
  ⟨capitalPagado.valor + intereses.valor + gastos⟩

/-- Art. 2273 CC: acción del fiador por encargo de tercero contra el mandante y el deudor principal. -/
def accionContraMandanteYDeudorArt2273 (fianzaPorEncargoTercero fiadorPago : Bool) : Bool :=
  fianzaPorEncargoTercero && fiadorPago

/-- Art. 2274 CC: repetición contra codeudores solidarios por el todo según a quiénes afianzó. -/
def alcanceRepeticionDeudoresSolidariosArt2274
    (afianzoATodos esElDeudorAfianzado : Bool) : Bool :=
  afianzoATodos || esElDeudorAfianzado

/-- Art. 2275 CC: fiador que pagó anticipadamente solo reconviene tras expirar el plazo principal. -/
def puedeReconvenirDeudorTrasPagoAnticipadoArt2275 (plazoPrincipalExpirado : Bool) : Bool :=
  plazoPrincipalExpirado

/-- Art. 2276 CC: fiador condonado no repite por lo condonado salvo cesión expresa de la acción. -/
def repeticionPorParteCondonadaArt2276 (acreedorCedidoAccion : Bool) : Bool :=
  acreedorCedidoAccion

/-- Art. 2277 CC: exclusión de la acción de reembolso en obligación natural, contra voluntad sin extinción
    o pago inválido. -/
def excluidaAccionReembolsoArt2277
    (obligacionNaturalNoValidada contraVoluntadSinExtincion pagoInvalido : Bool) : Bool :=
  obligacionNaturalNoValidada || contraVoluntadSinExtincion || pagoInvalido

/-- Art. 2278 CC: deudor que pagó sin avisar responde al fiador por el doble pago de éste. -/
def responsableDeudorPorPagoSinAvisoArt2278 (deudorPagoSinAvisar fiadorPagoIgnorandoExtincion : Bool) : Bool :=
  deudorPagoSinAvisar && fiadorPagoIgnorandoExtincion

/-- Art. 2279 CC: efectos del pago del fiador sin aviso al deudor (sujeción a excepciones y pérdida de recurso). -/
def efectosPagoFiadorSinAvisoArt2279 (fiadorPagoSinAvisar deudorVolvioAPagar : Bool) : Bool :=
  fiadorPagoSinAvisar && deudorVolvioAPagar

/-- Art. 2280 CC: exceso pagado por cofiador subrogado contra los otros cofiadores. -/
def excesoSubrogableContraCofiadoresArt2280 (montoPagado cuotaPropia : CentavosUSD) : CentavosUSD :=
  ⟨montoPagado.valor - cuotaPropia.valor⟩

/-- Art. 2281 CC: cofiadores no oponen excepciones personales del deudor ni personales omitidas del pagador. -/
def excepcionOponibleEntreCofiadoresArt2281
    (esRealComun esPersonalDeudor esPersonalOmitidaPagador : Bool) : Bool :=
  esRealComun && !esPersonalDeudor && !esPersonalOmitidaPagador

/-- Art. 2282 CC: subfiador responde ante los otros cofiadores por insolvencia de su fiador. -/
def subfiadorRespondeAnteCofiadoresArt2282 (fiadorInsolvente esSuSubfiador : Bool) : Bool :=
  fiadorInsolvente && esSuSubfiador

/-- Art. 2283 CC: extinción de la fianza en todo o parte por causales generales y especiales. -/
def fianzaExtinguidaArt2283 (causal : CausalExtincionFianzaArt2283) (verificada : Bool) : Bool :=
  match causal with
  | .medioGeneralExtincion => verificada
  | .relevoPorAcreedor => verificada
  | .perdidaCulpableSubrogacionAcreedor => verificada
  | .extincionObligacionPrincipal => verificada

/-- Art. 2284 CC: dación en pago voluntariamente aceptada extingue irrevocablemente la fianza aun con evicción. -/
def fianzaExtinguidaPorDacionEnPagoArt2284
    (acreedorAceptoObjetoDistinto _sobrevinoEviccion : Bool) : Bool :=
  acreedorAceptoObjetoDistinto

/-- Art. 2285 CC: confusión extingue la fianza, pero subsiste el subfiador en confusión deudor-fiador. -/
def subsisteObligacionTrasConfusionFianzaArt2285
    (confusionAcreedorFiador confusionDeudorFiador tieneSubfiador : Bool) : Bool :=
  !confusionAcreedorFiador && confusionDeudorFiador && tieneSubfiador

/-- Art. 2287 CC: validez de la prenda bajo condición, plazo o para obligaciones presentes o futuras. -/
def alcanceTemporalPrendaArt2287 (tieneEntregaReal obligacionPresenteOFutura : Bool) : Bool :=
  tieneEntregaReal && obligacionPresenteOFutura

/-- Art. 2288 CC: perfeccionamiento del contrato de prenda exclusivamente por la entrega al acreedor. -/
def prendaPerfeccionadaArt2288 (p : ContratoPrendaArt2286) : Bool :=
  p.esCosaMueble && p.entregadaAlAcreedor && p.seguridadDeCredito

/-- Art. 2289 CC: facultad de enajenar requerida para empeñar una cosa. -/
def puedeEmpenarCosaArt2289 (tieneFacultadEnajenar : Bool) : Bool :=
  tieneFacultadEnajenar

/-- Art. 2290 CC: validez de la prenda constituida por tercero en servicio del deudor. -/
def prendaPorTerceroValidaArt2290 (constituyenteTieneFacultadEnajenar entregadaAlAcreedor : Bool) : Bool :=
  constituyenteTieneFacultadEnajenar && entregadaAlAcreedor

/-- Art. 2291 CC: prenda de crédito requiere entrega del título y notificación prohibitiva al deudor del crédito. -/
def prendaCreditoPerfeccionadaArt2291 (tituloEntregado deudorNotificadoProhibicionPago : Bool) : Bool :=
  tituloEntregado && deudorNotificadoProhibicionPago

/-- Art. 2292 CC: subsistencia provisional de prenda de cosa ajena mientras no la reclame el dueño y
    no haya mala fe por hurto, fuerza o pérdida. -/
def subsistePrendaCosaAjenaArt2292
    (reclamadaPorDueno acreedorSabiaHurtadaForzadaOPerdida : Bool) : Bool :=
  !reclamadaPorDueno && !acreedorSabiaHurtadaForzadaOPerdida

/-- Art. 2293 CC: remedios del acreedor tras restitución al dueño reivindicante. -/
def remedioAcreedorPorReivindicacionPrendaArt2293
    (restituidaADueno nuevaPrendaOCaucionSuficiente : Bool) : Bool :=
  restituidaADueno && !nuevaPrendaOCaucionSuficiente

/-- Art. 2294 CC: prohibición de tomar prenda sin orden judicial o retener cosa sin consentimiento salvo ley. -/
def tomaORetencionPrendaLicitaArt2294
    (consentimientoDeudor autorizacionJudicial oCasoExpresoLey : Bool) : Bool :=
  consentimientoDeudor || autorizacionJudicial || oCasoExpresoLey

/-- Art. 2295 CC: recuperación de la prenda perdida, enervable por pago total de la deuda garantizada. -/
def procedeRecuperacionPrendaArt2295 (perdioTenenciaAcreedor deudaGarantizadaPagadaTotalmente : Bool) : Bool :=
  perdioTenenciaAcreedor && !deudaGarantizadaPagadaTotalmente

/-- Art. 2296 CC: deber de conservación como buen padre de familia y responsabilidad por culpa. -/
def responsableDeterioroPrendaArt2296 (deterioroPorHechoOCulpaAcreedor : Bool) : Bool :=
  deterioroPorHechoOCulpaAcreedor

/-- Art. 2297 CC: prohibición al acreedor de servirse de la prenda sin consentimiento del deudor. -/
def usoPrendaPermitidoArt2297 (consentimientoDeudor : Bool) : Bool :=
  consentimientoDeudor

/-- Art. 2298 CC: restitución solo tras pago total (capital, intereses, gastos, perjuicios) o por abuso del acreedor. -/
def puedeReclamarRestitucionPrendaArt2298
    (pagoTotalConGastosYPerjuicios acreedorAbusaDePrenda : Bool) : Bool :=
  pagoTotalConGastosYPerjuicios || acreedorAbusaDePrenda

/-- Art. 2299 CC: realización por subasta pública o adjudicación pericial; nulidad del pacto comisorio. -/
def realizacionPrendaValidaArt2299 (deudorMoroso porSubastaOAdjudicacionPericial pactoComisorio : Bool) : Bool :=
  deudorMoroso && porSubastaOAdjudicacionPericial && !pactoComisorio

/-- Art. 2300 CC: admisión tanto del acreedor como del deudor a la licitación de la prenda. -/
def admitidoALicitacionPrendaArt2300 (esAcreedor esDeudor : Bool) : Bool :=
  esAcreedor || esDeudor

/-- Art. 2301 CC: rescate de la prenda por pago completo con gastos antes de consumarse venta o adjudicación. -/
def puedeRescatarPrendaArt2301 (ventaOAdjudicacionConsumada pagoCompletoConGastos : Bool) : Bool :=
  !ventaOAdjudicacionConsumada && pagoCompletoConGastos

/-- Art. 2302 CC: adjudicación directa por tasación sin subasta cuando el valor no excede de `80` USD. -/
def topeAdjudicacionDirectaPrendaUSDArt2302 : DolaresUSD := ⟨80⟩

def procedeAdjudicacionDirectaSinSubastaArt2302
    (valorPrendaUSD : DolaresUSD) (peticionAcreedor : Bool) : Bool :=
  peticionAcreedor && decide (valorPrendaUSD.valor ≤ topeAdjudicacionDirectaPrendaUSDArt2302.valor)

/-- Art. 2303 CC: retención tácita excepcional tras pago total por otros créditos ciertos, líquidos,
    posteriores y exigibles antes del pago. -/
def procedeRetencionTacitaPrendaArt2303
    (ciertoYLiquido contraidoDespuesPrenda exigibleAntesPago : Bool) : Bool :=
  ciertoYLiquido && contraidoDespuesPrenda && exigibleAntesPago

/-- Art. 2304 CC: imputación del precio insuficiente primero a costos e intereses y según reglas generales si
    asegura `≥ 2` obligaciones. -/
def minObligacionesImputacionPrendaArt2304 : Nat := 2

def imputacionPrecioPrendaArt2304
    (precioProducto costosEIntereses : CentavosUSD) (numObligaciones : Nat) : CentavosUSD × Bool :=
  let remanenteCapital := ⟨precioProducto.valor - costosEIntereses.valor⟩
  let aplicaReglasMultiples := decide (numObligaciones ≥ minObligacionesImputacionPrendaArt2304)
  (remanenteCapital, aplicaReglasMultiples)

/-- Art. 2305 CC: devolución de sobrante tras imputar frutos percibidos de la prenda a la deuda. -/
def saldoFrutosPrendaARestituirArt2305 (valorFrutos deudaPendiente : CentavosUSD) : CentavosUSD :=
  ⟨valorFrutos.valor - deudaPendiente.valor⟩

/-- Art. 2306 CC: adquirente o titular oneroso del goce exige entrega pagando solo la deuda garantizada. -/
def adquirenteExigeEntregaPrendaArt2306
    (tituloOnerosoCompraOGoce pagoOConsignoDeudaGarantizada : Bool) : Bool :=
  tituloOnerosoCompraOGoce && pagoOConsignoDeudaGarantizada

/-- Art. 2307 CC: indivisibilidad de la prenda pese a pago o recepción parcial de cuota hereditaria. -/
def prendaIndivisibleArt2307 (existeSaldoPendienteDeuda : Bool) : Bool :=
  existeSaldoPendienteDeuda

/-- Art. 2308 CC: extinción del derecho de prenda por destrucción, confusión o resolución de dominio. -/
def prendaExtinguidaArt2308 (causal : CausalExtincionPrendaArt2308) (verificada : Bool) : Bool :=
  match causal with
  | .destruccionCompletaCosa => verificada
  | .propiedadPasaAlAcreedor => verificada
  | .perdidaDominioPorCondicionResolutoria => verificada

/-- Art. 2310 CC: indivisibilidad de la hipoteca respecto de toda cosa y parte por toda deuda y parte. -/
def hipotecaIndivisibleArt2310 (subsisteParteDeuda : Bool) : Bool :=
  subsisteParteDeuda

/-- Art. 2311 CC: otorgamiento de hipoteca por escritura pública o mandato legal. -/
def otorgamientoHipotecaValidoArt2311 (porEscrituraPublica porMandatoLey : Bool) : Bool :=
  porEscrituraPublica || porMandatoLey

/-- Art. 2312 CC: inscripción registral constitutiva de la hipoteca. -/
def hipotecaInscritaValidaArt2312 (otorgadaLegalmente inscritaEnRegistro : Bool) : Bool :=
  otorgadaLegalmente && inscritaEnRegistro

/-- Art. 2313 CC: eficacia de hipoteca otorgada en el extranjero sobre bienes en Ecuador previa inscripción cantonal. -/
def hipotecaExtranjeraEficazArt2313 (bienesEnEcuador inscritaEnCantonBienes : Bool) : Bool :=
  bienesEnEcuador && inscritaEnCantonBienes

/-- Art. 2314 CC: fecha de la hipoteca validada tras nulidad relativa es siempre la de inscripción. -/
def fechaHipotecaValidadaArt2314 (fechaInscripcion : FechaCalendario) (validada : Bool) : Option FechaCalendario :=
  if validada then some fechaInscripcion else none

/-- Art. 2315 CC: eficacia de hipoteca condicional, a término o para obligaciones futuras desde inscripción. -/
def eficaciaHipotecaCondicionalOFuturaArt2315
    (inscrita condicionCumplidaOLlegoDia obligacionPresenteOFutura : Bool) : Bool :=
  inscrita && condicionCumplidaOLlegoDia && obligacionPresenteOFutura

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque21 (110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2206", categoria := .regla_determinista, resumen := "Responsabilidad de cada comunero por deudas de cosa universal como heredero.", funcionesAsociadas := ["obligadoDeudasComunidadUniversalArt2206"] }
  , { unidadId := "art-2207", categoria := .regla_mixta, resumen := "Régimen de deudas en pro de la comunidad: individual con reembolso o colectiva por partes iguales.", funcionesAsociadas := ["TipoDeudaComunidadArt2207", "responsabilidadDeudaComunidadArt2207"] }
  , { unidadId := "art-2208", categoria := .regla_determinista, resumen := "Restitución de extracciones del comunero con intereses corrientes y responsabilidad hasta culpa leve.", funcionesAsociadas := ["responsabilidadComuneroPorExtraccionArt2208"] }
  , { unidadId := "art-2209", categoria := .regla_determinista, resumen := "Contribución proporcional a cuotas en obras y reparaciones de la comunidad.", funcionesAsociadas := ["contribucionObrasComunidadArt2209"] }
  , { unidadId := "art-2210", categoria := .regla_determinista, resumen := "División de frutos de la cosa común a prorrata de las cuotas.", funcionesAsociadas := ["frutosComuneroArt2210"] }
  , { unidadId := "art-2211", categoria := .regla_determinista, resumen := "Gravamen proporcional sobre comuneros solventes por la cuota del insolvente.", funcionesAsociadas := ["cuotaInsolventeGravaComunerosArt2211"] }
  , { unidadId := "art-2212", categoria := .regla_determinista, resumen := "Causales de terminación de la comunidad: reunión de cuotas, destrucción o división.", funcionesAsociadas := ["CausalTerminacionComunidadArt2212", "comunidadTerminadaArt2212"] }
  , { unidadId := "art-2213", categoria := .no_operativa, resumen := "Remisión pura a las reglas de partición de la herencia para dividir cosas comunes.", funcionesAsociadas := [] }
  , { unidadId := "art-2214", categoria := .regla_determinista, resumen := "Obligación de indemnizar daños por delito o cuasidelito sin perjuicio de la pena.", funcionesAsociadas := ["obligadoIndemnizarDelitoCuasidelitoArt2214"] }
  , { unidadId := "art-2215", categoria := .regla_derrotable, resumen := "Legitimación activa de dueño, poseedor, heredero, titular de derecho real limitado o tenedor.", funcionesAsociadas := ["TitularAccionDanoArt2215", "legitimadoIndemnizacionDanoArt2215"] }
  , { unidadId := "art-2216", categoria := .regla_mixta, resumen := "Sujetos obligados a indemnizar y límite hasta el provecho para tercero receptor no cómplice.", funcionesAsociadas := ["topeProvechoDoloAjenoArt2216", "obligacionIndemnizarAutorYProvechoArt2216"] }
  , { unidadId := "art-2217", categoria := .regla_derrotable, resumen := "Solidaridad en delito, cuasidelito o dolo cometido por dos o más personas, salvo Arts. 2223 y 2228.", funcionesAsociadas := ["minPersonasSolidaridadIlicitaArt2217", "responsabilidadSolidariaIlicitoPluralArt2217"] }
  , { unidadId := "art-2218", categoria := .regla_determinista, resumen := "Responsabilidad civil del ebrio por daños derivados de su delito o cuasidelito.", funcionesAsociadas := ["ebrioResponsableDanoArt2218"] }
  , { unidadId := "art-2219", categoria := .no_operativa, resumen := "Unidad no operativa (estado = inconstitucional documentado en el corpus).", funcionesAsociadas := [] }
  , { unidadId := "art-2220", categoria := .regla_derrotable, resumen := "Responsabilidad por hechos de personas bajo cuidado, salvo imposibilidad de impedirlos con autoridad y cuidado.", funcionesAsociadas := ["RelacionCuidadoArt2220", "responsablePorHechoAjenoArt2220"] }
  , { unidadId := "art-2221", categoria := .regla_determinista, resumen := "Responsabilidad absoluta de padres por hechos de hijos menores provenientes de mala educación o vicios.", funcionesAsociadas := ["responsabilidadPadresMalaEducacionArt2221"] }
  , { unidadId := "art-2222", categoria := .regla_derrotable, resumen := "Responsabilidad de empleadores por empleados domésticos, salvo ejercicio impropio imprevisible e inimpedible.", funcionesAsociadas := ["responsabilidadEmpleadorDomesticoArt2222"] }
  , { unidadId := "art-2223", categoria := .regla_mixta, resumen := "Responsabilidad por ruina de edificio y división a prorrata entre dos o más copropietarios proindiviso.", funcionesAsociadas := ["minCondominosProrrataEdificioArt2223", "responsabilidadRuinaEdificioArt2223"] }
  , { unidadId := "art-2224", categoria := .no_operativa, resumen := "Remisión pura a la regla 3a. del Art. 1937 cuando la ruina proviene de vicio de construcción.", funcionesAsociadas := [] }
  , { unidadId := "art-2225", categoria := .regla_determinista, resumen := "Derecho de repetición contra bienes del dependiente capaz que perpetró el daño sin orden.", funcionesAsociadas := ["derechoRepeticionContraDependienteArt2225"] }
  , { unidadId := "art-2226", categoria := .regla_derrotable, resumen := "Responsabilidad por daños de animal salvo ausencia de culpa y acción por vicio oculto del dueño.", funcionesAsociadas := ["responsabilidadDanoAnimalArt2226"] }
  , { unidadId := "art-2227", categoria := .regla_determinista, resumen := "Imputabilidad absoluta al tenedor de animal fiero sin utilidad de guarda o servicio de predio.", funcionesAsociadas := ["responsabilidadAnimalFieroArt2227"] }
  , { unidadId := "art-2228", categoria := .regla_derrotable, resumen := "Responsabilidad por cosa que cae o se arroja de edificio y acción popular de remoción.", funcionesAsociadas := ["responsabilidadCosaCaeEdificioArt2228"] }
  , { unidadId := "art-2229", categoria := .regla_determinista, resumen := "Reparación de daño por malicia o negligencia y cinco supuestos especiales tipificados.", funcionesAsociadas := ["SupuestoEspecialDanoArt2229", "obligadoRepararDanoNegligenciaArt2229"] }
  , { unidadId := "art-2230", categoria := .regla_determinista, resumen := "Reducción de apreciación del daño por exposición imprudente del perjudicado.", funcionesAsociadas := ["procedeReduccionPorExposicionImprudenteArt2230"] }
  , { unidadId := "art-2231", categoria := .regla_determinista, resumen := "Indemnización pecuniaria de daño emergente, lucro cesante y perjuicio moral por injurias.", funcionesAsociadas := ["procedeIndemnizacionInjuriasArt2231"] }
  , { unidadId := "art-2232", categoria := .estandar_abierto { unidadId := "art-2232", conceptoIndeterminado := "Gravedad particular del perjuicio y determinación prudencial de indemnización por daño moral", motivoAbstencion := "La apreciación de la gravedad particular del sufrimiento y el quantum reparatorio quedan librados a la prudencia judicial según las circunstancias.", autoridadInterprete := "Juezas y Jueces competentes de lo Civil" }, resumen := "Estándar abierto sobre procedencia agravada y cuantificación prudencial del daño moral.", funcionesAsociadas := [] }
  , { unidadId := "art-2233", categoria := .regla_mixta, resumen := "Legitimación en acción por daño moral: víctima, cónyuge o parientes hasta 2do grado por imposibilidad, derechohabientes o representantes.", funcionesAsociadas := ["maxGradoConsanguinidadDanoMoralArt2233", "legitimadoDanoMoralArt2233"] }
  , { unidadId := "art-2234", categoria := .regla_determinista, resumen := "Independencia de la indemnización por daño moral frente a prestaciones de otras leyes.", funcionesAsociadas := ["indemnizacionDanoMoralIndependienteArt2234"] }
  , { unidadId := "art-2235", categoria := .regla_determinista, resumen := "Prescripción de cuatro años para las acciones del Título XXXIII desde la perpetración del acto.", funcionesAsociadas := ["aniosPrescripcionAccionDanoArt2235", "accionDanoDoloPrescritaArt2235"] }
  , { unidadId := "art-2236", categoria := .regla_derrotable, resumen := "Acción popular por daño contingente a personas indeterminadas y legitimación restringida si son determinadas.", funcionesAsociadas := ["legitimadoAccionDanoContingenteArt2236"] }
  , { unidadId := "art-2237", categoria := .regla_determinista, resumen := "Indemnización de costas, tiempo y diligencia cuando la acción popular resulta fundada.", funcionesAsociadas := ["procedeIndemnizacionAccionPopularArt2237"] }
  , { unidadId := "art-2238", categoria := .definicion, resumen := "Definición de la fianza como obligación accesoria respecto del deudor principal o de otro fiador.", funcionesAsociadas := ["BeneficiarioFianzaArt2238", "esFianzaAccesoriaArt2238"] }
  , { unidadId := "art-2239", categoria := .definicion, resumen := "Clasificación de la fianza en convencional, legal y judicial y sujeción supletoria a reglas convencionales.", funcionesAsociadas := ["ModalidadFianzaArt2239", "sujetaReglasConvencionalesArt2239"] }
  , { unidadId := "art-2240", categoria := .regla_derrotable, resumen := "Sustitución de fianza por prenda o hipoteca suficiente permitida en fianza legal o judicial o con anuencia del acreedor.", funcionesAsociadas := ["sustitucionFianzaPorGarantiaRealArt2240"] }
  , { unidadId := "art-2241", categoria := .regla_determinista, resumen := "Posibilidad de afianzar obligaciones civiles o naturales.", funcionesAsociadas := ["NaturalezaObligacionPrincipalArt2241", "obligacionAfianzableValidaArt2241"] }
  , { unidadId := "art-2242", categoria := .regla_mixta, resumen := "Afianzamiento de obligaciones condicionales, a plazo o futuras con retracto previo a existencia.", funcionesAsociadas := ["retractoFianzaFuturaValidoArt2242"] }
  , { unidadId := "art-2243", categoria := .regla_determinista, resumen := "Otorgamiento de fianza hasta o desde día cierto o bajo condición suspensiva o resolutoria.", funcionesAsociadas := ["modalidadTemporalCondicionalFianzaArt2243"] }
  , { unidadId := "art-2244", categoria := .regla_determinista, resumen := "Validez de estipular remuneración pecuniaria entre fiador y deudor.", funcionesAsociadas := ["estipulacionRemuneracionFiadorValidaArt2244"] }
  , { unidadId := "art-2245", categoria := .regla_determinista, resumen := "Límite cuantitativo de la fianza respecto de la obligación principal y naturaleza dineraria de sustitución.", funcionesAsociadas := ["constituyeFianzaValidaArt2245"] }
  , { unidadId := "art-2246", categoria := .regla_mixta, resumen := "Prohibición de condiciones más gravosas que el deudor principal y reducción de oficio del exceso.", funcionesAsociadas := ["cuantiaFianzaReducidaArt2246", "terminosFianzaValidosArt2246"] }
  , { unidadId := "art-2247", categoria := .regla_determinista, resumen := "Validez del afianzamiento sin orden, sin noticia y contra la voluntad del deudor principal.", funcionesAsociadas := ["afianzamientoSinConsentimientoDeudorArt2247"] }
  , { unidadId := "art-2248", categoria := .regla_determinista, resumen := "Posibilidad de afianzar a persona jurídica y a la herencia yacente.", funcionesAsociadas := ["sujetoPasivoAfianzableArt2248"] }
  , { unidadId := "art-2249", categoria := .regla_derrotable, resumen := "Interpretación estricta de la fianza expresa, inclusiva de intereses y costas de intimación.", funcionesAsociadas := ["alcanceAccesoriosFianzaArt2249"] }
  , { unidadId := "art-2250", categoria := .regla_determinista, resumen := "Cuatro causales en que el deudor debe dar fianza a petición del acreedor.", funcionesAsociadas := ["CausalExigibilidadFianzaArt2250", "obligadoDarFianzaArt2250"] }
  , { unidadId := "art-2251", categoria := .regla_determinista, resumen := "Deber del deudor de prestar nueva fianza ante insolvencia del fiador.", funcionesAsociadas := ["obligadoNuevaFianzaPorInsolvenciaArt2251"] }
  , { unidadId := "art-2252", categoria := .regla_derrotable, resumen := "Requisitos de capacidad, domicilio y solvencia inmobiliaria libre para calificar idoneidad del fiador.", funcionesAsociadas := ["fiadorIdoneoArt2252"] }
  , { unidadId := "art-2253", categoria := .regla_determinista, resumen := "Responsabilidad del fiador hasta de la culpa leve en sus prestaciones.", funcionesAsociadas := ["fiadorRespondeCulpaLeveArt2253"] }
  , { unidadId := "art-2254", categoria := .regla_determinista, resumen := "Transmisibilidad de derechos y obligaciones de los fiadores a sus herederos.", funcionesAsociadas := ["transmisibleAHerederosFianzaArt2254"] }
  , { unidadId := "art-2255", categoria := .regla_determinista, resumen := "Facultad del fiador de pagar la deuda antes de ser reconvenido si el deudor podía hacerlo.", funcionesAsociadas := ["fiadorPuedePagarAntesReconvencionArt2255"] }
  , { unidadId := "art-2256", categoria := .regla_derrotable, resumen := "Oponibilidad de excepciones reales e inoponibilidad de excepciones personales del deudor.", funcionesAsociadas := ["TipoExcepcionFianzaArt2256", "excepcionOponiblePorFiadorArt2256"] }
  , { unidadId := "art-2257", categoria := .regla_determinista, resumen := "Rebaja en la demanda por imposibilidad de subrogación causada por el acreedor.", funcionesAsociadas := ["rebajaPorImposibilidadSubrogacionArt2257"] }
  , { unidadId := "art-2258", categoria := .regla_derrotable, resumen := "Requerimiento del fiador al acreedor y liberación por insolvencia sobrevenida durante retardo.", funcionesAsociadas := ["liberadoPorRetardoAcreedorArt2258"] }
  , { unidadId := "art-2259", categoria := .regla_determinista, resumen := "Reconocimiento del beneficio de excusión en favor del fiador reconvenido.", funcionesAsociadas := ["tieneBeneficioExcursionArt2259"] }
  , { unidadId := "art-2260", categoria := .regla_determinista, resumen := "Seis condiciones necesarias para ejercer el beneficio de excusión.", funcionesAsociadas := ["RequisitosExcursionArt2260", "cumpleRequisitosExcursionArt2260"] }
  , { unidadId := "art-2261", categoria := .regla_determinista, resumen := "Bienes excluidos del señalamiento para la excusión.", funcionesAsociadas := ["bienAptoParaExcursionArt2261"] }
  , { unidadId := "art-2262", categoria := .regla_determinista, resumen := "Autonomía de la renuncia del fiador principal respecto del subfiador.", funcionesAsociadas := ["subfiadorConservaExcursionArt2262"] }
  , { unidadId := "art-2263", categoria := .regla_mixta, resumen := "Anticipo de costos de excusión o ejercicio directo por el fiador en plazo razonable.", funcionesAsociadas := ["gestionCostosExcursionArt2263"] }
  , { unidadId := "art-2264", categoria := .regla_determinista, resumen := "Extensión de la excusión a los bienes de todos los codeudores solidarios.", funcionesAsociadas := ["excursionCodeudoresSolidariosArt2264"] }
  , { unidadId := "art-2265", categoria := .regla_derrotable, resumen := "Unicidad del beneficio de excusión (1 sola vez), salvo bienes posteriormente adquiridos.", funcionesAsociadas := ["maxOposicionesExcursionArt2265", "puedeOponerNuevaExcursionArt2265"] }
  , { unidadId := "art-2266", categoria := .regla_determinista, resumen := "Obligación de aceptar pago parcial de excusión y reconvenir solo por el saldo insoluto.", funcionesAsociadas := ["saldoReconvenibleTrasExcursionArt2266"] }
  , { unidadId := "art-2267", categoria := .regla_mixta, resumen := "Limitación de responsabilidad del fiador por omisión o negligencia del acreedor en la excusión.", funcionesAsociadas := ["responsabilidadTrasNegligenciaExcursionArt2267"] }
  , { unidadId := "art-2268", categoria := .regla_determinista, resumen := "Doble beneficio de excusión del subfiador frente al fiador y al deudor principal.", funcionesAsociadas := ["subfiadorExcuteFiadorYDeudorArt2268"] }
  , { unidadId := "art-2269", categoria := .regla_mixta, resumen := "Beneficio de división entre dos o más fiadores no solidarios, tope expreso y gravamen de insolvencia.", funcionesAsociadas := ["minFiadoresDivisionArt2269", "aplicaBeneficioDivisionArt2269", "cuotaDivisionFiadoresArt2269"] }
  , { unidadId := "art-2270", categoria := .regla_determinista, resumen := "Aplicación del beneficio de división aunque las fianzas se hayan rendido separadamente.", funcionesAsociadas := ["aplicaDivisionFianzasSeparadasArt2270"] }
  , { unidadId := "art-2271", categoria := .regla_derrotable, resumen := "Derecho del fiador a relevo o caución (incluidos 10 años desde otorgamiento), salvo fianza contra voluntad.", funcionesAsociadas := ["aniosRelevoFianzaArt2271", "procedeRelevoOCaucionFiadorArt2271"] }
  , { unidadId := "art-2272", categoria := .regla_derrotable, resumen := "Acción de reembolso del fiador excluyendo gastos inconsiderados o previos a notificación de demanda.", funcionesAsociadas := ["reembolsoProcedenteFiadorArt2272"] }
  , { unidadId := "art-2273", categoria := .regla_determinista, resumen := "Acción del fiador por encargo de tercero contra el mandante y el deudor principal.", funcionesAsociadas := ["accionContraMandanteYDeudorArt2273"] }
  , { unidadId := "art-2274", categoria := .regla_determinista, resumen := "Alcance de la repetición del fiador frente a deudores principales solidarios.", funcionesAsociadas := ["alcanceRepeticionDeudoresSolidariosArt2274"] }
  , { unidadId := "art-2275", categoria := .regla_determinista, resumen := "Imposibilidad de reconvenir al deudor antes de expirar el plazo si el fiador pagó anticipadamente.", funcionesAsociadas := ["puedeReconvenirDeudorTrasPagoAnticipadoArt2275"] }
  , { unidadId := "art-2276", categoria := .regla_derrotable, resumen := "Improcedencia de repetición por deuda condonada salvo cesión de acción por el acreedor.", funcionesAsociadas := ["repeticionPorParteCondonadaArt2276"] }
  , { unidadId := "art-2277", categoria := .regla_derrotable, resumen := "Tres exclusiones de la acción de reembolso del fiador contra el deudor principal.", funcionesAsociadas := ["excluidaAccionReembolsoArt2277"] }
  , { unidadId := "art-2278", categoria := .regla_determinista, resumen := "Responsabilidad del deudor que paga sin avisar al fiador por el doble pago de éste.", funcionesAsociadas := ["responsableDeudorPorPagoSinAvisoArt2278"] }
  , { unidadId := "art-2279", categoria := .regla_determinista, resumen := "Efectos del pago del fiador sin aviso: oponibilidad de excepciones y pérdida de recurso si deudor paga.", funcionesAsociadas := ["efectosPagoFiadorSinAvisoArt2279"] }
  , { unidadId := "art-2280", categoria := .regla_determinista, resumen := "Subrogación del cofiador que paga en exceso contra los demás cofiadores.", funcionesAsociadas := ["excesoSubrogableContraCofiadoresArt2280"] }
  , { unidadId := "art-2281", categoria := .regla_determinista, resumen := "Excepciones inoponibles entre cofiadores tras el pago.", funcionesAsociadas := ["excepcionOponibleEntreCofiadoresArt2281"] }
  , { unidadId := "art-2282", categoria := .regla_determinista, resumen := "Responsabilidad del subfiador por insolvencia de su fiador frente a los otros cofiadores.", funcionesAsociadas := ["subfiadorRespondeAnteCofiadoresArt2282"] }
  , { unidadId := "art-2283", categoria := .regla_determinista, resumen := "Modos generales y especiales de extinción total o parcial de la fianza.", funcionesAsociadas := ["CausalExtincionFianzaArt2283", "fianzaExtinguidaArt2283"] }
  , { unidadId := "art-2284", categoria := .regla_determinista, resumen := "Extinción irrevocable de la fianza por dación en pago voluntariamente aceptada.", funcionesAsociadas := ["fianzaExtinguidaPorDacionEnPagoArt2284"] }
  , { unidadId := "art-2285", categoria := .regla_derrotable, resumen := "Extinción por confusión y subsistencia excepcional del subfiador en confusión deudor-fiador.", funcionesAsociadas := ["subsisteObligacionTrasConfusionFianzaArt2285"] }
  , { unidadId := "art-2286", categoria := .definicion, resumen := "Definición del contrato de empeño o prenda sobre cosa mueble entregada al acreedor.", funcionesAsociadas := ["ContratoPrendaArt2286"] }
  , { unidadId := "art-2287", categoria := .regla_determinista, resumen := "Otorgamiento condicional, temporal o previo/posterior para obligaciones presentes o futuras.", funcionesAsociadas := ["alcanceTemporalPrendaArt2287"] }
  , { unidadId := "art-2288", categoria := .regla_determinista, resumen := "Perfeccionamiento real del contrato de prenda únicamente por la entrega al acreedor.", funcionesAsociadas := ["prendaPerfeccionadaArt2288"] }
  , { unidadId := "art-2289", categoria := .regla_determinista, resumen := "Requisito de facultad de enajenar para empeñar una cosa.", funcionesAsociadas := ["puedeEmpenarCosaArt2289"] }
  , { unidadId := "art-2290", categoria := .regla_determinista, resumen := "Constitución válida de prenda por un tercero en favor del deudor.", funcionesAsociadas := ["prendaPorTerceroValidaArt2290"] }
  , { unidadId := "art-2291", categoria := .regla_determinista, resumen := "Requisitos de entrega del título y notificación prohibitiva en prenda de crédito.", funcionesAsociadas := ["prendaCreditoPerfeccionadaArt2291"] }
  , { unidadId := "art-2292", categoria := .regla_derrotable, resumen := "Subsistencia de prenda de cosa ajena hasta reclamo del dueño, salvo mala fe sobre origen ilícito o pérdida.", funcionesAsociadas := ["subsistePrendaCosaAjenaArt2292"] }
  , { unidadId := "art-2293", categoria := .regla_determinista, resumen := "Derecho a reemplazo, caución o exigibilidad anticipada ante reivindicación de la prenda.", funcionesAsociadas := ["remedioAcreedorPorReivindicacionPrendaArt2293"] }
  , { unidadId := "art-2294", categoria := .regla_derrotable, resumen := "Prohibición de apoderamiento o retención sin consentimiento salvo mandato judicial o legal expreso.", funcionesAsociadas := ["tomaORetencionPrendaLicitaArt2294"] }
  , { unidadId := "art-2295", categoria := .regla_derrotable, resumen := "Acción de recuperación de tenencia de prenda, enervable por pago total de la deuda garantizada.", funcionesAsociadas := ["procedeRecuperacionPrendaArt2295"] }
  , { unidadId := "art-2296", categoria := .regla_determinista, resumen := "Deber de custodia como buen padre de familia y responsabilidad por deterioros culpables.", funcionesAsociadas := ["responsableDeterioroPrendaArt2296"] }
  , { unidadId := "art-2297", categoria := .regla_determinista, resumen := "Prohibición de usar la prenda sin consentimiento del deudor.", funcionesAsociadas := ["usoPrendaPermitidoArt2297"] }
  , { unidadId := "art-2298", categoria := .regla_derrotable, resumen := "Condiciones de restitución por pago total, reemplazo sin perjuicio o abuso del acreedor.", funcionesAsociadas := ["puedeReclamarRestitucionPrendaArt2298"] }
  , { unidadId := "art-2299", categoria := .regla_determinista, resumen := "Realización en pública subasta o adjudicación pericial y nulidad de pacto comisorio.", funcionesAsociadas := ["realizacionPrendaValidaArt2299"] }
  , { unidadId := "art-2300", categoria := .regla_determinista, resumen := "Admisión del acreedor y del deudor en la licitación de la prenda.", funcionesAsociadas := ["admitidoALicitacionPrendaArt2300"] }
  , { unidadId := "art-2301", categoria := .regla_determinista, resumen := "Derecho del deudor a rescatar la prenda pagando capital y gastos antes de consumarse la venta.", funcionesAsociadas := ["puedeRescatarPrendaArt2301"] }
  , { unidadId := "art-2302", categoria := .regla_determinista, resumen := "Adjudicación directa por tasación sin subasta cuando el valor no excede de 80 USD.", funcionesAsociadas := ["topeAdjudicacionDirectaPrendaUSDArt2302", "procedeAdjudicacionDirectaSinSubastaArt2302"] }
  , { unidadId := "art-2303", categoria := .regla_derrotable, resumen := "Restitución tras pago total y retención tácita excepcional por créditos posteriores exigibles.", funcionesAsociadas := ["procedeRetencionTacitaPrendaArt2303"] }
  , { unidadId := "art-2304", categoria := .regla_determinista, resumen := "Orden de imputación del precio insuficiente a costos, intereses y pluralidad de obligaciones.", funcionesAsociadas := ["minObligacionesImputacionPrendaArt2304", "imputacionPrecioPrendaArt2304"] }
  , { unidadId := "art-2305", categoria := .regla_determinista, resumen := "Restitución con aumentos e imputación de frutos percibidos con entrega del sobrante.", funcionesAsociadas := ["saldoFrutosPrendaARestituirArt2305"] }
  , { unidadId := "art-2306", categoria := .regla_determinista, resumen := "Derecho del comprador o titular oneroso del goce a retirar la prenda pagando solo la deuda garantizada.", funcionesAsociadas := ["adquirenteExigeEntregaPrendaArt2306"] }
  , { unidadId := "art-2307", categoria := .regla_determinista, resumen := "Indivisibilidad de la prenda respecto de coherederos del deudor y del acreedor.", funcionesAsociadas := ["prendaIndivisibleArt2307"] }
  , { unidadId := "art-2308", categoria := .regla_mixta, resumen := "Extinción del derecho de prenda por destrucción, confusión o resolución del dominio.", funcionesAsociadas := ["CausalExtincionPrendaArt2308", "prendaExtinguidaArt2308"] }
  , { unidadId := "art-2309", categoria := .definicion, resumen := "Definición legal de hipoteca como derecho de prenda sobre inmuebles en poder del deudor.", funcionesAsociadas := ["ConceptoHipotecaArt2309"] }
  , { unidadId := "art-2310", categoria := .regla_determinista, resumen := "Indivisibilidad de la hipoteca sobre toda cosa y parte para toda deuda y parte.", funcionesAsociadas := ["hipotecaIndivisibleArt2310"] }
  , { unidadId := "art-2311", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública o constitución por mandato legal para la hipoteca.", funcionesAsociadas := ["otorgamientoHipotecaValidoArt2311"] }
  , { unidadId := "art-2312", categoria := .regla_determinista, resumen := "Inscripción registral constitutiva como requisito de validez y prelación temporal.", funcionesAsociadas := ["hipotecaInscritaValidaArt2312"] }
  , { unidadId := "art-2313", categoria := .regla_determinista, resumen := "Eficacia en Ecuador de contratos hipotecarios extranjeros tras inscripción cantonal.", funcionesAsociadas := ["hipotecaExtranjeraEficazArt2313"] }
  , { unidadId := "art-2314", categoria := .regla_determinista, resumen := "Retrotracción de la fecha de hipoteca validada por ratificación o tiempo a la inscripción.", funcionesAsociadas := ["fechaHipotecaValidadaArt2314"] }
  , { unidadId := "art-2315", categoria := .regla_determinista, resumen := "Hipoteca bajo condición, a día cierto o para obligaciones futuras desde su inscripción.", funcionesAsociadas := ["eficaciaHipotecaCondicionalOFuturaArt2315"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b21_solidaridad_ilicita_exige_al_menos_dos_autores_art2217 :
    ∀ (n : Nat) (exc : Bool),
      n < 2 → responsabilidadSolidariaIlicitoPluralArt2217 n exc = false := by
  intro n exc hn
  unfold responsabilidadSolidariaIlicitoPluralArt2217 minPersonasSolidaridadIlicitaArt2217
  have hf : decide (n ≥ 2) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cc_b21_animal_fiero_sin_utilidad_siempre_imputable_art2227 :
    responsabilidadAnimalFieroArt2227 true false = true := by
  rfl

theorem thm_cc_b21_prescripcion_dano_dolo_4_anios_art2235 :
    ∀ (n : Nat),
      n < 4 → accionDanoDoloPrescritaArt2235 ⟨n⟩ = false := by
  intro n hn
  unfold accionDanoDoloPrescritaArt2235 aniosPrescripcionAccionDanoArt2235
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b21_cuantia_fianza_reducida_acotada_por_principal_art2246 :
    ∀ (cf cp : CentavosUSD),
      (cuantiaFianzaReducidaArt2246 cf cp).valor ≤ cp.valor ∧
      (cuantiaFianzaReducidaArt2246 cf cp).valor ≤ cf.valor := by
  intro cf cp
  unfold cuantiaFianzaReducidaArt2246
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

theorem thm_cc_b21_fiador_no_opone_excepcion_personal_deudor_art2256 :
    excepcionOponiblePorFiadorArt2256 .personalDelDeudor = false := by
  rfl

theorem thm_cc_b21_contra_voluntad_excluye_relevo_art2271 :
    ∀ (a : Anios) (p d o : Bool),
      procedeRelevoOCaucionFiadorArt2271 a p d o true = false := by
  intro a p d o
  rfl

theorem thm_cc_b21_pacto_comisorio_invalida_realizacion_prenda_art2299 :
    ∀ (m s : Bool),
      realizacionPrendaValidaArt2299 m s true = false := by
  intro m s
  unfold realizacionPrendaValidaArt2299
  simp

theorem thm_cc_b21_hipoteca_sin_inscripcion_no_vale_art2312 :
    ∀ (o : Bool), hipotecaInscritaValidaArt2312 o false = false := by
  intro o
  unfold hipotecaInscritaValidaArt2312
  simp

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    obligadoDeudasComunidadUniversalArt2206 true true = true ∧
    obligadoDeudasComunidadUniversalArt2206 false true = false ∧
    responsabilidadDeudaComunidadArt2207 .contraidaPorUnComunero true false = true ∧
    responsabilidadDeudaComunidadArt2207 .contraidaPorUnComunero false true = false ∧
    responsabilidadDeudaComunidadArt2207 .colectivaSinCuotasSinSolidaridad false true = true ∧
    responsabilidadComuneroPorExtraccionArt2208 ⟨1000⟩ ⟨100⟩ ⟨50⟩ = ⟨1150⟩ ∧
    contribucionObrasComunidadArt2209 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    frutosComuneroArt2210 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    cuotaInsolventeGravaComunerosArt2211 true true = true ∧
    cuotaInsolventeGravaComunerosArt2211 true false = false ∧
    comunidadTerminadaArt2212 .divisionHaberComun true = true ∧
    comunidadTerminadaArt2212 .destruccionCosaComun false = false ∧
    obligadoIndemnizarDelitoCuasidelitoArt2214 true true = true ∧
    obligadoIndemnizarDelitoCuasidelitoArt2214 true false = false ∧
    legitimadoIndemnizacionDanoArt2215 .duenoPoseedorOHeredero false false = true ∧
    legitimadoIndemnizacionDanoArt2215 .meroTenedorConObligacionResponder false false = false ∧
    legitimadoIndemnizacionDanoArt2215 .meroTenedorConObligacionResponder false true = true ∧
    topeProvechoDoloAjenoArt2216 ⟨1000⟩ ⟨300⟩ false = ⟨300⟩ ∧
    topeProvechoDoloAjenoArt2216 ⟨1000⟩ ⟨300⟩ true = ⟨1000⟩ ∧
    obligacionIndemnizarAutorYProvechoArt2216 false true = true ∧
    obligacionIndemnizarAutorYProvechoArt2216 false false = false ∧
    responsabilidadSolidariaIlicitoPluralArt2217 1 false = false ∧
    responsabilidadSolidariaIlicitoPluralArt2217 2 false = true ∧
    responsabilidadSolidariaIlicitoPluralArt2217 3 false = true ∧
    responsabilidadSolidariaIlicitoPluralArt2217 2 true = false ∧
    ebrioResponsableDanoArt2218 true true = true ∧
    ebrioResponsableDanoArt2218 true false = false ∧
    responsablePorHechoAjenoArt2220 .padresSobreHijosMenoresMismaCasa true true = true ∧
    responsablePorHechoAjenoArt2220 .padresSobreHijosMenoresMismaCasa true false = false ∧
    responsabilidadPadresMalaEducacionArt2221 true true = true ∧
    responsabilidadPadresMalaEducacionArt2221 true false = false ∧
    responsabilidadEmpleadorDomesticoArt2222 true false = true ∧
    responsabilidadEmpleadorDomesticoArt2222 true true = false ∧
    responsabilidadRuinaEdificioArt2223 false true 1 ⟨10000⟩ ⟨5000⟩ = ⟨10000⟩ ∧
    responsabilidadRuinaEdificioArt2223 false true 2 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    responsabilidadRuinaEdificioArt2223 false true 3 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    derechoRepeticionContraDependienteArt2225 true true true = true ∧
    derechoRepeticionContraDependienteArt2225 true false true = false ∧
    responsabilidadDanoAnimalArt2226 true false = true ∧
    responsabilidadDanoAnimalArt2226 false false = false ∧
    responsabilidadAnimalFieroArt2227 true false = true ∧
    responsabilidadAnimalFieroArt2227 true true = false ∧
    responsabilidadCosaCaeEdificioArt2228 true false false = true ∧
    responsabilidadCosaCaeEdificioArt2228 true true false = false ∧
    obligadoRepararDanoNegligenciaArt2229 .productoDefectuosoEnCirculacion false = true ∧
    obligadoRepararDanoNegligenciaArt2229 .disparoImprudenteArmaFuego false = false := by
  decide

example :
    procedeReduccionPorExposicionImprudenteArt2230 true = true ∧
    procedeReduccionPorExposicionImprudenteArt2230 false = false ∧
    procedeIndemnizacionInjuriasArt2231 true = true ∧
    procedeIndemnizacionInjuriasArt2231 false = false ∧
    legitimadoDanoMoralArt2233 false true false false false false false 0 = false ∧
    legitimadoDanoMoralArt2233 false true false false false false false 1 = true ∧
    legitimadoDanoMoralArt2233 false true false false false false false 2 = true ∧
    legitimadoDanoMoralArt2233 false true false false false false false 3 = false ∧
    indemnizacionDanoMoralIndependienteArt2234 true = true ∧
    indemnizacionDanoMoralIndependienteArt2234 false = true ∧
    accionDanoDoloPrescritaArt2235 ⟨3⟩ = false ∧
    accionDanoDoloPrescritaArt2235 ⟨4⟩ = true ∧
    accionDanoDoloPrescritaArt2235 ⟨5⟩ = true ∧
    legitimadoAccionDanoContingenteArt2236 true false = true ∧
    legitimadoAccionDanoContingenteArt2236 false false = false ∧
    procedeIndemnizacionAccionPopularArt2237 true = true ∧
    procedeIndemnizacionAccionPopularArt2237 false = false ∧
    esFianzaAccesoriaArt2238 .deudorPrincipal true = true ∧
    esFianzaAccesoriaArt2238 .otroFiador false = false ∧
    sujetaReglasConvencionalesArt2239 .legal false = true ∧
    sujetaReglasConvencionalesArt2239 .judicial true = false ∧
    sustitucionFianzaPorGarantiaRealArt2240 .convencional false true = false ∧
    sustitucionFianzaPorGarantiaRealArt2240 .legal false true = true ∧
    obligacionAfianzableValidaArt2241 .civil = true ∧
    obligacionAfianzableValidaArt2241 .natural = true ∧
    retractoFianzaFuturaValidoArt2242 true false = true ∧
    retractoFianzaFuturaValidoArt2242 true true = false ∧
    modalidadTemporalCondicionalFianzaArt2243 true = true ∧
    estipulacionRemuneracionFiadorValidaArt2244 true = true ∧
    estipulacionRemuneracionFiadorValidaArt2244 false = false ∧
    constituyeFianzaValidaArt2245 ⟨500⟩ ⟨500⟩ true = true ∧
    constituyeFianzaValidaArt2245 ⟨501⟩ ⟨500⟩ true = false ∧
    cuantiaFianzaReducidaArt2246 ⟨800⟩ ⟨500⟩ = ⟨500⟩ ∧
    terminosFianzaValidosArt2246 ⟨500⟩ ⟨500⟩ false false = true ∧
    terminosFianzaValidosArt2246 ⟨500⟩ ⟨500⟩ true false = false ∧
    afianzamientoSinConsentimientoDeudorArt2247 true = true ∧
    sujetoPasivoAfianzableArt2248 true false false = true ∧
    sujetoPasivoAfianzableArt2248 false false false = false ∧
    alcanceAccesoriosFianzaArt2249 true true false = true ∧
    alcanceAccesoriosFianzaArt2249 true true true = false ∧
    obligadoDarFianzaArt2250 .estipuladaPorDeudor true = true ∧
    obligadoDarFianzaArt2250 .disminucionFacultadesPeligroManifiesto false = false ∧
    obligadoNuevaFianzaPorInsolvenciaArt2251 true = true ∧
    obligadoNuevaFianzaPorInsolvenciaArt2251 false = false ∧
    fiadorIdoneoArt2252 true true true false false false = true ∧
    fiadorIdoneoArt2252 true true true false false true = false ∧
    fiadorRespondeCulpaLeveArt2253 true = true ∧
    transmisibleAHerederosFianzaArt2254 true = true ∧
    fiadorPuedePagarAntesReconvencionArt2255 true = true ∧
    excepcionOponiblePorFiadorArt2256 .realInherenteObligacion = true ∧
    excepcionOponiblePorFiadorArt2256 .personalDelDeudor = false ∧
    rebajaPorImposibilidadSubrogacionArt2257 ⟨1000⟩ ⟨400⟩ true = ⟨600⟩ ∧
    liberadoPorRetardoAcreedorArt2258 true true true true = true ∧
    liberadoPorRetardoAcreedorArt2258 true true false true = false := by
  decide

example :
    tieneBeneficioExcursionArt2259 true = true ∧
    cumpleRequisitosExcursionArt2260 ⟨true, true, true, true, true, true⟩ = true ∧
    cumpleRequisitosExcursionArt2260 ⟨false, true, true, true, true, true⟩ = false ∧
    bienAptoParaExcursionArt2261 true true true true true = true ∧
    bienAptoParaExcursionArt2261 false true true true true = false ∧
    subfiadorConservaExcursionArt2262 false = true ∧
    subfiadorConservaExcursionArt2262 true = false ∧
    gestionCostosExcursionArt2263 false true = true ∧
    gestionCostosExcursionArt2263 false false = false ∧
    excursionCodeudoresSolidariosArt2264 true true = true ∧
    puedeOponerNuevaExcursionArt2265 0 false = true ∧
    puedeOponerNuevaExcursionArt2265 1 false = false ∧
    puedeOponerNuevaExcursionArt2265 2 false = false ∧
    puedeOponerNuevaExcursionArt2265 1 true = true ∧
    saldoReconvenibleTrasExcursionArt2266 ⟨1000⟩ ⟨300⟩ = ⟨700⟩ ∧
    responsabilidadTrasNegligenciaExcursionArt2267 ⟨1000⟩ ⟨600⟩ true false = ⟨400⟩ ∧
    responsabilidadTrasNegligenciaExcursionArt2267 ⟨1000⟩ ⟨600⟩ true true = ⟨0⟩ ∧
    subfiadorExcuteFiadorYDeudorArt2268 true = true ∧
    aplicaBeneficioDivisionArt2269 1 false = false ∧
    aplicaBeneficioDivisionArt2269 2 false = true ∧
    aplicaBeneficioDivisionArt2269 3 false = true ∧
    cuotaDivisionFiadoresArt2269 ⟨1000⟩ ⟨400⟩ 1 false false = ⟨1000⟩ ∧
    cuotaDivisionFiadoresArt2269 ⟨1000⟩ ⟨400⟩ 2 false false = ⟨500⟩ ∧
    cuotaDivisionFiadoresArt2269 ⟨1000⟩ ⟨400⟩ 3 false false = ⟨333⟩ ∧
    cuotaDivisionFiadoresArt2269 ⟨1000⟩ ⟨400⟩ 2 false true = ⟨400⟩ ∧
    aplicaDivisionFianzasSeparadasArt2270 true true true = true ∧
    procedeRelevoOCaucionFiadorArt2271 ⟨9⟩ false false false false = false ∧
    procedeRelevoOCaucionFiadorArt2271 ⟨10⟩ false false false false = true ∧
    procedeRelevoOCaucionFiadorArt2271 ⟨11⟩ false false false false = true ∧
    reembolsoProcedenteFiadorArt2272 ⟨1000⟩ ⟨100⟩ ⟨50⟩ false = ⟨1150⟩ ∧
    reembolsoProcedenteFiadorArt2272 ⟨1000⟩ ⟨100⟩ ⟨50⟩ true = ⟨1100⟩ ∧
    accionContraMandanteYDeudorArt2273 true true = true ∧
    alcanceRepeticionDeudoresSolidariosArt2274 true false = true ∧
    alcanceRepeticionDeudoresSolidariosArt2274 false false = false ∧
    puedeReconvenirDeudorTrasPagoAnticipadoArt2275 true = true ∧
    puedeReconvenirDeudorTrasPagoAnticipadoArt2275 false = false ∧
    repeticionPorParteCondonadaArt2276 true = true ∧
    repeticionPorParteCondonadaArt2276 false = false ∧
    excluidaAccionReembolsoArt2277 true false false = true ∧
    excluidaAccionReembolsoArt2277 false false false = false ∧
    responsableDeudorPorPagoSinAvisoArt2278 true true = true ∧
    efectosPagoFiadorSinAvisoArt2279 true true = true ∧
    excesoSubrogableContraCofiadoresArt2280 ⟨600⟩ ⟨400⟩ = ⟨200⟩ ∧
    excepcionOponibleEntreCofiadoresArt2281 true false false = true ∧
    excepcionOponibleEntreCofiadoresArt2281 true true false = false ∧
    subfiadorRespondeAnteCofiadoresArt2282 true true = true ∧
    fianzaExtinguidaArt2283 .relevoPorAcreedor true = true ∧
    fianzaExtinguidaArt2283 .extincionObligacionPrincipal false = false ∧
    fianzaExtinguidaPorDacionEnPagoArt2284 true true = true ∧
    subsisteObligacionTrasConfusionFianzaArt2285 false true true = true ∧
    subsisteObligacionTrasConfusionFianzaArt2285 true true true = false := by
  decide

example :
    alcanceTemporalPrendaArt2287 true true = true ∧
    prendaPerfeccionadaArt2288 ⟨true, true, true⟩ = true ∧
    prendaPerfeccionadaArt2288 ⟨true, false, true⟩ = false ∧
    puedeEmpenarCosaArt2289 true = true ∧
    puedeEmpenarCosaArt2289 false = false ∧
    prendaPorTerceroValidaArt2290 true true = true ∧
    prendaCreditoPerfeccionadaArt2291 true true = true ∧
    prendaCreditoPerfeccionadaArt2291 true false = false ∧
    subsistePrendaCosaAjenaArt2292 false false = true ∧
    subsistePrendaCosaAjenaArt2292 false true = false ∧
    remedioAcreedorPorReivindicacionPrendaArt2293 true false = true ∧
    tomaORetencionPrendaLicitaArt2294 false false false = false ∧
    tomaORetencionPrendaLicitaArt2294 false true false = true ∧
    procedeRecuperacionPrendaArt2295 true false = true ∧
    procedeRecuperacionPrendaArt2295 true true = false ∧
    responsableDeterioroPrendaArt2296 true = true ∧
    usoPrendaPermitidoArt2297 true = true ∧
    usoPrendaPermitidoArt2297 false = false ∧
    puedeReclamarRestitucionPrendaArt2298 false true = true ∧
    puedeReclamarRestitucionPrendaArt2298 false false = false ∧
    realizacionPrendaValidaArt2299 true true false = true ∧
    realizacionPrendaValidaArt2299 true true true = false ∧
    admitidoALicitacionPrendaArt2300 false true = true ∧
    puedeRescatarPrendaArt2301 false true = true ∧
    puedeRescatarPrendaArt2301 true true = false ∧
    procedeAdjudicacionDirectaSinSubastaArt2302 ⟨79⟩ true = true ∧
    procedeAdjudicacionDirectaSinSubastaArt2302 ⟨80⟩ true = true ∧
    procedeAdjudicacionDirectaSinSubastaArt2302 ⟨81⟩ true = false ∧
    procedeRetencionTacitaPrendaArt2303 true true true = true ∧
    procedeRetencionTacitaPrendaArt2303 true false true = false ∧
    imputacionPrecioPrendaArt2304 ⟨1000⟩ ⟨200⟩ 1 = (⟨800⟩, false) ∧
    imputacionPrecioPrendaArt2304 ⟨1000⟩ ⟨200⟩ 2 = (⟨800⟩, true) ∧
    imputacionPrecioPrendaArt2304 ⟨1000⟩ ⟨200⟩ 3 = (⟨800⟩, true) ∧
    saldoFrutosPrendaARestituirArt2305 ⟨500⟩ ⟨300⟩ = ⟨200⟩ ∧
    adquirenteExigeEntregaPrendaArt2306 true true = true ∧
    prendaIndivisibleArt2307 true = true ∧
    prendaExtinguidaArt2308 .destruccionCompletaCosa true = true ∧
    prendaExtinguidaArt2308 .propiedadPasaAlAcreedor false = false ∧
    hipotecaIndivisibleArt2310 true = true ∧
    otorgamientoHipotecaValidoArt2311 true false = true ∧
    hipotecaInscritaValidaArt2312 true true = true ∧
    hipotecaExtranjeraEficazArt2313 true true = true ∧
    fechaHipotecaValidadaArt2314 ⟨2025, 6, 1⟩ true = some ⟨2025, 6, 1⟩ ∧
    fechaHipotecaValidadaArt2314 ⟨2025, 6, 1⟩ false = none ∧
    eficaciaHipotecaCondicionalOFuturaArt2315 true true true = true ∧
    eficaciaHipotecaCondicionalOFuturaArt2315 true false true = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque21
