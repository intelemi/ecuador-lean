import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque04

Formalización granular integral de las 110 unidades del Bloque04 del
**Código Civil** (`codigo-civil`, Arts. 334–443):
- Pruebas del estado civil, posesión notoria de 10 años, cosa juzgada y colusión en 5 años (Arts. 334–348)
- Alimentos que se deben por ley: congruos y necesarios, prelación, límite 18 años (Arts. 349–366)
- Tutelas y curadurías: clasificación, delación testamentaria, legítima y dativa (Arts. 367–397)
- Diligencias previas: discernimiento, fianza, inventario en 90 días y apunte privado con 3 testigos (Arts. 398–414)
- Administración de bienes del pupilo: enajenación, transacción >1000 USD, arriendos 8/5 años y tope 18 años, conflicto hasta 4° grado, rendición de cuentas (Arts. 415–443)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340", "art-341"
  , "art-342", "art-343", "art-344", "art-345", "art-346", "art-347", "art-348", "art-349"
  , "art-350", "art-351", "art-352", "art-353", "art-354", "art-355", "art-356", "art-357"
  , "art-358", "art-359", "art-360", "art-361", "art-362", "art-363", "art-364", "art-365"
  , "art-366", "art-367", "art-368", "art-369", "art-370", "art-371", "art-372", "art-373"
  , "art-374", "art-375", "art-376", "art-377", "art-378", "art-379", "art-380", "art-381"
  , "art-382", "art-383", "art-384", "art-385", "art-386", "art-387", "art-388", "art-389"
  , "art-390", "art-391", "art-392", "art-393", "art-394", "art-395", "art-396", "art-397"
  , "art-398", "art-399", "art-400", "art-401", "art-402", "art-403", "art-404", "art-405"
  , "art-406", "art-407", "art-408", "art-409", "art-410", "art-411", "art-412", "art-413"
  , "art-414", "art-415", "art-416", "art-417", "art-418", "art-419", "art-420", "art-421"
  , "art-422", "art-423", "art-424", "art-425", "art-426", "art-427", "art-428", "art-429"
  , "art-430", "art-431", "art-432", "art-433", "art-434", "art-435", "art-436", "art-437"
  , "art-438", "art-439", "art-440", "art-441", "art-442", "art-443"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure PosesionNotoriaMatrimonioArt338 where
  tratoDomesticoYSocialComoConyuges : Bool
  recibidaPorDeudosAmigosYVecindario : Bool
  deriving DecidableEq, Repr, BEq

structure PosesionNotoriaHijoArt339 where
  tratoYEducacionCompetenteComoHijo : Bool
  presentadoYReputadoEnVecindario : Bool
  deriving DecidableEq, Repr, BEq

inductive CategoriaAlimentarioArt349 where
  | conyuge
  | hijos
  | descendientes
  | padres
  | ascendientes
  | hermanos
  | donanteCuantioso
  deriving DecidableEq, Repr, BEq

inductive ClaseAlimentosArt351 where
  | congruos
  | necesarios
  deriving DecidableEq, Repr, BEq

inductive OrdenPrelacionAlimentosArt354 where
  | primero
  | segundo
  | tercero
  | cuarto
  deriving DecidableEq, Repr, BEq

inductive CargoGuardaArt367 where
  | tutela
  | curaduriaGeneral
  | curaduriaBienes
  | curaduriaAdjunta
  | curaduriaEspecial
  deriving DecidableEq, Repr, BEq

inductive SupuestoCuradorBienesArt372 where
  | bienesDelAusente
  | herenciaYacente
  | derechosEventualesNasciturus
  deriving DecidableEq, Repr, BEq

inductive OrigenGuardaArt381 where
  | testamentaria
  | legitima
  | dativa
  deriving DecidableEq, Repr, BEq

inductive OrdenLlamamientoGuardaLegitimaArt393 where
  | primeroPadre
  | segundoMadre
  | terceroOtrosAscendientes
  | cuartoColaterales
  deriving DecidableEq, Repr, BEq

inductive CausalExencionFianzaArt400 where
  | conyugeAscendienteODescendiente
  | interinoCortoTiempo
  | negocioParticularSinBienes
  | pocosBienesYProbidad
  | obligadoAFianza
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 334 CC: presunción de autenticidad y pureza de los documentos del estado civil en forma debida. -/
def presuncionAutenticidadActaArt334 (documentoEnFormaDebida : Bool) : Bool :=
  documentoEnFormaDebida

/-- Art. 335 CC: rechazo del documento auténtico probando falta de identidad personal. -/
def documentoEstadoCivilEficazArt335
    (autenticoYPuro probadaNoIdentidadPersonal : Bool) : Bool :=
  autenticoYPuro && !probadaNoIdentidadPersonal

/-- Art. 336 CC: las actas atestiguan la declaración hecha pero no su veracidad, siendo impugnables por falsedad. -/
def declaracionEnActaImpugnableArt336 (constaFalsedadDeclaracion : Bool) : Bool :=
  constaFalsedadDeclaracion

/-- Art. 337 CC: prueba supletoria de estado civil e inadmisibilidad de demanda de hijo sin prueba COGEP. -/
def pruebaSupletoriaEstadoCivilValidaArt337
    (esDemandaHijoAlimentosOHerencia tienePruebaCOGEP tienePruebaSupletoria : Bool) : Bool :=
  if esDemandaHijoAlimentosOHerencia then tienePruebaCOGEP
  else tienePruebaSupletoria

/-- Art. 340 CC: duración mínima de 10 años continuos para recibir la posesión notoria como prueba. -/
def aniosMinimosPosesionNotoriaArt340 : Anios := ⟨10⟩

def posesionNotoriaCumpleDuracionArt340 (aniosContinuos : Anios) : Bool :=
  decide (aniosContinuos.valor ≥ aniosMinimosPosesionNotoriaArt340.valor)

/-- Art. 341 CC: prueba de posesión notoria mediante conjunto de testimonios fidedignos irrefragables. -/
def pruebaPosesionNotoriaSuficienteArt341
    (testimoniosFidedignosIrrefragables explicadaFaltaPartida : Bool) : Bool :=
  testimoniosFidedignosIrrefragables && explicadaFaltaPartida

/-- Art. 342 CC: atribución judicial de edad media entre la mayor y menor compatibles con desarrollo físico. -/
def divisorEdadMediaArt342 : Nat := 2

def edadMediaCalificadaArt342 (edadMenorCompatible edadMayorCompatible : Nat) : Nat :=
  (edadMenorCompatible + edadMayorCompatible) / divisorEdadMediaArt342

/-- Art. 343 CC: eficacia erga omnes del fallo que declara verdadera o falsa la calidad de hijo o maternidad. -/
def falloFiliacionErgaOmnesArt343 (declaraCalidadHijoOMaternidad : Bool) : Bool :=
  declaraCalidadHijoOMaternidad

/-- Art. 344 CC: tres requisitos acumulativos para efecto erga omnes: cosa juzgada, legítimo contradictor y sin colusión. -/
def requisitosEfectoErgaOmnesArt344
    (cosaJuzgada legitimoContradictor sinColusion : Bool) : Bool :=
  cosaJuzgada && legitimoContradictor && sinColusion

/-- Art. 345 CC: definición de legítimo contradictor en paternidad o maternidad y sucesión por herederos. -/
def esLegitimoContradictorArt345
    (cuestionPaternidadEntrePadreEHijo cuestionMaternidadEntreMadreEHijo esHerederoReemplazante : Bool) : Bool :=
  cuestionPaternidadEntrePadreEHijo || cuestionMaternidadEntreMadreEHijo || esHerederoReemplazante

/-- Art. 346 CC: los herederos representan al contradictor fallecido y el fallo aprovecha o perjudica a los demás. -/
def falloAfectaDemasHerederosArt346 (contradictorFallecioAntesSentencia : Bool) : Bool :=
  contradictorFallecioAntesSentencia

/-- Art. 347 CC: admisibilidad de la prueba de colusión únicamente dentro de los 5 años subsiguientes a la sentencia. -/
def plazoPruebaColusionAniosArt347 : Anios := ⟨5⟩

def pruebaColusionEnPlazoArt347 (aniosDesdeSentencia : Anios) : Bool :=
  decide (aniosDesdeSentencia.valor ≤ plazoPruebaColusionAniosArt347.valor)

/-- Art. 348 CC: inoponibilidad de prescripción o sentencia ajena frente al verdadero padre/madre o verdadero hijo. -/
def puedeOponersePrescripcionOSentenciaAjenaArt348 (_verdaderoProgenitorOHijo : Bool) : Bool :=
  false

/-- Art. 349 CC: titulares de derecho legal de alimentos salvo exclusión por ley expresa. -/
def tieneDerechoAlimentosArt349
    (_cat : CategoriaAlimentarioArt349) (leyExpresaLoNiega : Bool) : Bool :=
  !leyExpresaLoNiega

/-- Art. 351 CC: división en congruos y necesarios; inclusión de enseñanza primaria al alimentario menor de 18 años. -/
def edadLimiteEnsenanzaPrimariaAniosArt351 : Anios := ⟨18⟩

def incluyeEnsenanzaPrimariaArt351 (_clase : ClaseAlimentosArt351) (edadAlimentario : Anios) : Bool :=
  decide (edadAlimentario.valor < edadLimiteEnsenanzaPrimariaAniosArt351.valor)

/-- Art. 352 CC: congruos a numerales 1–4 y 7; reducción a necesarios por injuria no calumniosa grave; cesación por calumniosa. -/
def regimenAlimentosPorInjuriaArt352
    (cat : CategoriaAlimentarioArt349) (injuriaCalumniosa injuriaNoCalumniosaGrave : Bool) :
    Option ClaseAlimentosArt351 :=
  if injuriaCalumniosa then none
  else if injuriaNoCalumniosaGrave then some .necesarios
  else
    match cat with
    | .conyuge | .hijos | .descendientes | .padres | .donanteCuantioso => some .congruos
    | .ascendientes | .hermanos => some .necesarios

/-- Art. 353 CC: los incapaces de ejercer el derecho de propiedad son hábiles para recibir alimentos. -/
def incapazPropiedadPuedeRecibirAlimentosArt353 (_incapazPropiedad : Bool) : Bool :=
  true

/-- Art. 354 CC: orden de prelación cuando quien pide alimentos reúne varios títulos del Art. 349. -/
def ordenPrelacionTituloAlimentarioArt354
    (cat : CategoriaAlimentarioArt349) : OrdenPrelacionAlimentosArt354 :=
  match cat with
  | .conyuge | .donanteCuantioso => .primero
  | .padres | .ascendientes => .segundo
  | .hijos | .descendientes => .tercero
  | .hermanos => .cuarto

/-- Art. 355 CC: restitución de alimentos provisionales tras sentencia absolutoria salvo buena fe con fundamento razonable. -/
def procedeRestitucionAlimentosProvisionalesArt355
    (sentenciaAbsolutoria buenaFeConFundamentoRazonable : Bool) : Bool :=
  sentenciaAbsolutoria && !buenaFeConFundamentoRazonable

/-- Art. 356 CC: responsabilidad solidaria por restitución e indemnización en caso de dolo para obtener alimentos. -/
def responsabilidadSolidariaDoloAlimentosArt356 (participoEnDolo : Bool) : Bool :=
  participoEnDolo

/-- Art. 358 CC: subsidiariedad cuantitativa: alimentos se deben solo en lo que falte a medios propios de subsistencia. -/
def montoComplementarioAlimentosArt358 (necesidadTotal mediosPropios : CentavosUSD) : CentavosUSD :=
  ⟨necesidadTotal.valor - mediosPropios.valor⟩

/-- Art. 359 CC: devengamiento desde primera demanda por mesadas anticipadas sin restitución por fallecimiento. -/
def restituibleMesadaAnticipadaPorMuerteArt359 (_fallecioAlimentario : Bool) : Bool :=
  false

/-- Art. 360 CC: cesación de alimentos necesarios al varón al cumplir 18 años salvo impedimento físico o mental (y reviviscencia). -/
def edadLimiteAlimentosNecesariosVaronAniosArt360 : Anios := ⟨18⟩

def alimentosNecesariosVaronVigentesArt360
    (edad : Anios) (tieneImpedimentoCorporalOMental : Bool) : Bool :=
  decide (edad.valor < edadLimiteAlimentosNecesariosVaronAniosArt360.valor) ||
  tieneImpedimentoCorporalOMental

/-- Art. 361 CC: posibilidad de consignar capital cuyos intereses cubran la pensión, restituible al cesar la obligación. -/
def modalidadConsignacionCapitalAlimentosArt361 (capitalConsignadoEnEntidadAnaloga : Bool) : Bool :=
  capitalConsignadoEnEntidadAnaloga

/-- Art. 362 CC: prohibición de transmitir por muerte, vender, ceder o renunciar el derecho futuro de pedir alimentos. -/
def derechoPedirAlimentosEsNegociableArt362 (_derechoFuturo : Bool) : Bool :=
  false

/-- Art. 363 CC: prohibición de oponer compensación al demandante de alimentos. -/
def compensacionAlimentosPermitidaArt363 (_deudaDelAlimentario : Bool) : Bool :=
  false

/-- Art. 364 CC: libre disponibilidad (renuncia, compensación, transmisión, cesión) respecto de pensiones atrasadas. -/
def pensionesAtrasadasDisponiblesArt364 (sonPensionesAtrasadas noPrescritas : Bool) : Bool :=
  sonPensionesAtrasadas && noPrescritas

/-- Art. 365 CC: inaplicabilidad del Título XVI a asignaciones alimenticias voluntarias dentro de libre disposición. -/
def rigeTituloXVIEnAsignacionVoluntariaArt365 (_asignacionVoluntariaDentroLibreDisp : Bool) : Bool :=
  false

/-- Art. 366 CC: imputación a libre disposición de asignaciones sin derecho legal o del exceso sobre cuantía legal. -/
def excesoImputableALibreDisposicionArt366 (montoAsignado cuantiaLegal : CentavosUSD) : CentavosUSD :=
  ⟨montoAsignado.valor - cuantiaLegal.valor⟩

/-- Art. 369 CC: extensión de la tutela y curaduría general tanto a la persona como a los bienes del pupilo. -/
def guardaCubrePersonaYBienesArt369 (cargo : CargoGuardaArt367) : Bool :=
  match cargo with
  | .tutela | .curaduriaGeneral => true
  | .curaduriaBienes | .curaduriaAdjunta | .curaduriaEspecial => false

/-- Art. 370 CC: sujeción de los menores a tutela. -/
def sujetoATutelaArt370 (esMenorNoBajoPatriaPotestad : Bool) : Bool :=
  esMenorNoBajoPatriaPotestad

/-- Art. 371 CC: sujeción de los interdictos a curaduría general. -/
def sujetoACuraduriaGeneralArt371 (esInterdicto : Bool) : Bool :=
  esInterdicto

/-- Art. 376 CC: pluralidad o unidad de guardas según indivisión o división de patrimonios. -/
def numeroGuardasPorPatrimoniosArt376
    (patrimoniosDivididos cantidadPatrimonios : Nat) : Nat :=
  if patrimoniosDivididos == 0 then 1 else cantidadPatrimonios

/-- Art. 377 CC: prohibición de guardador bajo patria potestad salvo suspensión judicial; procedencia de curador adjunto. -/
def puedeNombrarseGuardadorConPatriaPotestadArt377
    (patriaPotestadSuspensa soloCuradorAdjuntoPorPrivacionAdmin : Bool) : Bool :=
  patriaPotestadSuspensa || soloCuradorAdjuntoPorPrivacionAdmin

/-- Art. 378 CC: prohibición de dar segundo tutor o curador a quien ya lo tiene, salvo curador adjunto legal. -/
def puedeNombrarseSegundoGuardadorArt378 (esCuradorAdjuntoEnCasoLegal : Bool) : Bool :=
  esCuradorAdjuntoEnCasoLegal

/-- Art. 379 CC: agregación de curador por excesiva complicación de negocios, oyendo previamente a parientes. -/
def procedeAgregarCuradorPorComplicacionArt379
    (pidioGuardadorExcesivaComplicacion oyoParientes : Bool) : Bool :=
  pidioGuardadorExcesivaComplicacion && oyoParientes

/-- Art. 380 CC: administración separada de donación/herencia/legado por persona designada salvo conveniencia de repudiar. -/
def aceptaDesignacionAdministracionEspecialArt380
    (convieneMasRepudiar designadoEsIdoneo : Bool) : Bool :=
  !convieneMasRepudiar && designadoEsIdoneo

/-- Art. 382 CC: nombramiento testamentario por padre/madre de tutor (sin patria potestad) o curador adjunto (con ella). -/
def tipoGuardaTestamentariaPermitidaArt382 (bajoPatriaPotestadAlEfecto : Bool) : CargoGuardaArt367 :=
  if bajoPatriaPotestadAlEfecto then .curaduriaAdjunta else .tutela

/-- Art. 383 CC: facultad de dar curador testamentario a menores o mayores interdictos fuera de patria potestad. -/
def puedeDarCuradorTestamentarioInterdictoArt383 (bajoPatriaPotestad : Bool) : Bool :=
  !bajoPatriaPotestad

/-- Art. 384 CC: facultad del padre de nombrar curador testamentario para derechos eventuales del nasciturus. -/
def puedeNombrarCuradorNasciturusArt384 (porTestamentoDelPadre hijoPorNacer : Bool) : Bool :=
  porTestamentoDelPadre && hijoPorNacer

/-- Art. 385 CC: privación de facultad testamentaria de nombrar guardador por Art. 311 o remoción por mala administración. -/
def conservaDerechoNombrarGuardadorArt385
    (privadoPatriaPotestadArt311 removidoPorMalaAdmin : Bool) : Bool :=
  !privadoPatriaPotestadArt311 && !removidoPorMalaAdmin

/-- Art. 386 CC: excepción para padres privados o terceros que donen/dejen bienes no debidos a legítima. -/
def nombramientoLimitadoABienesDonadosArt386
    (donaODejaBienesNoLegitima limitadoAEssosBienes : Bool) : Bool :=
  donaODejaBienesNoLegitima && limitadoAEssosBienes

/-- Art. 387 CC: nombramiento testamentario de varios guardadores simultáneos y facultad de dividir administración. -/
def pluralidadGuardadoresTestamentariosValidaArt387 (designadosPorTestamento : Bool) : Bool :=
  designadosPorTestamento

/-- Art. 388 CC: guarda conjunta durante indivisión de patrimonios y guarda independiente al dividirse, con cuidado personal separado. -/
def guardaEsConjuntaEnPatrimonioArt388 (patrimonioSigueIndiviso : Bool) : Bool :=
  patrimonioSigueIndiviso

/-- Art. 389 CC: facultad judicial de confiar o dividir funciones entre guardadores testamentarios si testador no dividió. -/
def juezPuedeDividirFuncionesArt389
    (testadorNoDividioFunciones oyoAParientes : Bool) : Bool :=
  testadorNoDividioFunciones && oyoAParientes

/-- Art. 390 CC: extensión de sustitución testamentaria de guardadores salvo limitación manifiesta. -/
def sustitucionGuardadorAplicaAlCasoArt390
    (existeSustitucionTestamentaria limitacionManifiestaAOtroCaso : Bool) : Bool :=
  existeSustitucionTestamentaria && !limitacionManifiestaAOtroCaso

/-- Art. 391 CC: admisibilidad de condición suspensiva, resolutoria y día cierto en guardas testamentarias. -/
def modalidadesGuardaTestamentariaValidasArt391
    (esTestamentaria : Bool) : Bool :=
  esTestamentaria

/-- Art. 392 CC: procedencia de guarda legítima por falta/expiración testamentaria, emancipación viviendo padres o suspensión. -/
def procedeGuardaLegitimaArt392
    (faltaOExpiraTestamentaria emancipadoViviendoPadres patriaPotestadSuspensa : Bool) : Bool :=
  faltaOExpiraTestamentaria || emancipadoViviendoPadres || patriaPotestadSuspensa

/-- Art. 393 CC: prelación de llamamiento a la guarda legítima (padre, madre, ascendientes, colaterales). -/
def ordenLlamamientoGuardaLegitimaArt393
    (padreDisponible madreDisponible ascendienteDisponible : Bool) :
    OrdenLlamamientoGuardaLegitimaArt393 :=
  if padreDisponible then .primeroPadre
  else if madreDisponible then .segundoMadre
  else if ascendienteDisponible then .terceroOtrosAscendientes
  else .cuartoColaterales

/-- Art. 394 CC: reemplazo del guardador legítimo cesante por otro guardador legítimo mientras dure el pupilaje. -/
def reemplazoGuardadorLegitimoArt394 (continuaPupilaje cesoGuardadorLegitimo : Bool) : Bool :=
  continuaPupilaje && cesoGuardadorLegitimo

/-- Art. 395 CC: procedencia subsidiaria de tutela o curaduría dativa a falta de otra guarda. -/
def procedeGuardaDativaArt395 (existeTestamentariaOLegitima : Bool) : Bool :=
  !existeTestamentariaOLegitima

/-- Art. 396 CC: nombramiento de tutor/curador interino por retardo o impedimento salvo otro guardador que supla. -/
def procedeGuardadorInterinoArt396
    (retardoOImpedimentoTemporal existeOtroGuardadorQueSupla : Bool) : Bool :=
  retardoOImpedimentoTemporal && !existeOtroGuardadorQueSupla

/-- Art. 397 CC: elección de dativo oyendo parientes y preferencia opcional por curador adjunto. -/
def eleccionGuardadorDativoValidaArt397 (oyoParientes : Bool) : Bool :=
  oyoParientes

/-- Art. 398 CC: exigencia de decreto de discernimiento, excepto curaduría para pleito o ad-litem. -/
def requiereDiscernimientoFormalArt398 (esCuraduriaAdLitem : Bool) : Bool :=
  !esCuraduriaAdLitem

/-- Art. 399 CC: necesidad de caución previa para discernir y de inventario solemne previo para administrar bienes. -/
def habilitadoParaAdministrarGuardaArt399
    (otorgoCaucionOExento obtuvoDiscernimiento realizoInventarioSolemne : Bool) : Bool :=
  otorgoCaucionOExento && obtuvoDiscernimiento && realizoInventarioSolemne

/-- Art. 400 CC: exención legal de fianza para las cuatro causales taxativas. -/
def exentoDeFianzaGuardadorArt400 (causal : CausalExencionFianzaArt400) : Bool :=
  match causal with
  | .obligadoAFianza => false
  | _ => true

/-- Art. 401 CC: admisibilidad de hipoteca, prenda comercial/agrícola/industrial u otra caución aceptada por juez. -/
def caucionSustitutivaValidaArt401 (esHipotecaOPrendaOCaucionSuficiente aceptadaPorJuez : Bool) : Bool :=
  esHipotecaOPrendaOCaucionSuficiente && aceptadaPorJuez

/-- Art. 402 CC: nulidad de actos previos al discernimiento salvo validación retroactiva de actos urgentes. -/
def actoAnteriorADiscernimientoValidoArt402
    (obtuvoDiscernimientoPosterior retardoHabriaPerjudicadoPupilo : Bool) : Bool :=
  obtuvoDiscernimientoPosterior && retardoHabriaPerjudicadoPupilo

/-- Art. 403 CC: plazo ordinario de 90 días desde discernimiento para inventariar (salvo ampliación judicial). -/
def plazoInventarioDiasArt403 : Dias := ⟨90⟩

def inventarioEnPlazoLegalArt403 (diasDesdeDiscernimiento : Dias) : Bool :=
  decide (diasDesdeDiscernimiento.valor ≤ plazoInventarioDiasArt403.valor)

/-- Art. 404 CC: nulidad de exención testamentaria de hacer inventario. -/
def exencionTestamentariaInventarioValidaArt404 (_dispuestaEnTestamento : Bool) : Bool :=
  false

/-- Art. 405 CC: apunte privado por bienes exiguos firmado por guardador y mínimo 3 parientes mayores o personas respetables. -/
def minFirmantesApuntePrivadoArt405 : Nat := 3

def apuntePrivadoSimpleValidoArt405
    (bienesExiguos oyoParientes firmadoPorGuardador : Bool) (numFirmantes : Nat) : Bool :=
  bienesExiguos && oyoParientes && firmadoPorGuardador &&
  decide (numFirmantes ≥ minFirmantesApuntePrivadoArt405)

/-- Art. 406 CC: formalización del inventario solemne ante Secretario y testigos conforme al COGEP. -/
def formalidadInventarioSolemneArt406 (anteSecretarioYTestigosCOGEP : Bool) : Bool :=
  anteSecretarioYTestigosCOGEP

/-- Art. 407 CC: relación completa en inventario exceptuando objetos sin valor o que deban destruirse con fin moral. -/
def inventarioContenidoCompletoArt407
    (incluyeRaicesMueblesTitulosCreditosYDeudas omitioSoloSinValorOFinesMorales : Bool) : Bool :=
  incluyeRaicesMueblesTitulosCreditosYDeudas && omitioSoloSinValorOFinesMorales

/-- Art. 408 CC: obligación de inventario solemne adicional por bienes descubiertos o sobrevenidos. -/
def requiereInventarioAdicionalArt408 (bienesNuevosODescubiertos : Bool) : Bool :=
  bienesNuevosODescubiertos

/-- Art. 409 CC: inclusión en inventario y extensión de responsabilidad a cosas ajenas halladas entre las del pupilo. -/
def inventarioIncluyeCosasAjenasArt409 (encontradasEntreBienesPupilo : Bool) : Bool :=
  encontradasEntreBienesPupilo

/-- Art. 410 CC: la mera aserción de pertenencia en el inventario no prueba verdadero dominio. -/
def inventarioPruebaDominioArt410 (_asercionEnInventario : Bool) : Bool :=
  false

/-- Art. 411 CC: inadmisibilidad de alegar error en inventario salvo imposibilidad inevitable o falta de conocimiento científico. -/
def admisibleExcepcionErrorInventarioArt411 (imposibleEvitarConCuidadoOCiencia : Bool) : Bool :=
  imposibleEvitarConCuidadoOCiencia

/-- Art. 412 CC: inadmisibilidad absoluta de alegar inclusión dolosa de cosas no entregadas realmente. -/
def admisibleAlegarInclusionFicticiaArt412 (_alegaFinProvechosoPupilo : Bool) : Bool :=
  false

/-- Art. 413 CC: interpretación de pasajes oscuros o dudosos del inventario a favor del pupilo salvo prueba en contrario. -/
def interpretaPasajeOscuroAFavorPupiloArt413 (existePruebaEnContrario : Bool) : Bool :=
  !existePruebaEnContrario

/-- Art. 414 CC: recepción por guardador sucesor mediante inventario anterior anotando diferencias con solemnidades. -/
def recepcionPorInventarioSucesorValidaArt414 (anotoDiferenciasConSolemnidades : Bool) : Bool :=
  anotoDiferenciasConSolemnidades

/-- Art. 415 CC: representación o autorización necesaria del guardador en actos que menoscaben derechos o impongan obligaciones. -/
def requiereRepresentacionOAutorizacionGuardadorArt415
    (menoscabaDerechosOImponeObligaciones : Bool) : Bool :=
  menoscabaDerechosOImponeObligaciones

/-- Art. 416 CC: responsabilidad del tutor o curador en conservación y administración hasta culpa leve inclusive. -/
def responsablePorCulpaLeveArt416 (incurrioEnCulpaLeve : Bool) : Bool :=
  incurrioEnCulpaLeve

/-- Art. 417 CC: actuación con consultor testamentario (facultativo vs obligatorio con autorización judicial en discordia). -/
def actuacionConConsultorValidaArt417
    (ordenExpresaProcederDeAcuerdo hayDiscordia tieneAutorizacionJuez : Bool) : Bool :=
  if !ordenExpresaProcederDeAcuerdo then true
  else if !hayDiscordia then true
  else tieneAutorizacionJuez

/-- Art. 418 CC: autorización judicial previa por utilidad o necesidad manifiesta para enajenar raíces, gravar o empeñar preciosos. -/
def enajenacionGravamenPupiloValidaArt418
    (previaDecisionJudicial utilidadONecesidadManifiestas : Bool) : Bool :=
  previaDecisionJudicial && utilidadONecesidadManifiestas

/-- Art. 419 CC: venta en pública subasta salvo excepción legal del COGEP. -/
def ventaRequiereSubastaPublicaArt419 (aplicaExcepcionCOGEP : Bool) : Bool :=
  !aplicaExcepcionCOGEP

/-- Art. 420 CC: exención de nueva autorización judicial en ejecución/embargo o gravamen impuesto en la transferencia al pupilo. -/
def requiereNuevaAutorizacionJudicialArt420
    (ordenEjecucionYEmbargoPrevia cargaImpuestaEnTransferencia : Bool) : Bool :=
  !(ordenEjecucionYEmbargoPrevia || cargaImpuestaEnTransferencia)

/-- Art. 421 CC: orden judicial para división de bienes proindiviso salvo decreto previo a petición de comunero o coheredero. -/
def divisionProindivisoAutorizadaArt421
    (tieneOrdenJudicialPrevia decretadaAPeticionComunero : Bool) : Bool :=
  tieneOrdenJudicialPrevia || decretadaAPeticionComunero

/-- Art. 422 CC: permiso judicial para repudiar herencia y obligación de aceptar con beneficio de inventario. -/
def aceptacionORepudiacionHerenciaValidaArt422
    (esRepudiacion tienePermisoJuezConConocimiento conBeneficioDeInventario : Bool) : Bool :=
  if esRepudiacion then tienePermisoJuezConConocimiento
  else conBeneficioDeInventario

/-- Art. 423 CC: autorización judicial para repudiar donación/legado y tasación previa si imponen gravámenes al aceptar. -/
def gestionDonacionOLegadoValidaArt423
    (esRepudiacion tieneAutorizacionJuez imponeGravamen tieneTasacionPrevia : Bool) : Bool :=
  if esRepudiacion then tieneAutorizacionJuez
  else (!imponeGravamen || tieneTasacionPrevia)

/-- Art. 424 CC: necesidad de nueva decisión judicial aprobatoria y confirmatoria para que surta efecto la división. -/
def divisionSurteEfectoArt424 (tieneAprobacionYConfirmacionJudicial : Bool) : Bool :=
  tieneAprobacionYConfirmacionJudicial

/-- Art. 425 CC: decisión judicial previa y aprobación posterior para transacciones >1000 USD o sobre bienes raíces. -/
def umbralTransaccionPupiloUSDArt425 : DolaresUSD := ⟨1000⟩

def transaccionOCompromisoValidoArt425
    (avaluoUSD : DolaresUSD) (sobreBienesRaices decisionPrevia aprobacionJudicial : Bool) : Bool :=
  if sobreBienesRaices || avaluoUSD.valor > umbralTransaccionPupiloUSDArt425.valor then
    decisionPrevia && aprobacionJudicial
  else
    true

/-- Art. 426 CC: prohibición de desviar dinero destinado a adquirir raíces salvo autorización judicial. -/
def cambioDestinoDineroRaicesPermitidoArt426 (autorizacionJudicialConConocimiento : Bool) : Bool :=
  autorizacionJudicialConConocimiento

/-- Art. 427 CC: prohibición absoluta de donar raíces; muebles/dinero por causa grave proporcionada o gastos menores. -/
def donacionBienesPupiloPermitidaArt427
    (esBienRaiz esGastoPocoValorCaridadORecreacion autorizacionCausaGraveYProporcionada : Bool) : Bool :=
  if esBienRaiz then false
  else if esGastoPocoValorCaridadORecreacion then true
  else autorizacionCausaGraveYProporcionada

/-- Art. 428 CC: sujeción de la remisión gratuita de un derecho a las reglas de la donación. -/
def remisionGratuitaPermitidaArt428 (cumpleReglasDonacionArt427 : Bool) : Bool :=
  cumpleReglasDonacionArt427

/-- Art. 429 CC: fianza del pupilo permitida solo con previa decisión judicial, causa urgente/grave y a favor de familia nuclear. -/
def fianzaDelPupiloPermitidaArt429
    (previaDecisionJudicial favorConyugeAscendienteODescendiente causaUrgenteYGrave : Bool) : Bool :=
  previaDecisionJudicial && favorConyugeAscendienteODescendiente && causaUrgenteYGrave

/-- Art. 430 CC: liberación del deudor del pupilo mediante pago al tutor o curador. -/
def pagoAGuardadorLiberaDeudorArt430 (pagoAlTutorOCurador : Bool) : Bool :=
  pagoAlTutorOCurador

/-- Art. 431 CC: obligación de colocar dinero ocioso al interés corriente con seguridades o en compra de raíces. -/
def gestionDineroOciosoValidaArt431 (prestadoConSeguridadesInteresCorriente invertidoEnRaices : Bool) : Bool :=
  prestadoConSeguridadesInteresCorriente || invertidoEnRaices

/-- Art. 432 CC: límites de arrendamiento por guardador: rústicos ≤8 años, urbanos ≤5 años y nunca más allá de los 18 años del pupilo. -/
def maxAniosArriendoRusticoArt432 : Anios := ⟨8⟩
def maxAniosArriendoUrbanoArt432 : Anios := ⟨5⟩
def edadLimiteArriendoPupiloAniosArt432 : Anios := ⟨18⟩

def arriendoPredioPupiloEnLimiteArt432
    (esRustico : Bool) (duracionAnios edadPupilo : Anios) : Bool :=
  let topeTipo := if esRustico then maxAniosArriendoRusticoArt432.valor else maxAniosArriendoUrbanoArt432.valor
  decide (duracionAnios.valor ≤ topeTipo) &&
  decide (edadPupilo.valor + duracionAnios.valor ≤ edadLimiteArriendoPupiloAniosArt432.valor)

/-- Art. 433 CC: deber de cobrar créditos exigibles de inmediato y perseguir a los deudores. -/
def cumpleDeberCobroCreditosArt433 (creditoExigible gestionoCobroInmediato : Bool) : Bool :=
  !creditoExigible || gestionoCobroInmediato

/-- Art. 434 CC: deber especial del guardador de interrumpir prescripciones que corran contra el pupilo. -/
def cumpleDeberInterrumpirPrescripcionArt434 (prescripcionCorriendo interrumpioPrescripcion : Bool) : Bool :=
  !prescripcionCorriendo || interrumpioPrescripcion

/-- Art. 435 CC: autorización o entrega por otros guardadores o juez para reembolsos y especies debidas al guardador. -/
def reembolsoYEntregaAGuardadorValidoArt435 (autorizadoPorOtrosGuardadoresOJuez : Bool) : Bool :=
  autorizadoPorOtrosGuardadoresOJuez

/-- Art. 436 CC: expresión de representación en escritura, reputándose en nombre del pupilo si se omite solo cuando le es útil. -/
def actoSeReputaEnRepresentacionPupiloArt436 (expresoRepresentacion esUtilAlPupilo : Bool) : Bool :=
  expresoRepresentacion || esUtilAlPupilo

/-- Art. 437 CC: conflicto de interés hasta 4° grado inclusive requiere autorización; prohibición absoluta de comprar/arrendar raíces. -/
def gradoMaximoConflictoInteresArt437 : Nat := 4

def actoConPosibleConflictoValidoArt437
    (esCompraOArriendoRaizPorProhibidos : Bool) (gradoParentesco : Nat)
    (esSocioComercio tieneAutorizacionNoImplicadosOJuez : Bool) : Bool :=
  if esCompraOArriendoRaizPorProhibidos then false
  else if esSocioComercio || (gradoParentesco ≥ 1 && gradoParentesco ≤ gradoMaximoConflictoInteresArt437) then
    tieneAutorizacionNoImplicadosOJuez
  else
    true

/-- Art. 438 CC: actuación de consuno de guardadores generales salvo división administrativa o mandato formal; discordia decide juez. -/
def autorizacionVariosGuardadoresValidaArt438
    (todosAutorizanDeConsuno materiaDivididaACargoDeUno mandatoEnForma decisionJudicialDiscordia : Bool) : Bool :=
  todosAutorizanDeConsuno || materiaDivididaACargoDeUno || mandatoEnForma || decisionJudicialDiscordia

/-- Art. 439 CC: derecho del guardador al abono de gastos y tasación judicial ante reclamación legítima. -/
def procedeAbonoGastosGuardadorArt439 (gastosEnEjercicioDelCargo : Bool) : Bool :=
  gastosEnEjercicioDelCargo

/-- Art. 440 CC: obligación irrenunciable de rendir cuenta fiel documentada, restituir bienes y pagar saldo (nula exoneración testamentaria). -/
def exoneracionCuentaTestamentariaNulaArt440 (_exoneradoEnTestamento : Bool) : Bool :=
  true

/-- Art. 441 CC: exhibición de cuentas o existencias de oficio por juez o a petición con causa grave de legitimado. -/
def solicitudExhibicionCuentasProcedeArt441
    (deOficioPorJuez peticionLegitimadoConCausaGrave : Bool) : Bool :=
  deOficioPorJuez || peticionLegitimadoConCausaGrave

/-- Art. 442 CC: entrega pronta al expirar el cargo y deber de ejecutar actos intermedios urgentes para evitar perjuicio. -/
def actuacionTransitoriaPostExpiracionValidaArt442
    (entregoPronto ejecutoActosUrgentesParaEvitarPerjuicio : Bool) : Bool :=
  entregoPronto && ejecutoActosUrgentesParaEvitarPerjuicio

/-- Art. 443 CC: cuenta única cuando varios guardadores administran de consuno o cuenta por cada administración dividida. -/
def numeroCuentasAExpiracionArt443 (administracionDividida numAdministracionesSeparadas : Nat) : Nat :=
  if administracionDividida == 0 then 1 else numAdministracionesSeparadas

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque04 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-334", categoria := .regla_determinista, resumen := "Presunción de autenticidad y pureza de documentos del estado civil en forma debida.", funcionesAsociadas := ["presuncionAutenticidadActaArt334"] }
  , { unidadId := "art-335", categoria := .regla_derrotable, resumen := "Rechazo de actas del estado civil mediante prueba de no identidad personal.", funcionesAsociadas := ["documentoEstadoCivilEficazArt335"] }
  , { unidadId := "art-336", categoria := .regla_derrotable, resumen := "Impugnación de veracidad de las declaraciones contenidas en actas de estado civil.", funcionesAsociadas := ["declaracionEnActaImpugnableArt336"] }
  , { unidadId := "art-337", categoria := .regla_mixta, resumen := "Prueba supletoria de estado civil y exigencia de prueba COGEP en demandas del hijo.", funcionesAsociadas := ["pruebaSupletoriaEstadoCivilValidaArt337"] }
  , { unidadId := "art-338", categoria := .definicion, resumen := "Definición de la posesión notoria del estado de matrimonio.", funcionesAsociadas := ["PosesionNotoriaMatrimonioArt338"] }
  , { unidadId := "art-339", categoria := .definicion, resumen := "Definición de la posesión notoria del estado de hijo.", funcionesAsociadas := ["PosesionNotoriaHijoArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Requisito de diez años continuos para admitir la posesión notoria como prueba.", funcionesAsociadas := ["aniosMinimosPosesionNotoriaArt340", "posesionNotoriaCumpleDuracionArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Prueba de posesión notoria por testimonios fidedignos irrefragables.", funcionesAsociadas := ["pruebaPosesionNotoriaSuficienteArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Determinación judicial de edad media entre mayor y menor compatibles oyendo facultativos.", funcionesAsociadas := ["divisorEdadMediaArt342", "edadMediaCalificadaArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Eficacia erga omnes del fallo sobre calidad de hijo o maternidad impugnada.", funcionesAsociadas := ["falloFiliacionErgaOmnesArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Requisitos copulativos para efecto erga omnes: cosa juzgada, legítimo contradictor y sin colusión.", funcionesAsociadas := ["requisitosEfectoErgaOmnesArt344"] }
  , { unidadId := "art-345", categoria := .definicion, resumen := "Definición de legítimo contradictor en paternidad y maternidad y reemplazo por herederos.", funcionesAsociadas := ["esLegitimoContradictorArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Representación de herederos del contradictor fallecido y extensión de efectos del fallo.", funcionesAsociadas := ["falloAfectaDemasHerederosArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Plazo de caducidad de 5 años desde la sentencia para probar colusión.", funcionesAsociadas := ["plazoPruebaColusionAniosArt347", "pruebaColusionEnPlazoArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Imprescriptibilidad e inoponibilidad de sentencia ajena frente a verdadero padre o hijo.", funcionesAsociadas := ["puedeOponersePrescripcionOSentenciaAjenaArt348"] }
  , { unidadId := "art-349", categoria := .regla_derrotable, resumen := "Enumeración de titulares del derecho de alimentos salvo exclusión legal expresa.", funcionesAsociadas := ["CategoriaAlimentarioArt349", "tieneDerechoAlimentosArt349"] }
  , { unidadId := "art-350", categoria := .no_operativa, resumen := "Cláusula introductoria de sujeción a reglas generales sin perjuicio de normas especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-351", categoria := .definicion, resumen := "División de alimentos en congruos y necesarios e inclusión de enseñanza primaria hasta 18 años.", funcionesAsociadas := ["ClaseAlimentosArt351", "edadLimiteEnsenanzaPrimariaAniosArt351", "incluyeEnsenanzaPrimariaArt351"] }
  , { unidadId := "art-352", categoria := .regla_derrotable, resumen := "Régimen de alimentos congruos y reducción o cesación por injuria grave o calumniosa.", funcionesAsociadas := ["regimenAlimentosPorInjuriaArt352"] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Capacidad para recibir alimentos de quienes son incapaces de ejercer propiedad.", funcionesAsociadas := ["incapazPropiedadPuedeRecibirAlimentosArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Orden de prelación entre múltiples títulos alimentarios concurrentes.", funcionesAsociadas := ["OrdenPrelacionAlimentosArt354", "ordenPrelacionTituloAlimentarioArt354"] }
  , { unidadId := "art-355", categoria := .regla_derrotable, resumen := "Alimentos provisionales y obligación de restitución salvo buena fe con fundamento razonable.", funcionesAsociadas := ["procedeRestitucionAlimentosProvisionalesArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Responsabilidad solidaria por restitución e indemnización en caso de dolo.", funcionesAsociadas := ["responsabilidadSolidariaDoloAlimentosArt356"] }
  , { unidadId := "art-357", categoria := .estandar_abierto { unidadId := "art-357", conceptoIndeterminado := "Facultades del deudor y sus circunstancias domésticas en la tasación de alimentos", motivoAbstencion := "Estándar valorativo judicial sin fórmula aritmética cerrada en el Código Civil.", autoridadInterprete := "Juez de Familia, Mujer, Niñez y Adolescencia" }, resumen := "Estándar abierto para tasación judicial según facultades del deudor y circunstancias domésticas.", funcionesAsociadas := [] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Cálculo complementario de alimentos según déficit de medios propios de subsistencia.", funcionesAsociadas := ["montoComplementarioAlimentosArt358"] }
  , { unidadId := "art-359", categoria := .regla_determinista, resumen := "Devengamiento por mesadas anticipadas desde primera demanda sin restitución por fallecimiento.", funcionesAsociadas := ["restituibleMesadaAnticipadaPorMuerteArt359"] }
  , { unidadId := "art-360", categoria := .regla_derrotable, resumen := "Carácter vitalicio de alimentos legales y límite de 18 años para necesarios del varón salvo impedimento.", funcionesAsociadas := ["edadLimiteAlimentosNecesariosVaronAniosArt360", "alimentosNecesariosVaronVigentesArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Regulación judicial de forma/cuantía y opción de consignación de capital cuyos intereses cubran pensión.", funcionesAsociadas := ["modalidadConsignacionCapitalAlimentosArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Intransmisibilidad, inalienabilidad e irrenunciabilidad del derecho futuro de pedir alimentos.", funcionesAsociadas := ["derechoPedirAlimentosEsNegociableArt362"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Prohibición de oponer compensación al acreedor de alimentos.", funcionesAsociadas := ["compensacionAlimentosPermitidaArt363"] }
  , { unidadId := "art-364", categoria := .regla_derrotable, resumen := "Posibilidad de renunciar, compensar, transmitir o ceder pensiones alimenticias atrasadas.", funcionesAsociadas := ["pensionesAtrasadasDisponiblesArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Inaplicabilidad del régimen legal forzoso a asignaciones alimenticias voluntarias.", funcionesAsociadas := ["rigeTituloXVIEnAsignacionVoluntariaArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Imputación a porción de libre disposición de asignaciones sin derecho o del exceso sobre cuantía legal.", funcionesAsociadas := ["excesoImputableALibreDisposicionArt366"] }
  , { unidadId := "art-367", categoria := .definicion, resumen := "Definición de tutelas, curadurías y guardadores.", funcionesAsociadas := ["CargoGuardaArt367"] }
  , { unidadId := "art-368", categoria := .no_operativa, resumen := "Cláusula general de sujeción a modificaciones y excepciones de títulos especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-369", categoria := .regla_determinista, resumen := "Extensión de tutela y curaduría general tanto a la persona como a los bienes del pupilo.", funcionesAsociadas := ["guardaCubrePersonaYBienesArt369"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Sujeción de los menores a tutela.", funcionesAsociadas := ["sujetoATutelaArt370"] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Sujeción de los interdictos a curaduría general.", funcionesAsociadas := ["sujetoACuraduriaGeneralArt371"] }
  , { unidadId := "art-372", categoria := .definicion, resumen := "Definición de curadores de bienes del ausente, herencia yacente y nasciturus.", funcionesAsociadas := ["SupuestoCuradorBienesArt372"] }
  , { unidadId := "art-373", categoria := .definicion, resumen := "Definición de curadores adjuntos para administración separada.", funcionesAsociadas := ["CargoGuardaArt367"] }
  , { unidadId := "art-374", categoria := .definicion, resumen := "Definición de curador especial para un negocio particular.", funcionesAsociadas := ["CargoGuardaArt367"] }
  , { unidadId := "art-375", categoria := .definicion, resumen := "Definición legal de pupilos como sujetos bajo tutela o curaduría.", funcionesAsociadas := ["CargoGuardaArt367"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Unidad o pluralidad de guardas según indivisión o división de patrimonios.", funcionesAsociadas := ["numeroGuardasPorPatrimoniosArt376"] }
  , { unidadId := "art-377", categoria := .regla_derrotable, resumen := "Prohibición de guardador bajo patria potestad salvo suspensión o curaduría adjunta.", funcionesAsociadas := ["puedeNombrarseGuardadorConPatriaPotestadArt377"] }
  , { unidadId := "art-378", categoria := .regla_derrotable, resumen := "Prohibición de duplicar tutor o curador salvo curador adjunto legal.", funcionesAsociadas := ["puedeNombrarseSegundoGuardadorArt378"] }
  , { unidadId := "art-379", categoria := .regla_determinista, resumen := "Agregación judicial de curador por excesiva complicación oyendo a parientes.", funcionesAsociadas := ["procedeAgregarCuradorPorComplicacionArt379"] }
  , { unidadId := "art-380", categoria := .regla_derrotable, resumen := "Administración separada de donación/herencia/legado salvo conveniencia de repudiar.", funcionesAsociadas := ["aceptaDesignacionAdministracionEspecialArt380"] }
  , { unidadId := "art-381", categoria := .definicion, resumen := "Clasificación de guardas en testamentarias, legítimas y dativas.", funcionesAsociadas := ["OrigenGuardaArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Nombramiento testamentario de tutor o curador adjunto por padre o madre.", funcionesAsociadas := ["tipoGuardaTestamentariaPermitidaArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Facultad de nombrar curador testamentario a menores o mayores interdictos sin patria potestad.", funcionesAsociadas := ["puedeDarCuradorTestamentarioInterdictoArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Facultad del padre de nombrar curador testamentario al hijo por nacer.", funcionesAsociadas := ["puedeNombrarCuradorNasciturusArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Pérdida del derecho a nombrar guardador testamentario por Art. 311 o remoción.", funcionesAsociadas := ["conservaDerechoNombrarGuardadorArt385"] }
  , { unidadId := "art-386", categoria := .regla_derrotable, resumen := "Nombramiento limitado a bienes donados o legados fuera de legítima.", funcionesAsociadas := ["nombramientoLimitadoABienesDonadosArt386"] }
  , { unidadId := "art-387", categoria := .regla_determinista, resumen := "Nombramiento testamentario de dos o más guardadores y división de administración.", funcionesAsociadas := ["pluralidadGuardadoresTestamentariosValidaArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Ejercicio conjunto durante indivisión e independiente tras división con cuidado separado.", funcionesAsociadas := ["guardaEsConjuntaEnPatrimonioArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Facultad judicial para asignar o dividir funciones cuando el testador no las dividió.", funcionesAsociadas := ["juezPuedeDividirFuncionesArt389"] }
  , { unidadId := "art-390", categoria := .regla_derrotable, resumen := "Sustitución o sucesión testamentaria entre guardadores salvo limitación expresa.", funcionesAsociadas := ["sustitucionGuardadorAplicaAlCasoArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Admisibilidad de condiciones suspensivas/resolutorias y día cierto en guardas testamentarias.", funcionesAsociadas := ["modalidadesGuardaTestamentariaValidasArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Procedencia de guarda legítima ante falta de testamentaria, emancipación o suspensión.", funcionesAsociadas := ["procedeGuardaLegitimaArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Orden de llamamiento a la guarda legítima entre padre, madre, ascendientes y colaterales.", funcionesAsociadas := ["OrdenLlamamientoGuardaLegitimaArt393", "ordenLlamamientoGuardaLegitimaArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Reemplazo por otro guardador legítimo cuando cesa el anterior durante el pupilaje.", funcionesAsociadas := ["reemplazoGuardadorLegitimoArt394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Procedencia supletoria de la tutela o curaduría dativa a falta de otra.", funcionesAsociadas := ["procedeGuardaDativaArt395"] }
  , { unidadId := "art-396", categoria := .regla_derrotable, resumen := "Designación de guardador interino por retardo o impedimento salvo otro guardador suplente.", funcionesAsociadas := ["procedeGuardadorInterinoArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Elección del dativo oyendo parientes y preferencia al curador adjunto.", funcionesAsociadas := ["eleccionGuardadorDativoValidaArt397"] }
  , { unidadId := "art-398", categoria := .regla_derrotable, resumen := "Requisito de discernimiento judicial de toda guarda excepto curaduría ad-litem.", funcionesAsociadas := ["requiereDiscernimientoFormalArt398"] }
  , { unidadId := "art-399", categoria := .regla_determinista, resumen := "Previa caución para discernir e inventario solemne previo para administrar bienes.", funcionesAsociadas := ["habilitadoParaAdministrarGuardaArt399"] }
  , { unidadId := "art-400", categoria := .regla_derrotable, resumen := "Obligación general de fianza y cuatro excepciones legales.", funcionesAsociadas := ["CausalExencionFianzaArt400", "exentoDeFianzaGuardadorArt400"] }
  , { unidadId := "art-401", categoria := .regla_determinista, resumen := "Caución sustitutiva mediante hipoteca, prenda u otra garantía aceptada por juez.", funcionesAsociadas := ["caucionSustitutivaValidaArt401"] }
  , { unidadId := "art-402", categoria := .regla_derrotable, resumen := "Nulidad de actos anteriores al discernimiento y convalidación por urgencia.", funcionesAsociadas := ["actoAnteriorADiscernimientoValidoArt402"] }
  , { unidadId := "art-403", categoria := .regla_derrotable, resumen := "Plazo de 90 días desde discernimiento para formar inventario y sanciones por negligencia.", funcionesAsociadas := ["plazoInventarioDiasArt403", "inventarioEnPlazoLegalArt403"] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Prohibición al testador de eximir al guardador de hacer inventario.", funcionesAsociadas := ["exencionTestamentariaInventarioValidaArt404"] }
  , { unidadId := "art-405", categoria := .regla_derrotable, resumen := "Sustitución por apunte privado firmado por guardador y 3 testigos cuando bienes son exiguos.", funcionesAsociadas := ["minFirmantesApuntePrivadoArt405", "apuntePrivadoSimpleValidoArt405"] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Celebración del inventario ante Secretario y testigos conforme al COGEP.", funcionesAsociadas := ["formalidadInventarioSolemneArt406"] }
  , { unidadId := "art-407", categoria := .regla_derrotable, resumen := "Contenido exhaustivo del inventario salvo objetos sin valor o que deban destruirse moralmente.", funcionesAsociadas := ["inventarioContenidoCompletoArt407"] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Inventario solemne adicional por bienes descubiertos o sobrevenidos con posterioridad.", funcionesAsociadas := ["requiereInventarioAdicionalArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Inclusión de cosas ajenas encontradas entre las del pupilo y extensión de responsabilidad.", funcionesAsociadas := ["inventarioIncluyeCosasAjenasArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Ineficacia probatoria de la mera aserción de pertenencia en el inventario respecto al dominio.", funcionesAsociadas := ["inventarioPruebaDominioArt410"] }
  , { unidadId := "art-411", categoria := .regla_derrotable, resumen := "Inadmisibilidad de alegar error en inventario salvo imposibilidad inevitable o científica.", funcionesAsociadas := ["admisibleExcepcionErrorInventarioArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Prohibición absoluta de alegar inclusión intencional de bienes no entregados.", funcionesAsociadas := ["admisibleAlegarInclusionFicticiaArt412"] }
  , { unidadId := "art-413", categoria := .regla_derrotable, resumen := "Interpretación de pasajes oscuros o dudosos del inventario a favor del pupilo.", funcionesAsociadas := ["interpretaPasajeOscuroAFavorPupiloArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Recepción de bienes por guardador sucesor mediante inventario anterior con anotación solemne.", funcionesAsociadas := ["recepcionPorInventarioSucesorValidaArt414"] }
  , { unidadId := "art-415", categoria := .regla_determinista, resumen := "Representación o autorización del pupilo en actos que menoscaben derechos o impongan obligaciones.", funcionesAsociadas := ["requiereRepresentacionOAutorizacionGuardadorArt415"] }
  , { unidadId := "art-416", categoria := .regla_determinista, resumen := "Deber de administración, conservación, reparación y cultivo con responsabilidad hasta culpa leve.", funcionesAsociadas := ["responsablePorCulpaLeveArt416"] }
  , { unidadId := "art-417", categoria := .regla_mixta, resumen := "Régimen del consultor testamentario facultativo u obligatorio y resolución judicial de discordias.", funcionesAsociadas := ["actuacionConConsultorValidaArt417"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Exigencia de decisión judicial previa por utilidad o necesidad manifiesta para enajenar o gravar.", funcionesAsociadas := ["enajenacionGravamenPupiloValidaArt418"] }
  , { unidadId := "art-419", categoria := .regla_derrotable, resumen := "Venta en pública subasta de bienes del pupilo salvo regla del COGEP.", funcionesAsociadas := ["ventaRequiereSubastaPublicaArt419"] }
  , { unidadId := "art-420", categoria := .regla_derrotable, resumen := "Excepciones a autorización judicial previa por ejecución/embargo o carga previa al pupilo.", funcionesAsociadas := ["requiereNuevaAutorizacionJudicialArt420"] }
  , { unidadId := "art-421", categoria := .regla_derrotable, resumen := "Autorización judicial para dividir bienes proindiviso salvo decreto a instancia de comunero.", funcionesAsociadas := ["divisionProindivisoAutorizadaArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Permiso judicial para repudiar herencia y aceptación obligatoria con beneficio de inventario.", funcionesAsociadas := ["aceptacionORepudiacionHerenciaValidaArt422"] }
  , { unidadId := "art-423", categoria := .regla_determinista, resumen := "Autorización judicial para repudiar donaciones/legados y tasación previa si llevan gravamen.", funcionesAsociadas := ["gestionDonacionOLegadoValidaArt423"] }
  , { unidadId := "art-424", categoria := .regla_determinista, resumen := "Aprobación judicial posterior necesaria para eficacia de división de herencia o raíces.", funcionesAsociadas := ["divisionSurteEfectoArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Decisión previa y aprobación judicial para transacciones >1000 USD o sobre raíces.", funcionesAsociadas := ["umbralTransaccionPupiloUSDArt425", "transaccionOCompromisoValidoArt425"] }
  , { unidadId := "art-426", categoria := .regla_derrotable, resumen := "Intangibilidad del destino de dinero para comprar raíces salvo autorización judicial.", funcionesAsociadas := ["cambioDestinoDineroRaicesPermitidoArt426"] }
  , { unidadId := "art-427", categoria := .regla_derrotable, resumen := "Prohibición de donar raíces del pupilo y condiciones estrictas para donaciones muebles.", funcionesAsociadas := ["donacionBienesPupiloPermitidaArt427"] }
  , { unidadId := "art-428", categoria := .regla_determinista, resumen := "Sujeción de la remisión gratuita de un derecho a las reglas de la donación.", funcionesAsociadas := ["remisionGratuitaPermitidaArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Restricción estricta de fianza del pupilo solo con decreto judicial, causa grave y familia nuclear.", funcionesAsociadas := ["fianzaDelPupiloPermitidaArt429"] }
  , { unidadId := "art-430", categoria := .regla_determinista, resumen := "Efecto liberatorio del pago efectuado por deudores del pupilo al guardador.", funcionesAsociadas := ["pagoAGuardadorLiberaDeudorArt430"] }
  , { unidadId := "art-431", categoria := .regla_determinista, resumen := "Obligación de invertir dinero ocioso al interés corriente con seguridades o en raíces.", funcionesAsociadas := ["gestionDineroOciosoValidaArt431"] }
  , { unidadId := "art-432", categoria := .regla_determinista, resumen := "Límites temporales de arriendo: 8 años rústico, 5 años urbano y hasta cumplir 18 años.", funcionesAsociadas := ["maxAniosArriendoRusticoArt432", "maxAniosArriendoUrbanoArt432", "edadLimiteArriendoPupiloAniosArt432", "arriendoPredioPupiloEnLimiteArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Deber de cobrar créditos exigibles de inmediato y perseguir a los deudores.", funcionesAsociadas := ["cumpleDeberCobroCreditosArt433"] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Deber especial de interrumpir prescripciones contra el pupilo.", funcionesAsociadas := ["cumpleDeberInterrumpirPrescripcionArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Autorización de otros guardadores o juez para reembolso de anticipos y entrega de especies.", funcionesAsociadas := ["reembolsoYEntregaAGuardadorValidoArt435"] }
  , { unidadId := "art-436", categoria := .regla_derrotable, resumen := "Expresión de representación en escritura y presunción condicional por utilidad al pupilo.", funcionesAsociadas := ["actoSeReputaEnRepresentacionPupiloArt436"] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Conflicto de intereses hasta 4° grado inclusive y prohibición absoluta de adquirir raíces del pupilo.", funcionesAsociadas := ["gradoMaximoConflictoInteresArt437", "actoConPosibleConflictoValidoArt437"] }
  , { unidadId := "art-438", categoria := .regla_mixta, resumen := "Actuación de consuno de guardadores generales, división, mandato y decisión judicial de discordias.", funcionesAsociadas := ["autorizacionVariosGuardadoresValidaArt438"] }
  , { unidadId := "art-439", categoria := .regla_determinista, resumen := "Derecho al abono de gastos del cargo y tasación judicial ante reclamación.", funcionesAsociadas := ["procedeAbonoGastosGuardadorArt439"] }
  , { unidadId := "art-440", categoria := .regla_determinista, resumen := "Obligación imperativa de rendir cuenta fiel documentada y nulidad de exoneración testamentaria.", funcionesAsociadas := ["exoneracionCuentaTestamentariaNulaArt440"] }
  , { unidadId := "art-441", categoria := .regla_determinista, resumen := "Exhibición de cuentas durante el cargo de oficio o por causa grave a petición legitimada.", funcionesAsociadas := ["solicitudExhibicionCuentasProcedeArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Entrega pronta de bienes al expirar el cargo y actos intermedios urgentes para evitar perjuicio.", funcionesAsociadas := ["actuacionTransitoriaPostExpiracionValidaArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Cuenta única en administración conjunta o cuentas separadas según administración dividida.", funcionesAsociadas := ["numeroCuentasAExpiracionArt443"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b4_derecho_futuro_alimentos_no_negociable_art362_363 :
    ∀ (b : Bool),
      derechoPedirAlimentosEsNegociableArt362 b = false ∧
      compensacionAlimentosPermitidaArt363 b = false := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_cc_b4_exencion_testamentaria_inventario_nula_art404 :
    ∀ (b : Bool), exencionTestamentariaInventarioValidaArt404 b = false := by
  intro b; rfl

theorem thm_cc_b4_prohibicion_absoluta_donar_raices_pupilo_art427 :
    ∀ (gastoMenor auth : Bool),
      donacionBienesPupiloPermitidaArt427 true gastoMenor auth = false := by
  intro g a; rfl

theorem thm_cc_b4_prohibicion_absoluta_adquirir_raices_pupilo_art437 :
    ∀ (grado : Nat) (socio auth : Bool),
      actoConPosibleConflictoValidoArt437 true grado socio auth = false := by
  intro g s a; rfl

theorem thm_cc_b4_posesion_notoria_exige_10_anios_art340 :
    ∀ (a : Anios), a.valor < 10 → posesionNotoriaCumpleDuracionArt340 a = false := by
  intro a ha
  unfold posesionNotoriaCumpleDuracionArt340 aniosMinimosPosesionNotoriaArt340
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b4_arriendo_rustico_sobre_8_anios_excede_art432 :
    ∀ (d edad : Anios), d.valor > 8 → arriendoPredioPupiloEnLimiteArt432 true d edad = false := by
  intro d edad hd
  unfold arriendoPredioPupiloEnLimiteArt432 maxAniosArriendoRusticoArt432
  have hf : decide (d.valor ≤ 8) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    presuncionAutenticidadActaArt334 true = true ∧
    presuncionAutenticidadActaArt334 false = false ∧
    documentoEstadoCivilEficazArt335 true false = true ∧
    documentoEstadoCivilEficazArt335 true true = false ∧
    declaracionEnActaImpugnableArt336 true = true ∧
    pruebaSupletoriaEstadoCivilValidaArt337 true false true = false ∧
    pruebaSupletoriaEstadoCivilValidaArt337 true true false = true ∧
    pruebaSupletoriaEstadoCivilValidaArt337 false false true = true ∧
    ({ tratoDomesticoYSocialComoConyuges := true, recibidaPorDeudosAmigosYVecindario := true } : PosesionNotoriaMatrimonioArt338).tratoDomesticoYSocialComoConyuges = true ∧
    ({ tratoYEducacionCompetenteComoHijo := true, presentadoYReputadoEnVecindario := true } : PosesionNotoriaHijoArt339).tratoYEducacionCompetenteComoHijo = true ∧
    posesionNotoriaCumpleDuracionArt340 ⟨9⟩ = false ∧
    posesionNotoriaCumpleDuracionArt340 ⟨10⟩ = true ∧
    posesionNotoriaCumpleDuracionArt340 ⟨11⟩ = true ∧
    pruebaPosesionNotoriaSuficienteArt341 true true = true ∧
    edadMediaCalificadaArt342 10 14 = 12 ∧
    falloFiliacionErgaOmnesArt343 true = true ∧
    requisitosEfectoErgaOmnesArt344 true true true = true ∧
    esLegitimoContradictorArt345 true false false = true ∧
    falloAfectaDemasHerederosArt346 true = true ∧
    pruebaColusionEnPlazoArt347 ⟨4⟩ = true ∧
    pruebaColusionEnPlazoArt347 ⟨5⟩ = true ∧
    pruebaColusionEnPlazoArt347 ⟨6⟩ = false ∧
    puedeOponersePrescripcionOSentenciaAjenaArt348 true = false ∧
    tieneDerechoAlimentosArt349 .conyuge false = true ∧
    tieneDerechoAlimentosArt349 .conyuge true = false ∧
    incluyeEnsenanzaPrimariaArt351 .congruos ⟨17⟩ = true ∧
    incluyeEnsenanzaPrimariaArt351 .congruos ⟨18⟩ = false ∧
    incluyeEnsenanzaPrimariaArt351 .congruos ⟨19⟩ = false ∧
    regimenAlimentosPorInjuriaArt352 .hijos false false = some .congruos ∧
    regimenAlimentosPorInjuriaArt352 .hijos false true = some .necesarios ∧
    regimenAlimentosPorInjuriaArt352 .hijos true false = none := by
  decide

example :
    incapazPropiedadPuedeRecibirAlimentosArt353 true = true ∧
    ordenPrelacionTituloAlimentarioArt354 .conyuge = .primero ∧
    ordenPrelacionTituloAlimentarioArt354 .padres = .segundo ∧
    ordenPrelacionTituloAlimentarioArt354 .hijos = .tercero ∧
    ordenPrelacionTituloAlimentarioArt354 .hermanos = .cuarto ∧
    procedeRestitucionAlimentosProvisionalesArt355 true false = true ∧
    procedeRestitucionAlimentosProvisionalesArt355 true true = false ∧
    responsabilidadSolidariaDoloAlimentosArt356 true = true ∧
    montoComplementarioAlimentosArt358 ⟨50000⟩ ⟨20000⟩ = ⟨30000⟩ ∧
    restituibleMesadaAnticipadaPorMuerteArt359 true = false ∧
    alimentosNecesariosVaronVigentesArt360 ⟨17⟩ false = true ∧
    alimentosNecesariosVaronVigentesArt360 ⟨18⟩ false = false ∧
    alimentosNecesariosVaronVigentesArt360 ⟨19⟩ false = false ∧
    alimentosNecesariosVaronVigentesArt360 ⟨18⟩ true = true ∧
    modalidadConsignacionCapitalAlimentosArt361 true = true ∧
    derechoPedirAlimentosEsNegociableArt362 true = false ∧
    compensacionAlimentosPermitidaArt363 true = false ∧
    pensionesAtrasadasDisponiblesArt364 true true = true ∧
    pensionesAtrasadasDisponiblesArt364 true false = false ∧
    rigeTituloXVIEnAsignacionVoluntariaArt365 true = false ∧
    excesoImputableALibreDisposicionArt366 ⟨80000⟩ ⟨50000⟩ = ⟨30000⟩ ∧
    guardaCubrePersonaYBienesArt369 .tutela = true ∧
    guardaCubrePersonaYBienesArt369 .curaduriaEspecial = false ∧
    sujetoATutelaArt370 true = true ∧
    sujetoACuraduriaGeneralArt371 true = true ∧
    (SupuestoCuradorBienesArt372.bienesDelAusente == SupuestoCuradorBienesArt372.herenciaYacente) = false ∧
    (OrigenGuardaArt381.testamentaria == OrigenGuardaArt381.dativa) = false ∧
    numeroGuardasPorPatrimoniosArt376 0 3 = 1 ∧
    numeroGuardasPorPatrimoniosArt376 1 3 = 3 ∧
    puedeNombrarseGuardadorConPatriaPotestadArt377 true false = true ∧
    puedeNombrarseSegundoGuardadorArt378 true = true ∧
    procedeAgregarCuradorPorComplicacionArt379 true true = true ∧
    aceptaDesignacionAdministracionEspecialArt380 false true = true := by
  decide

example :
    tipoGuardaTestamentariaPermitidaArt382 true = .curaduriaAdjunta ∧
    tipoGuardaTestamentariaPermitidaArt382 false = .tutela ∧
    puedeDarCuradorTestamentarioInterdictoArt383 false = true ∧
    puedeNombrarCuradorNasciturusArt384 true true = true ∧
    conservaDerechoNombrarGuardadorArt385 false false = true ∧
    conservaDerechoNombrarGuardadorArt385 true false = false ∧
    nombramientoLimitadoABienesDonadosArt386 true true = true ∧
    pluralidadGuardadoresTestamentariosValidaArt387 true = true ∧
    guardaEsConjuntaEnPatrimonioArt388 true = true ∧
    juezPuedeDividirFuncionesArt389 true true = true ∧
    sustitucionGuardadorAplicaAlCasoArt390 true false = true ∧
    modalidadesGuardaTestamentariaValidasArt391 true = true ∧
    procedeGuardaLegitimaArt392 true false false = true ∧
    ordenLlamamientoGuardaLegitimaArt393 true true true = .primeroPadre ∧
    ordenLlamamientoGuardaLegitimaArt393 false true true = .segundoMadre ∧
    ordenLlamamientoGuardaLegitimaArt393 false false true = .terceroOtrosAscendientes ∧
    ordenLlamamientoGuardaLegitimaArt393 false false false = .cuartoColaterales ∧
    reemplazoGuardadorLegitimoArt394 true true = true ∧
    procedeGuardaDativaArt395 false = true ∧
    procedeGuardadorInterinoArt396 true false = true ∧
    procedeGuardadorInterinoArt396 true true = false ∧
    eleccionGuardadorDativoValidaArt397 true = true ∧
    requiereDiscernimientoFormalArt398 false = true ∧
    requiereDiscernimientoFormalArt398 true = false ∧
    habilitadoParaAdministrarGuardaArt399 true true true = true ∧
    exentoDeFianzaGuardadorArt400 .conyugeAscendienteODescendiente = true ∧
    exentoDeFianzaGuardadorArt400 .obligadoAFianza = false ∧
    caucionSustitutivaValidaArt401 true true = true ∧
    actoAnteriorADiscernimientoValidoArt402 true true = true ∧
    inventarioEnPlazoLegalArt403 ⟨89⟩ = true ∧
    inventarioEnPlazoLegalArt403 ⟨90⟩ = true ∧
    inventarioEnPlazoLegalArt403 ⟨91⟩ = false ∧
    exencionTestamentariaInventarioValidaArt404 true = false := by
  decide

example :
    apuntePrivadoSimpleValidoArt405 true true true 2 = false ∧
    apuntePrivadoSimpleValidoArt405 true true true 3 = true ∧
    apuntePrivadoSimpleValidoArt405 true true true 4 = true ∧
    formalidadInventarioSolemneArt406 true = true ∧
    inventarioContenidoCompletoArt407 true true = true ∧
    requiereInventarioAdicionalArt408 true = true ∧
    inventarioIncluyeCosasAjenasArt409 true = true ∧
    inventarioPruebaDominioArt410 true = false ∧
    admisibleExcepcionErrorInventarioArt411 true = true ∧
    admisibleAlegarInclusionFicticiaArt412 true = false ∧
    interpretaPasajeOscuroAFavorPupiloArt413 false = true ∧
    recepcionPorInventarioSucesorValidaArt414 true = true ∧
    requiereRepresentacionOAutorizacionGuardadorArt415 true = true ∧
    responsablePorCulpaLeveArt416 true = true ∧
    actuacionConConsultorValidaArt417 false true false = true ∧
    actuacionConConsultorValidaArt417 true true false = false ∧
    actuacionConConsultorValidaArt417 true true true = true ∧
    enajenacionGravamenPupiloValidaArt418 true true = true ∧
    ventaRequiereSubastaPublicaArt419 false = true ∧
    requiereNuevaAutorizacionJudicialArt420 true false = false ∧
    requiereNuevaAutorizacionJudicialArt420 false false = true ∧
    divisionProindivisoAutorizadaArt421 false true = true ∧
    aceptacionORepudiacionHerenciaValidaArt422 false true true = true ∧
    aceptacionORepudiacionHerenciaValidaArt422 false true false = false ∧
    gestionDonacionOLegadoValidaArt423 false false true false = false ∧
    gestionDonacionOLegadoValidaArt423 false false true true = true ∧
    divisionSurteEfectoArt424 true = true := by
  decide

example :
    transaccionOCompromisoValidoArt425 ⟨999⟩ false false false = true ∧
    transaccionOCompromisoValidoArt425 ⟨1000⟩ false false false = true ∧
    transaccionOCompromisoValidoArt425 ⟨1001⟩ false false false = false ∧
    transaccionOCompromisoValidoArt425 ⟨1001⟩ false true true = true ∧
    transaccionOCompromisoValidoArt425 ⟨100⟩ true false false = false ∧
    cambioDestinoDineroRaicesPermitidoArt426 true = true ∧
    donacionBienesPupiloPermitidaArt427 true true true = false ∧
    donacionBienesPupiloPermitidaArt427 false true false = true ∧
    remisionGratuitaPermitidaArt428 true = true ∧
    fianzaDelPupiloPermitidaArt429 true true true = true ∧
    pagoAGuardadorLiberaDeudorArt430 true = true ∧
    gestionDineroOciosoValidaArt431 true false = true ∧
    arriendoPredioPupiloEnLimiteArt432 true ⟨7⟩ ⟨5⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 true ⟨8⟩ ⟨5⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 true ⟨9⟩ ⟨5⟩ = false ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨4⟩ ⟨5⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨5⟩ ⟨5⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨6⟩ ⟨5⟩ = false ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨3⟩ ⟨14⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨3⟩ ⟨15⟩ = true ∧
    arriendoPredioPupiloEnLimiteArt432 false ⟨3⟩ ⟨16⟩ = false ∧
    cumpleDeberCobroCreditosArt433 true true = true ∧
    cumpleDeberInterrumpirPrescripcionArt434 true true = true ∧
    reembolsoYEntregaAGuardadorValidoArt435 true = true ∧
    actoSeReputaEnRepresentacionPupiloArt436 false true = true ∧
    actoConPosibleConflictoValidoArt437 false 1 false false = false ∧
    actoConPosibleConflictoValidoArt437 false 4 false false = false ∧
    actoConPosibleConflictoValidoArt437 false 4 false true = true ∧
    actoConPosibleConflictoValidoArt437 false 5 false false = true ∧
    autorizacionVariosGuardadoresValidaArt438 false true false false = true ∧
    procedeAbonoGastosGuardadorArt439 true = true ∧
    exoneracionCuentaTestamentariaNulaArt440 true = true ∧
    solicitudExhibicionCuentasProcedeArt441 false true = true ∧
    actuacionTransitoriaPostExpiracionValidaArt442 true true = true ∧
    numeroCuentasAExpiracionArt443 0 3 = 1 ∧
    numeroCuentasAExpiracionArt443 1 3 = 3 := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque04
