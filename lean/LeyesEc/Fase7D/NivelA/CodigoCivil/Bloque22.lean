import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque22

Formalización granular de las 106 unidades del Bloque22 del **Código Civil** (`codigo-civil`, Arts. 2316–2424 y disposiciones finales):
- Título XXXVI: De la hipoteca, continuación y extinción (Arts. 2316–2336)
- Título XXXVII: De la anticresis (Arts. 2337–2347)
- Título XXXVIII: De la transacción (Arts. 2348–2366)
- Título XXXIX: De la prelación de créditos (Arts. 2367–2391)
- Título XL: De la prescripción (Arts. 2392–2424, excluidos Arts. 2407, 2410–2411, 2414–2415 ya formalizados en el módulo padre; Art. 2409 marcado `.no_operativa` por estado inconstitucional en el corpus)
- Disposición Transitoria Única (sin texto vigente) y Disposición Final Única

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque22

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque22"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2316", "art-2317", "art-2318", "art-2319", "art-2320", "art-2321", "art-2322", "art-2323"
  , "art-2324", "art-2325", "art-2326", "art-2327", "art-2328", "art-2329", "art-2330", "art-2331"
  , "art-2332", "art-2333", "art-2334", "art-2335", "art-2336", "art-2337", "art-2338", "art-2339"
  , "art-2340", "art-2341", "art-2342", "art-2343", "art-2344", "art-2345", "art-2346", "art-2347"
  , "art-2348", "art-2349", "art-2350", "art-2351", "art-2352", "art-2353", "art-2354", "art-2355"
  , "art-2356", "art-2357", "art-2358", "art-2359", "art-2360", "art-2361", "art-2362", "art-2363"
  , "art-2364", "art-2365", "art-2366", "art-2367", "art-2368", "art-2369", "art-2370", "art-2371"
  , "art-2372", "art-2373", "art-2374", "art-2375", "art-2376", "art-2377", "art-2378", "art-2379"
  , "art-2380", "art-2381", "art-2382", "art-2383", "art-2384", "art-2385", "art-2386", "art-2387"
  , "art-2388", "art-2389", "art-2390", "art-2391", "art-2392", "art-2393", "art-2394", "art-2395"
  , "art-2396", "art-2397", "art-2398", "art-2399", "art-2400", "art-2401", "art-2402", "art-2403"
  , "art-2404", "art-2405", "art-2406", "art-2408", "art-2409", "art-2412", "art-2413", "art-2416"
  , "art-2417", "art-2418", "art-2419", "art-2420", "art-2421", "art-2422", "art-2423", "art-2424"
  , "disposicion-transitoria-unica", "disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive BienObjetoHipotecaArt2320 where
  | bienRaizEnPropiedad
  | bienRaizEnUsufructo
  | nave
  | bienMuebleOrdinario
  deriving DecidableEq, Repr, BEq

inductive RemedioDeterioroFincaArt2329 where
  | mejoraHipotecaOCaucionEquivalente
  | pagoInmediatoDeudaLiquida
  | providenciasConservativas
  | sinRemedioNecesario
  deriving DecidableEq, Repr, BEq

structure RequisitosInscripcionHipotecaArt2334 where
  identificacionAcreedorYDeudor : Bool
  fechaYNaturalezaContratoYArchivo : Bool
  situacionYLinderosFinca : Bool
  cantidadDeterminadaOLimite : Bool
  fechaInscripcionYFirmaRegistrador : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionHipotecaArt2336 where
  | extincionObligacionPrincipal
  | resolucionDerechoOCondicionResolutoria
  | llegadaDiaTermino
  | cancelacionPorEscrituraAnotada
  deriving DecidableEq, Repr, BEq

structure ContratoAnticresisArt2337 where
  esCosaRaiz : Bool
  entregadaAlAcreedor : Bool
  paraPagoConFrutos : Bool
  deriving DecidableEq, Repr, BEq

inductive CausaPreferenciaCreditoArt2372 where
  | privilegio
  | hipoteca
  deriving DecidableEq, Repr, BEq

inductive ClaseCreditoArt2373 where
  | primeraClase
  | segundaClase
  | terceraClaseHipotecaria
  | cuartaClase
  | quintaClaseSinPreferencia
  deriving DecidableEq, Repr, BEq

inductive CausalPrimeraClaseArt2374 where
  | costasJudicialesInteresComun
  | expensasFuneralesDeudorDifunto
  | gastosUltimaEnfermedad
  | derechosEstadoPorPeculado
  | creditosLaboralesEmpleador
  | alimentosMenores
  | aportesYCreditosIESS
  | derechosEstadoLeyesEspecialesBNF
  | articulosSubsistenciaUltimosTresMeses
  deriving DecidableEq, Repr, BEq

inductive CausalSegundaClaseArt2376 where
  | posaderoSobreEfectosIntroducidos
  | acarreadorSobreEfectosAcarreados
  | acreedorPrendarioSobrePrenda
  deriving DecidableEq, Repr, BEq

inductive CausalCuartaClaseArt2382 where
  | hijosFamiliaPorBienesAdministrados
  | pupilosContraTutoresOCuradores
  deriving DecidableEq, Repr, BEq

inductive TipoPrescripcionArt2392 where
  | adquisitiva
  | extintiva
  deriving DecidableEq, Repr, BEq

inductive ModalidadPrescripcionAdquisitivaArt2405 where
  | ordinaria
  | extraordinaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2316 CC: capacidad de enajenar para hipotecar; deuda ajena sin acción personal salvo pacto expreso. -/
def constitucionHipotecaYSinAccionPersonalArt2316
    (capazDeEnajenar cumpleRequisitosEnajenacion porDeudaAjena sometimientoPersonalExpreso : Bool) : Bool × Bool :=
  let hipotecaValida := capazDeEnajenar && cumpleRequisitosEnajenacion
  let tieneAccionPersonal := !porDeudaAjena || sometimientoPersonalExpreso
  (hipotecaValida, tieneAccionPersonal)

/-- Art. 2317 CC: facultad irrenunciable del dueño de enajenar o volver a hipotecar bienes gravados. -/
def enajenacionORehipotecaPermitidaArt2317 (_existeEstipulacionProhibitiva : Bool) : Bool :=
  true

/-- Art. 2318 CC: hipoteca sobre derecho eventual, limitado o rescindible hereda sus condiciones y resoluciones. -/
def hipotecaDerechoLimitadoArt2318 (condicionOLimitacionCumplida : Bool) : Bool :=
  condicionOLimitacionCumplida

/-- Art. 2319 CC: hipoteca de cuota por comunero se restringe a los bienes hipotecables adjudicados tras
    partición, o subsiste sobre los de otros partícipes si consienten por escritura pública anotada. -/
def subsistenciaHipotecaComuneroTrasParticionArt2319
    (adjudicadosSonHipotecables consentimientoOtrosEnEscrituraAnotada : Bool) : Bool :=
  adjudicadosSonHipotecables || consentimientoOtrosEnEscrituraAnotada

/-- Art. 2320 CC: bienes hipotecables (inmuebles en propiedad o usufructo y naves). -/
def bienHipotecableArt2320 (b : BienObjetoHipotecaArt2320) : Bool :=
  match b with
  | .bienRaizEnPropiedad => true
  | .bienRaizEnUsufructo => true
  | .nave => true
  | .bienMuebleOrdinario => false

/-- Art. 2321 CC: hipoteca de bienes futuros faculta inscripción a medida que el deudor adquiere inmuebles. -/
def inscribibleInmuebleFuturoArt2321 (inmuebleYaAdquirido : Bool) : Bool :=
  inmuebleYaAdquirido

/-- Art. 2322 CC: extensión de la hipoteca a muebles por accesión (Art. 588) mientras no pasen a terceros. -/
def hipotecaCubreMuebleAccesionArt2322 (reputadoInmuebleArt588 perteneceATercero : Bool) : Bool :=
  reputadoInmuebleArt588 && !perteneceATercero

/-- Art. 2323 CC: extensión de la hipoteca a todos los aumentos y mejoras de la cosa hipotecada. -/
def hipotecaCubreAumentosYMejorasArt2323 (esAumentoOMejoraCosaHipotecada : Bool) : Bool :=
  esAumentoOMejoraCosaHipotecada

/-- Art. 2324 CC: extensión a pensiones devengadas por arrendamiento e indemnizaciones de seguros. -/
def hipotecaCubreRentasYSegurosArt2324
    (esPensionArrendamientoDevengada esIndemnizacionAsegurador : Bool) : Bool :=
  esPensionArrendamientoDevengada || esIndemnizacionAsegurador

/-- Art. 2325 CC: exclusión de frutos percibidos y minerales ya separados en hipoteca de usufructo o minas. -/
def excluidoDeHipotecaUsufructoOMinasArt2325
    (frutoPercibido mineralSeparadoDelSuelo : Bool) : Bool :=
  frutoPercibido || mineralSeparadoDelSuelo

/-- Art. 2326 CC: el acreedor hipotecario tiene para hacerse pagar los mismos derechos que el prendario. -/
def facultadesRealizacionHipotecaArt2326 (derechoRealizacionPrendario : Bool) : Bool :=
  derechoRealizacionPrendario

/-- Art. 2327 CC: acción personal complementaria sobre bienes no hipotecados carece de preferencia hipotecaria. -/
def accionPersonalComplementariaSinPreferenciaArt2327
    (sobreBienesNoHipotecados esExcepcionLegal : Bool) : Bool × Bool :=
  let procedeAccionPersonal := sobreBienesNoHipotecados && !esExcepcionLegal
  (procedeAccionPersonal, false)

/-- Art. 2328 CC: abandono de la finca perseguida y recobro antes de consumarse adjudicación pagando deuda y costas. -/
def puedeRecobrarFincaAbandonadaArt2328
    (adjudicacionConsumada pagoCantidadObligadaYCostas : Bool) : Bool :=
  !adjudicacionConsumada && pagoCantidadObligadaYCostas

/-- Art. 2329 CC: remedio ante pérdida o deterioro que vuelve insuficiente la finca hipotecada. -/
def remedioDeterioroFincaHipotecadaArt2329
    (fincaInsuficienteParaSeguridad ofreceMejoraOCaucionEquivalente deudaLiquida : Bool) :
    RemedioDeterioroFincaArt2329 :=
  if !fincaInsuficienteParaSeguridad then .sinRemedioNecesario
  else if ofreceMejoraOCaucionEquivalente then .mejoraHipotecaOCaucionEquivalente
  else if deudaLiquida then .pagoInmediatoDeudaLiquida
  else .providenciasConservativas

/-- Art. 2330 CC: persecución erga omnes, salvo adquisición en pública subasta judicial con citación
    personal en término de emplazamiento a acreedores hipotecarios. -/
def procedePersecucionContraTercerAdquirenteArt2330
    (adquiridoEnSubastaJudicial acreedoresHipotecariosNotificados : Bool) : Bool :=
  !(adquiridoEnSubastaJudicial && acreedoresHipotecariosNotificados)

/-- Art. 2331 CC: tercer poseedor carece de excusión, se subroga al pagar y es indemnizado con mejoras. -/
def regimenTercerPoseedorHipotecaArt2331 (pagoDesposeidoOAbandono : Bool) : Bool × Bool :=
  (false, pagoDesposeidoOAbandono)

/-- Art. 2332 CC: garante real hipotecario no asume acción personal sin pacto; fianza hipotecaria sigue
    reglas de fianza simple en acción personal. -/
def regimenFianzaHipotecariaArt2332 (seObligoPersonalmente : Bool) : Bool × Bool :=
  (seObligoPersonalmente, seObligoPersonalmente)

/-- Art. 2333 CC: cuantía máxima de hipoteca limitada al duplo (`2x`) del valor conocido o presunto de la
    obligación principal, con derecho de reducción registral. -/
def factorMaximoDuploHipotecaArt2333 : Nat := 2

def cuantiaMaximaHipotecaArt2333 (valorPrincipal : CentavosUSD) : CentavosUSD :=
  ⟨valorPrincipal.valor * factorMaximoDuploHipotecaArt2333⟩

def hipotecaDentroTopeDuploArt2333 (cuantiaHipoteca valorPrincipal : CentavosUSD) : Bool :=
  decide (cuantiaHipoteca.valor ≤ (cuantiaMaximaHipotecaArt2333 valorPrincipal).valor)

/-- Art. 2334 CC: los cinco requisitos de contenido de la inscripción hipotecaria. -/
def inscripcionHipotecaCompletaArt2334 (r : RequisitosInscripcionHipotecaArt2334) : Bool :=
  r.identificacionAcreedorYDeudor && r.fechaYNaturalezaContratoYArchivo &&
  r.situacionYLinderosFinca && r.cantidadDeterminadaOLimite && r.fechaInscripcionYFirmaRegistrador

/-- Art. 2335 CC: saneamiento de inscripción hipotecaria pese a omisiones no esenciales si consta nombre y
    apellido o puede conocerse por el contrato citado. -/
def inscripcionHipotecaSaneadaArt2335
    (constaNombreYApellido datoConociblePorInscripcionOContrato faltaFechaOFirmaRegistrador : Bool) : Bool :=
  constaNombreYApellido && datoConociblePorInscripcionOContrato && !faltaFechaOFirmaRegistrador

/-- Art. 2336 CC: las cuatro causas de extinción de la hipoteca. -/
def hipotecaExtinguidaArt2336 (c : CausalExtincionHipotecaArt2336) (verificada : Bool) : Bool :=
  match c with
  | .extincionObligacionPrincipal => verificada
  | .resolucionDerechoOCondicionResolutoria => verificada
  | .llegadaDiaTermino => verificada
  | .cancelacionPorEscrituraAnotada => verificada

/-- Art. 2337 CC: definición estructural del contrato de anticresis. -/
def esContratoAnticresisValidoArt2337 (a : ContratoAnticresisArt2337) : Bool :=
  a.esCosaRaiz && a.entregadaAlAcreedor && a.paraPagoConFrutos

/-- Art. 2338 CC: legitimación del deudor propietario o de tercero que consiente para constituir anticresis. -/
def legitimadoConstituirAnticresisArt2338 (esDeudorDueno esTerceroConsiente : Bool) : Bool :=
  esDeudorDueno || esTerceroConsiente

/-- Art. 2339 CC: perfeccionamiento del contrato de anticresis por la tradición del inmueble. -/
def anticresisPerfeccionadaArt2339 (tradicionInmuebleRealizada : Bool) : Bool :=
  tradicionInmuebleRealizada

/-- Art. 2340 CC: falta de derecho real autónomo e ineficacia frente a derechos reales o arriendos anteriores. -/
def oponibilidadAnticresisArt2340 (existeDerechoRealOArriendoAnterior : Bool) : Bool × Bool :=
  (false, !existeDerechoRealOArriendoAnterior)

/-- Art. 2341 CC: compatibilidad acumulativa entre hipoteca y anticresis sobre el mismo inmueble. -/
def acumulacionHipotecaAnticresisValidaArt2341 (cumpleFormalidadesLegales : Bool) : Bool :=
  cumpleFormalidadesLegales

/-- Art. 2342 CC: equiparación al arrendatario en abono de mejoras/gastos y obligación de conservación. -/
def regimenConservacionYMejorasAnticresisArt2342 (conservaComoArrendatario : Bool) : Bool :=
  conservaComoArrendatario

/-- Art. 2343 CC: nulidad del pacto comisorio anticrético y preferencia condicionada a hipoteca accesoria. -/
def pactoAnticreticoValidoArt2343 (pactoComisorio tieneHipotecaAccesoria : Bool) : Bool × Bool :=
  (!pactoComisorio, tieneHipotecaAccesoria)

/-- Art. 2344 CC: imputación prioritaria de los frutos anticréticos a los intereses del crédito. -/
def imputacionFrutosPrimeroInteresesArt2344
    (frutosPercibidos interesesPendientes : CentavosUSD) : CentavosUSD × CentavosUSD :=
  let aIntereses := Nat.min frutosPercibidos.valor interesesPendientes.valor
  let remanenteACapital := frutosPercibidos.valor - aIntereses
  (⟨aIntereses⟩, ⟨remanenteACapital⟩)

/-- Art. 2345 CC: compensación de frutos con intereses; exceso sobre el interés máximo legal se imputa al capital. -/
def excesoFrutosImputableCapitalArt2345
    (frutosEfectivos interesMaximoLegal : CentavosUSD) : CentavosUSD :=
  ⟨frutosEfectivos.valor - interesMaximoLegal.valor⟩

/-- Art. 2346 CC: restitución en anticresis tras extinción total para deudor o en cualquier tiempo por acreedor. -/
def restitucionAnticresisProcedenteArt2346
    (solicitaDeudor deudaTotalmenteExtinguida pactoEnContrario : Bool) : Bool :=
  if solicitaDeudor then deudaTotalmenteExtinguida else !pactoEnContrario

/-- Art. 2348 CC: definición de transacción (excluye mera renuncia de derecho no disputado). -/
def esTransaccionValidaArt2348
    (terminaOPrecaveLitigio existeDerechoDisputado concesionesReciprocas : Bool) : Bool :=
  terminaOPrecaveLitigio && existeDerechoDisputado && concesionesReciprocas

/-- Art. 2349 CC: capacidad de disponer de los objetos comprendidos como requisito para transigir. -/
def capazParaTransigirArt2349 (capazDeDisponerObjetos : Bool) : Bool :=
  capazDeDisponerObjetos

/-- Art. 2350 CC: requerimiento de poder especial con especificación de bienes, derechos y acciones. -/
def poderEspecialTransigirValidoArt2350
    (tienePoderEspecial especificaBienesDerechosYAcciones : Bool) : Bool :=
  tienePoderEspecial && especificaBienesDerechosYAcciones

/-- Art. 2351 CC: validez de transacción sobre acción civil nacida de delito sin perjuicio de la acción penal. -/
def transaccionAccionCivilDelitoValidaArt2351 (recaeSoloEnAccionCivil : Bool) : Bool :=
  recaeSoloEnAccionCivil

/-- Art. 2352 CC: prohibición absoluta de transigir sobre el estado civil de las personas. -/
def transaccionEstadoCivilPermitidaArt2352 (versaSobreEstadoCivil : Bool) : Bool :=
  !versaSobreEstadoCivil

/-- Art. 2353 CC: transacción sobre alimentos futuros requiere aprobación judicial y observancia de Arts. 362-363. -/
def transaccionAlimentosFuturosValidaArt2353
    (aprobacionJudicial cumpleArts362Y363 : Bool) : Bool :=
  aprobacionJudicial && cumpleArts362Y363

/-- Art. 2354 CC: nulidad de transacción sobre derechos ajenos o inexistentes. -/
def transaccionObjetoExistenteYPropioArt2354 (derechoEsPropio derechoExiste : Bool) : Bool :=
  derechoEsPropio && derechoExiste

/-- Art. 2355 CC: nulidad integral de la transacción obtenida por títulos falsificados, dolo o violencia. -/
def transaccionViciadaFalsificacionDoloViolenciaArt2355
    (titulosFalsificados dolo violencia : Bool) : Bool :=
  titulosFalsificados || dolo || violencia

/-- Art. 2356 CC: nulidad por título nulo, salvo que se haya tratado expresamente sobre esa nulidad. -/
def transaccionSobreTituloNuloValidaArt2356
    (tituloNulo trataronExpresamenteSobreNulidad : Bool) : Bool :=
  !tituloNulo || trataronExpresamenteSobreNulidad

/-- Art. 2357 CC: nulidad si al transigir el litigio ya terminó por cosa juzgada desconocida por las partes. -/
def transaccionTrasCosaJuzgadaNulaArt2357
    (existiaCosaJuzgada algunaParteLaDesconocia : Bool) : Bool :=
  existiaCosaJuzgada && algunaParteLaDesconocia

/-- Art. 2358 CC: error en la persona habilita rescisión; transacción con poseedor aparente es inoponible al dueño. -/
def efectosErrorPersonaTransaccionArt2358
    (errorEnPersona transaccionConPoseedorAparente : Bool) : Bool × Bool :=
  (errorEnPersona, !transaccionConPoseedorAparente)

/-- Art. 2359 CC: error acerca de la identidad del objeto anula la transacción. -/
def transaccionNulaPorErrorObjetoArt2359 (errorIdentidadObjeto : Bool) : Bool :=
  errorIdentidadObjeto

/-- Art. 2360 CC: error de cálculo no anula la transacción, solo da derecho a rectificación. -/
def efectoErrorCalculoTransaccionArt2360 (soloErrorCalculo : Bool) : Bool × Bool :=
  (!soloErrorCalculo, soloErrorCalculo)

/-- Art. 2361 CC: rescisión por títulos auténticos desconocidos, salvo transacción general sin dolo. -/
def procedeRescisionPorTitulosDesconocidosArt2361
    (titulosAutenticosDesconocidos sobreTodaControversia ocultamientoDoloso : Bool) : Bool :=
  titulosAutenticosDesconocidos && (!sobreTodaControversia || ocultamientoDoloso)

/-- Art. 2362 CC: efecto de cosa juzgada en última instancia, salvo acción de nulidad o rescisión. -/
def transaccionCosaJuzgadaFirmeArt2362 (pendienteNulidadORescision : Bool) : Bool :=
  !pendienteNulidadORescision

/-- Art. 2363 CC: efecto relativo entre contratantes, salvo novación en obligaciones solidarias. -/
def efectoRelativoTransaccionPluralArt2363
    (esContratante esSolidariaConNovacion : Bool) : Bool :=
  esContratante || esSolidariaConNovacion

/-- Art. 2364 CC: renuncia general limitada estrictamente a los objetos específicos sobre que se transige. -/
def renunciaGeneralCubrePretensionArt2364 (relativaAObjetosEspecificosTransigidos : Bool) : Bool :=
  relativaAObjetosEspecificosTransigidos

/-- Art. 2365 CC: procedencia simultánea de la pena estipulada y del cumplimiento íntegro de la transacción. -/
def exigiblePenaYCumplimientoTransaccionArt2365
    (penaEstipulada incumplioEjecucion : Bool) : Bool :=
  penaEstipulada && incumplioEjecucion

/-- Art. 2366 CC: la transacción no priva del derecho adquirido posteriormente por otro título sobre el mismo objeto. -/
def derechoPosteriorAfectadoPorTransaccionArt2366 (adquiridoPorTituloPosterior : Bool) : Bool :=
  !adquiridoPorTituloPosterior

/-- Art. 2367 CC: prenda general patrimonial sobre bienes presentes y futuros salvo inembargables. -/
def bienEjecutablePorAcreedorArt2367 (esInembargableArt1634OLey : Bool) : Bool :=
  !esInembargableArt1634OLey

/-- Art. 2368 CC: exclusión de especies identificables ajenas e inembargabilidad de usufructo legal y uso/habitación. -/
def bienSubrogableOExcluidoEnConcursoArt2368
    (propiedadDeTercero esUsufructoLegalOUsoHabitacion derechoRealOArriendoDeudor : Bool) : Bool :=
  !propiedadDeTercero && !esUsufructoLegalOUsoHabitacion && derechoRealOArriendoDeudor

/-- Art. 2369 CC: nulidad absoluta de actos del deudor sobre bienes cedidos o concursados. -/
def actoDeudorTrasCesionOConcursoValidoArt2369 (sobreBienesCedidosOConcursados : Bool) : Bool :=
  !sobreBienesCedidosOConcursados

/-- Art. 2370 CC: rescisión pauliana concursal dentro de `1` año desde el acto o contrato. -/
def aniosCaducidadAccionPaulianaArt2370 : Anios := ⟨1⟩

def procedeRescisionPaulianaConcursalArt2370
    (esActoOnerosoOGarantia malaFeDeudor malaFeAdquirente perjuicioAcreedores : Bool)
    (aniosDesdeActo : Anios) : Bool :=
  let plazoVigente := aniosDesdeActo.valor < aniosCaducidadAccionPaulianaArt2370.valor
  let presupuestos := if esActoOnerosoOGarantia
    then malaFeDeudor && malaFeAdquirente && perjuicioAcreedores
    else malaFeDeudor && perjuicioAcreedores
  plazoVigente && presupuestos

/-- Art. 2371 CC: pago íntegro si alcanza el producto o a prorrata si falta y no hay preferencia. -/
def distribucionSinPreferenciaArt2371 (productoVenta valorTotalCreditos : CentavosUSD) : Bool :=
  decide (productoVenta.valor ≥ valorTotalCreditos.valor)

/-- Art. 2372 CC: transmisibilidad de causas de preferencia (privilegio e hipoteca) con el crédito. -/
def preferenciaTransmisibleArt2372 (c : CausaPreferenciaCreditoArt2372) (adquiridoPorCesionOSubrogacion : Bool) : Bool :=
  match c with
  | .privilegio => adquiridoPorCesionOSubrogacion
  | .hipoteca => adquiridoPorCesionOSubrogacion

/-- Art. 2373 CC: gozan de privilegio únicamente los créditos de primera, segunda y cuarta clase. -/
def claseCreditoPrivilegiadoArt2373 (cl : ClaseCreditoArt2373) : Bool :=
  match cl with
  | .primeraClase => true
  | .segundaClase => true
  | .cuartaClase => true
  | .terceraClaseHipotecaria => false
  | .quintaClaseSinPreferencia => false

/-- Art. 2374 CC: nueve causas de primera clase, con límite de `6` meses sin tasación judicial en enfermedad
    y `3` últimos meses en artículos de subsistencia. -/
def mesesEnfermedadSinLimiteArt2374 : Meses := ⟨6⟩
def mesesSubsistenciaPrivilegiadaArt2374 : Meses := ⟨3⟩

def calificaCreditoPrimeraClaseArt2374
    (c : CausalPrimeraClaseArt2374) (mesesAntiguedad : Meses) (tasadoPorJuez : Bool) : Bool :=
  match c with
  | .gastosUltimaEnfermedad =>
      if mesesAntiguedad.valor > mesesEnfermedadSinLimiteArt2374.valor then tasadoPorJuez else true
  | .articulosSubsistenciaUltimosTresMeses =>
      decide (mesesAntiguedad.valor ≤ mesesSubsistenciaPrivilegiadaArt2374.valor)
  | _ => true

/-- Art. 2375 CC: prelación estricta por orden de numeración en primera clase e inoponibilidad a terceros poseedores. -/
def rangoCausalPrimeraClaseArt2375 : CausalPrimeraClaseArt2374 → Nat
  | .costasJudicialesInteresComun => 1
  | .expensasFuneralesDeudorDifunto => 2
  | .gastosUltimaEnfermedad => 3
  | .derechosEstadoPorPeculado => 4
  | .creditosLaboralesEmpleador => 5
  | .alimentosMenores => 6
  | .aportesYCreditosIESS => 7
  | .derechosEstadoLeyesEspecialesBNF => 8
  | .articulosSubsistenciaUltimosTresMeses => 9

def ordenPrelacionPrimeraClaseArt2375 (a b : CausalPrimeraClaseArt2374) : Bool :=
  decide (rangoCausalPrimeraClaseArt2375 a ≤ rangoCausalPrimeraClaseArt2375 b)

/-- Art. 2376 CC: segunda clase de créditos (posadero, acarreador y acreedor prendario). -/
def calificaCreditoSegundaClaseArt2376
    (c : CausalSegundaClaseArt2376) (especieEnPoderAcreedor propiedadDeudorPresunta : Bool) : Bool :=
  match c with
  | .posaderoSobreEfectosIntroducidos => especieEnPoderAcreedor
  | .acarreadorSobreEfectosAcarreados => especieEnPoderAcreedor && propiedadDeudorPresunta
  | .acreedorPrendarioSobrePrenda => especieEnPoderAcreedor

/-- Art. 2378 CC: segunda clase excluye a primera sobre misma especie, salvo déficit en demás bienes. -/
def prelacionSegundaVsPrimeraSobreEspecieArt2378 (demasBienesSuficientesParaPrimera : Bool) : Bool :=
  demasBienesSuficientesParaPrimera

/-- Art. 2379 CC: concurso particular hipotecario por finca según fecha e inscripción, pagando primero costas. -/
def ordenPrelacionHipotecariaArt2379
    (fechaA fechaB : FechaCalendario) (ordenInscripcionA ordenInscripcionB : Nat) : Bool :=
  if fechaA == fechaB then decide (ordenInscripcionA ≤ ordenInscripcionB)
  else fechaLe fechaA fechaB

/-- Art. 2380 CC: primera clase solo afecta finca hipotecada por déficit, salvo créditos laborales (num. 5). -/
def afectaFincaHipotecadaPorPrimeraClaseArt2380
    (esCreditoLaboralNum5 existeDeficitEnOtrosBienes : Bool) : Bool :=
  esCreditoLaboralNum5 || existeDeficitEnOtrosBienes

/-- Art. 2381 CC: ejecución hipotecaria sin aguardar concurso general consignando suma prudencial para 1ra clase. -/
def ejecucionHipotecariaAnticipadaPermitidaArt2381 (consignoOAfianzoSumaPrudencial : Bool) : Bool :=
  consignoOAfianzoSumaPrudencial

/-- Art. 2382 CC: cuarta clase comprende créditos de hijos bajo patria potestad y de pupilos contra guardadores. -/
def calificaCreditoCuartaClaseArt2382 (c : CausalCuartaClaseArt2382) (bajoAdministracionLegal : Bool) : Bool :=
  match c with
  | .hijosFamiliaPorBienesAdministrados => bajoAdministracionLegal
  | .pupilosContraTutoresOCuradores => bajoAdministracionLegal

/-- Art. 2383 CC: prelación indistinta en cuarta clase por fecha de nacimiento del hijo o discernimiento. -/
def ordenPrelacionCuartaClaseArt2383 (fechaCausaA fechaCausaB : FechaCalendario) : Bool :=
  fechaLe fechaCausaA fechaCausaB

/-- Art. 2384 CC: extensión de cuarta clase a bienes justificados en instrumentos auténticos y culpa/dolo probados. -/
def alcancePreferenciaCuartaClaseArt2384
    (justificadoInstrumentoAutentico culpaODoloProbadoFehacientemente : Bool) : Bool :=
  justificadoInstrumentoAutentico || culpaODoloProbadoFehacientemente

/-- Art. 2385 CC: la confesión aislada del padre, madre o guardador fallido no hace prueba contra acreedores. -/
def confesionAisladaPruebaContraAcreedoresArt2385 (soloConfesionFallido : Bool) : Bool :=
  !soloConfesionFallido

/-- Art. 2386 CC: cuarta clase opera sobre todos los bienes tras las tres primeras y sin acción contra terceros. -/
def procedePagoCuartaClaseArt2386
    (pagadasTresPrimerasClases esTercerPoseedor : Bool) : Bool :=
  pagadasTresPrimerasClases && !esTercerPoseedor

/-- Art. 2387 CC: efectos de beneficios de inventario y separación sobre bienes del heredero en 1ra y 4ta clase. -/
def alcancePreferenciaEnHerederoArt2387
    (beneficioInventarioOSeparacion esBienInventariadoOSeparado : Bool) : Bool :=
  if beneficioInventarioOSeparacion then esBienInventariadoOSeparado else true

/-- Art. 2388 CC: taxatividad de preferencias y prioridades únicas frente a créditos públicos. -/
def prefiereACreditoPublicoArt2388
    (esHipoteca esPrenda esPensionAlimenticia esCreditoLaboral : Bool) : Bool :=
  esHipoteca || esPrenda || esPensionAlimenticia || esCreditoLaboral

/-- Art. 2389 CC: quinta clase comprende créditos comunes pagados a prorrata del sobrante sin fecha. -/
def pagoQuintaClaseAProrrataArt2389 (existeSobranteMasa : Bool) : Bool :=
  existeSobranteMasa

/-- Art. 2390 CC: saldo insoluto de créditos preferentes concurre a prorrata en quinta clase. -/
def deficitPasaAQuintaClaseArt2390 (montoCredito montoCubiertoPorPreferencia : CentavosUSD) : CentavosUSD :=
  ⟨montoCredito.valor - montoCubiertoPorPreferencia.valor⟩

/-- Art. 2391 CC: intereses devengados hasta extinción comparten la misma preferencia del capital. -/
def preferenciaInteresesIgualCapitalArt2391 (claseCapital : ClaseCreditoArt2373) : ClaseCreditoArt2373 :=
  claseCapital

/-- Art. 2392 CC: definición legal de prescripción adquisitiva y extintiva. -/
def cumpleDefinicionPrescripcionArt2392
    (tipo : TipoPrescripcionArt2392) (posesionOInaccion transcursoTiempo requisitosLegales : Bool) : Bool :=
  match tipo with
  | .adquisitiva => posesionOInaccion && transcursoTiempo && requisitosLegales
  | .extintiva => posesionOInaccion && transcursoTiempo && requisitosLegales

/-- Art. 2393 CC: necesidad de alegar la prescripción; prohibición de declararla de oficio. -/
def juezPuedeDeclararPrescripcionArt2393 (alegadaPorParte : Bool) : Bool :=
  alegadaPorParte

/-- Art. 2394 CC: renuncia expresa o tácita válida únicamente después de cumplida la prescripción. -/
def renunciaPrescripcionValidaArt2394 (prescripcionYaCumplida : Bool) : Bool :=
  prescripcionYaCumplida

/-- Art. 2395 CC: capacidad para enajenar requerida para renunciar la prescripción. -/
def capazRenunciarPrescripcionArt2395 (puedeEnajenar : Bool) : Bool :=
  puedeEnajenar

/-- Art. 2396 CC: facultad del fiador de oponer la prescripción renunciada por el deudor principal. -/
def fiadorPuedeOponerPrescripcionRenunciadaArt2396
    (prescripcionCumplida _deudorRenuncio : Bool) : Bool :=
  prescripcionCumplida

/-- Art. 2397 CC: aplicación igualitaria de la prescripción a entidades públicas y particulares. -/
def sujetoAfectadoPorPrescripcionArt2397 (esEntidadPublicaOParticularCapaz : Bool) : Bool :=
  esEntidadPublicaOParticularCapaz

/-- Art. 2398 CC: prescriptibilidad de bienes corporales en el comercio y derechos reales no exceptuados. -/
def bienSusceptiblePrescripcionArt2398
    (enComercioHumano excepcionConstitucionalOEspecial : Bool) : Bool :=
  enComercioHumano && !excepcionConstitucionalOEspecial

/-- Art. 2399 CC: omisión de actos de mera facultad y mera tolerancia no confieren posesión ni prescripción. -/
def generaPrescripcionActoToleradoArt2399 (soloMeraFacultadOMeraTolerancia : Bool) : Bool :=
  !soloMeraFacultadOMeraTolerancia

/-- Art. 2400 CC: accesión de posesiones sucesivas y continuidad en la herencia yacente. -/
def continuidadPosesionSucesoriaArt2400
    (agregaTiempoAntecesorArt732 esHerenciaYacente : Bool) : Bool :=
  agregaTiempoAntecesorArt732 || esHerenciaYacente

/-- Art. 2401 CC: posesión no interrumpida es aquella libre de interrupción natural y civil. -/
def posesionNoInterrumpidaArt2401 (interrupcionNatural interrupcionCivil : Bool) : Bool :=
  !interrupcionNatural && !interrupcionCivil

/-- Art. 2402 CC: interrupción natural (1ra especie descuenta tiempo; 2da especie hace perder tiempo anterior
    salvo recobro por acción posesoria). -/
def efectoInterrupcionNaturalArt2402
    (imposibilidadMaterialPorFuerza perdidaPorOtroPoseedor recobroPorAccionPosesoria : Bool) : Bool :=
  if perdidaPorOtroPoseedor then recobroPorAccionPosesoria
  else !imposibilidadMaterialPorFuerza

/-- Art. 2403 CC: interrupción civil por recurso judicial salvo falta de citación legal, desistimiento,
    cesación de persecución por `> 3` años o sentencia absolutoria. -/
def aniosCesacionPersecucionArt2403 : Anios := ⟨3⟩

def interrupcionCivilEficazArt2403
    (citacionLegal desistioDemanda sentenciaAbsolutoria : Bool) (aniosCesacion : Anios) : Bool :=
  citacionLegal && !desistioDemanda && !sentenciaAbsolutoria &&
  decide (aniosCesacion.valor ≤ aniosCesacionPersecucionArt2403.valor)

/-- Art. 2404 CC: interrupción de prescripción respecto de un comunero opera respecto de todos los condóminos. -/
def interrupcionComuneroAfectaTodosArt2404 (propiedadEnComun interrumpidaParaUnComunero : Bool) : Bool :=
  propiedadEnComun && interrumpidaParaUnComunero

/-- Art. 2405 CC: clasificación de la prescripción adquisitiva en ordinaria y extraordinaria. -/
def esModalidadAdquisitivaArt2405 (m : ModalidadPrescripcionAdquisitivaArt2405) : Bool :=
  match m with
  | .ordinaria => true
  | .extraordinaria => true

/-- Art. 2406 CC: contra título inscrito la prescripción ordinaria exige otro título inscrito desde su registro. -/
def iniciaPrescripcionContraTituloInscritoArt2406
    (existeTituloInscritoPrevio segundoTituloInscrito : Bool) : Bool :=
  !existeTituloInscritoPrevio || segundoTituloInscrito

/-- Art. 2408 CC: prescripción ordinaria de `3` años (muebles) y `5` años (raíces), contando `2` días
    entre ausentes por `1` día presente. -/
def aniosPrescripcionOrdinariaMueblesArt2408 : Anios := ⟨3⟩
def aniosPrescripcionOrdinariaRaicesArt2408 : Anios := ⟨5⟩
def factorDiasAusentesArt2408 : Nat := 2

def cumpleTiempoPrescripcionOrdinariaArt2408
    (esBienRaiz : Bool) (aniosPresentes aniosAusentes : Anios) : Bool :=
  let metaAnios := if esBienRaiz then aniosPrescripcionOrdinariaRaicesArt2408.valor
    else aniosPrescripcionOrdinariaMueblesArt2408.valor
  decide (aniosPresentes.valor * factorDiasAusentesArt2408 + aniosAusentes.valor ≥
    metaAnios * factorDiasAusentesArt2408)

/-- Art. 2412 CC: adquisición del derecho de herencia por prescripción extraordinaria de `15` años. -/
def aniosPrescripcionHerenciaArt2412 : Anios := ⟨15⟩

def cumplePrescripcionHerenciaArt2412 (aniosPosesion : Anios) : Bool :=
  decide (aniosPosesion.valor ≥ aniosPrescripcionHerenciaArt2412.valor)

/-- Art. 2413 CC: sentencia de prescripción vale como escritura pública, oponible a terceros tras inscripción. -/
def sentenciaPrescripcionOponibleTercerosArt2413 (sentenciaEjecutoriada inscritaEnRegistro : Bool) : Bool :=
  sentenciaEjecutoriada && inscritaEnRegistro

/-- Art. 2416 CC: acción hipotecaria y acciones accesorias prescriben junto con la obligación principal. -/
def accionAccesoriaPrescritaArt2416 (obligacionPrincipalPrescrita : Bool) : Bool :=
  obligacionPrincipalPrescrita

/-- Art. 2417 CC: toda acción de reclamación de un derecho se extingue por usucapión del mismo derecho. -/
def accionExtinguidaPorUsucapionArt2417 (derechoAdquiridoPorPrescripcion : Bool) : Bool :=
  derechoAdquiridoPorPrescripcion

/-- Art. 2418 CC: interrupción natural (reconocimiento) o civil (citación judicial válida) de prescripción extintiva. -/
def prescripcionExtintivaInterrumpidaArt2418
    (reconocimientoDeudor citacionDemandaValida : Bool) : Bool :=
  reconocimientoDeudor || citacionDemandaValida

/-- Art. 2419 CC: efecto relativo de la interrupción entre coacreedores/codeudores salvo solidaridad vigente. -/
def interrupcionExtiendeACoobligadosArt2419 (haySolidaridad solidaridadRenunciada : Bool) : Bool :=
  haySolidaridad && !solidaridadRenunciada

/-- Art. 2420 CC: suspensión de prescripción extintiva cesa transcurridos `15` años. -/
def maxAniosSuspensionExtintivaArt2420 : Anios := ⟨15⟩

def suspensionExtintivaVigenteArt2420
    (personaProtegida : Bool) (aniosTranscurridos : Anios) : Bool :=
  personaProtegida && decide (aniosTranscurridos.valor < maxAniosSuspensionExtintivaArt2420.valor)

/-- Art. 2421 CC: prescripción en `3` años de honorarios de profesiones liberales fuera del Código del Trabajo. -/
def aniosPrescripcionHonorariosLiberalesArt2421 : Anios := ⟨3⟩

def prescribioHonorariosLiberalesArt2421
    (aniosTranscurridos : Anios) (sujetoACodigoTrabajo : Bool) : Bool :=
  !sujetoACodigoTrabajo &&
  decide (aniosTranscurridos.valor ≥ aniosPrescripcionHonorariosLiberalesArt2421.valor)

/-- Art. 2422 CC: prescripción en `2` años para mercaderes/proveedores/artesanos al menudeo y servicios
    periódicos o accidentales fuera del Código del Trabajo. -/
def aniosPrescripcionMenudeoYServiciosArt2422 : Anios := ⟨2⟩

def prescribioCreditoCortoPlazoArt2422
    (aniosTranscurridos : Anios) (sujetoACodigoTrabajo : Bool) : Bool :=
  !sujetoACodigoTrabajo &&
  decide (aniosTranscurridos.valor ≥ aniosPrescripcionMenudeoYServiciosArt2422.valor)

/-- Art. 2423 CC: prescripciones de corto tiempo sin suspensión; interrupción por pagaré, plazo o requerimiento
    convierte al régimen del Art. 2415. -/
def regimenTrasInterrupcionCortoPlazoArt2423
    (hayPagareOConcesionPlazo hayRequerimiento : Bool) : Bool × Bool :=
  (false, hayPagareOConcesionPlazo || hayRequerimiento)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque22 (106 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2316", categoria := .regla_derrotable, resumen := "Capacidad de enajenar para hipotecar e inmunidad personal del tercer garante real salvo pacto expreso.", funcionesAsociadas := ["constitucionHipotecaYSinAccionPersonalArt2316"] }
  , { unidadId := "art-2317", categoria := .regla_determinista, resumen := "Facultad irrenunciable del dueño de enajenar o volver a hipotecar el inmueble gravado.", funcionesAsociadas := ["enajenacionORehipotecaPermitidaArt2317"] }
  , { unidadId := "art-2318", categoria := .regla_determinista, resumen := "Sujeción de hipoteca sobre derecho eventual, limitado o rescindible a sus condiciones.", funcionesAsociadas := ["hipotecaDerechoLimitadoArt2318"] }
  , { unidadId := "art-2319", categoria := .regla_derrotable, resumen := "Hipoteca de cuota por comunero restringida a adjudicaciones hipotecables salvo consentimiento anotado.", funcionesAsociadas := ["subsistenciaHipotecaComuneroTrasParticionArt2319"] }
  , { unidadId := "art-2320", categoria := .regla_determinista, resumen := "Objetos susceptibles de hipoteca: bienes raíces en propiedad o usufructo y naves.", funcionesAsociadas := ["BienObjetoHipotecaArt2320", "bienHipotecableArt2320"] }
  , { unidadId := "art-2321", categoria := .regla_determinista, resumen := "Hipoteca de bienes futuros faculta inscripción progresiva conforme se adquieren los inmuebles.", funcionesAsociadas := ["inscribibleInmuebleFuturoArt2321"] }
  , { unidadId := "art-2322", categoria := .regla_derrotable, resumen := "Extensión de la hipoteca a inmuebles por accesión mientras no pertenezcan a terceros.", funcionesAsociadas := ["hipotecaCubreMuebleAccesionArt2322"] }
  , { unidadId := "art-2323", categoria := .regla_determinista, resumen := "Extensión de la hipoteca a todos los aumentos y mejoras recibidos por el inmueble.", funcionesAsociadas := ["hipotecaCubreAumentosYMejorasArt2323"] }
  , { unidadId := "art-2324", categoria := .regla_determinista, resumen := "Extensión de la hipoteca a pensiones de arrendamiento devengadas e indemnizaciones de seguros.", funcionesAsociadas := ["hipotecaCubreRentasYSegurosArt2324"] }
  , { unidadId := "art-2325", categoria := .regla_determinista, resumen := "Exclusión de frutos percibidos y minerales separados en hipoteca sobre usufructo o minas.", funcionesAsociadas := ["excluidoDeHipotecaUsufructoOMinasArt2325"] }
  , { unidadId := "art-2326", categoria := .regla_determinista, resumen := "Equiparación de facultades de realización del acreedor hipotecario a las del prendario.", funcionesAsociadas := ["facultadesRealizacionHipotecaArt2326"] }
  , { unidadId := "art-2327", categoria := .regla_derrotable, resumen := "Subsistencia de acción personal sobre bienes no hipotecados sin derecho de preferencia.", funcionesAsociadas := ["accionPersonalComplementariaSinPreferenciaArt2327"] }
  , { unidadId := "art-2328", categoria := .regla_determinista, resumen := "Abandono de la finca y recobro antes de consumarse adjudicación mediante pago íntegro y costas.", funcionesAsociadas := ["puedeRecobrarFincaAbandonadaArt2328"] }
  , { unidadId := "art-2329", categoria := .regla_mixta, resumen := "Mejora de hipoteca, caducidad del plazo o medidas conservativas por pérdida o deterioro insuficiente.", funcionesAsociadas := ["RemedioDeterioroFincaArt2329", "remedioDeterioroFincaHipotecadaArt2329"] }
  , { unidadId := "art-2330", categoria := .regla_derrotable, resumen := "Derecho de persecución contra terceros poseedores y excepción de purga por subasta judicial.", funcionesAsociadas := ["procedePersecucionContraTercerAdquirenteArt2330"] }
  , { unidadId := "art-2331", categoria := .regla_determinista, resumen := "Régimen del tercer poseedor reconvenido: ausencia de excusión, subrogación e indemnización.", funcionesAsociadas := ["regimenTercerPoseedorHipotecaArt2331"] }
  , { unidadId := "art-2332", categoria := .regla_determinista, resumen := "Inexistencia de obligación personal sin estipulación y régimen de la fianza hipotecaria.", funcionesAsociadas := ["regimenFianzaHipotecariaArt2332"] }
  , { unidadId := "art-2333", categoria := .regla_determinista, resumen := "Límite cuantitativo de la hipoteca hasta el duplo (2x) de la obligación principal y derecho de reducción.", funcionesAsociadas := ["factorMaximoDuploHipotecaArt2333", "cuantiaMaximaHipotecaArt2333", "hipotecaDentroTopeDuploArt2333"] }
  , { unidadId := "art-2334", categoria := .regla_determinista, resumen := "Cinco requisitos formales obligatorios de la inscripción hipotecaria.", funcionesAsociadas := ["RequisitosInscripcionHipotecaArt2334", "inscripcionHipotecaCompletaArt2334"] }
  , { unidadId := "art-2335", categoria := .regla_derrotable, resumen := "Regla de conservación y saneamiento de inscripciones hipotecarias con omisiones subsanables.", funcionesAsociadas := ["inscripcionHipotecaSaneadaArt2335"] }
  , { unidadId := "art-2336", categoria := .regla_determinista, resumen := "Causales de extinción de la hipoteca por extinción principal, resolución, término o cancelación.", funcionesAsociadas := ["CausalExtincionHipotecaArt2336", "hipotecaExtinguidaArt2336"] }
  , { unidadId := "art-2337", categoria := .definicion, resumen := "Definición del contrato de anticresis como entrega de bien raíz para pago con sus frutos.", funcionesAsociadas := ["ContratoAnticresisArt2337", "esContratoAnticresisValidoArt2337"] }
  , { unidadId := "art-2338", categoria := .regla_determinista, resumen := "Constitución válida de anticresis sobre inmueble del deudor o de tercero que consiente.", funcionesAsociadas := ["legitimadoConstituirAnticresisArt2338"] }
  , { unidadId := "art-2339", categoria := .regla_determinista, resumen := "Perfeccionamiento del contrato de anticresis mediante tradición del inmueble.", funcionesAsociadas := ["anticresisPerfeccionadaArt2339"] }
  , { unidadId := "art-2340", categoria := .regla_determinista, resumen := "Naturaleza personal de la anticresis e inoponibilidad frente a derechos reales o arriendos previos.", funcionesAsociadas := ["oponibilidadAnticresisArt2340"] }
  , { unidadId := "art-2341", categoria := .regla_determinista, resumen := "Compatibilidad acumulativa entre hipoteca y anticresis sobre el mismo inmueble.", funcionesAsociadas := ["acumulacionHipotecaAnticresisValidaArt2341"] }
  , { unidadId := "art-2342", categoria := .regla_determinista, resumen := "Equiparación al arrendatario en conservación, abono de mejoras, perjuicios y gastos.", funcionesAsociadas := ["regimenConservacionYMejorasAnticresisArt2342"] }
  , { unidadId := "art-2343", categoria := .regla_derrotable, resumen := "Nulidad del pacto comisorio anticrético y ausencia de preferencia salvo hipoteca accesoria.", funcionesAsociadas := ["pactoAnticreticoValidoArt2343"] }
  , { unidadId := "art-2344", categoria := .regla_determinista, resumen := "Imputación prioritaria de frutos anticréticos a los intereses devengados del crédito.", funcionesAsociadas := ["imputacionFrutosPrimeroInteresesArt2344"] }
  , { unidadId := "art-2345", categoria := .regla_mixta, resumen := "Compensación pactada de frutos con intereses e imputación obligatoria al capital del exceso legal.", funcionesAsociadas := ["excesoFrutosImputableCapitalArt2345"] }
  , { unidadId := "art-2346", categoria := .regla_derrotable, resumen := "Exigencia de extinción total para restitución al deudor y facultad resolutoria del acreedor.", funcionesAsociadas := ["restitucionAnticresisProcedenteArt2346"] }
  , { unidadId := "art-2347", categoria := .no_operativa, resumen := "Remisión pura a la ley especial respecto de anticresis judicial o prenda pretoria.", funcionesAsociadas := [] }
  , { unidadId := "art-2348", categoria := .definicion, resumen := "Definición de la transacción y exclusión de la mera renuncia de derecho no disputado.", funcionesAsociadas := ["esTransaccionValidaArt2348"] }
  , { unidadId := "art-2349", categoria := .regla_determinista, resumen := "Requisito de capacidad de disposición sobre los objetos comprendidos en la transacción.", funcionesAsociadas := ["capazParaTransigirArt2349"] }
  , { unidadId := "art-2350", categoria := .regla_determinista, resumen := "Exigencia de poder especial con especificación de bienes, derechos y acciones para mandatario.", funcionesAsociadas := ["poderEspecialTransigirValidoArt2350"] }
  , { unidadId := "art-2351", categoria := .regla_determinista, resumen := "Validez de transacción sobre acción civil derivada de delito sin afectar la acción penal.", funcionesAsociadas := ["transaccionAccionCivilDelitoValidaArt2351"] }
  , { unidadId := "art-2352", categoria := .regla_determinista, resumen := "Prohibición absoluta de transigir sobre el estado civil de las personas.", funcionesAsociadas := ["transaccionEstadoCivilPermitidaArt2352"] }
  , { unidadId := "art-2353", categoria := .regla_determinista, resumen := "Aprobación judicial obligatoria y respeto a Arts. 362-363 en transacción de alimentos futuros.", funcionesAsociadas := ["transaccionAlimentosFuturosValidaArt2353"] }
  , { unidadId := "art-2354", categoria := .regla_determinista, resumen := "Invalidez de la transacción sobre derechos ajenos o inexistentes.", funcionesAsociadas := ["transaccionObjetoExistenteYPropioArt2354"] }
  , { unidadId := "art-2355", categoria := .regla_determinista, resumen := "Nulidad total de la transacción obtenida mediante títulos falsificados, dolo o violencia.", funcionesAsociadas := ["transaccionViciadaFalsificacionDoloViolenciaArt2355"] }
  , { unidadId := "art-2356", categoria := .regla_derrotable, resumen := "Nulidad de transacción basada en título nulo salvo trato expreso sobre dicha nulidad.", funcionesAsociadas := ["transaccionSobreTituloNuloValidaArt2356"] }
  , { unidadId := "art-2357", categoria := .regla_derrotable, resumen := "Nulidad de transacción celebrada ignorando sentencia ejecutoriada previa con cosa juzgada.", funcionesAsociadas := ["transaccionTrasCosaJuzgadaNulaArt2357"] }
  , { unidadId := "art-2358", categoria := .regla_determinista, resumen := "Rescisión por error en la persona e inoponibilidad al titular real tras pacto con poseedor aparente.", funcionesAsociadas := ["efectosErrorPersonaTransaccionArt2358"] }
  , { unidadId := "art-2359", categoria := .regla_determinista, resumen := "Nulidad de la transacción por error sobre la identidad del objeto.", funcionesAsociadas := ["transaccionNulaPorErrorObjetoArt2359"] }
  , { unidadId := "art-2360", categoria := .regla_determinista, resumen := "Error de cálculo no anula la transacción y confiere derecho a rectificación.", funcionesAsociadas := ["efectoErrorCalculoTransaccionArt2360"] }
  , { unidadId := "art-2361", categoria := .regla_derrotable, resumen := "Rescisión por descubrimiento de títulos auténticos desconocidos y excepción de transacción general.", funcionesAsociadas := ["procedeRescisionPorTitulosDesconocidosArt2361"] }
  , { unidadId := "art-2362", categoria := .regla_derrotable, resumen := "Autoridad de cosa juzgada en última instancia de la transacción salvo nulidad o rescisión.", funcionesAsociadas := ["transaccionCosaJuzgadaFirmeArt2362"] }
  , { unidadId := "art-2363", categoria := .regla_derrotable, resumen := "Efecto relativo entre contratantes salvo efectos de novación en solidaridad.", funcionesAsociadas := ["efectoRelativoTransaccionPluralArt2363"] }
  , { unidadId := "art-2364", categoria := .regla_determinista, resumen := "Interpretación estricta de renuncias generales en transacciones sobre objetos específicos.", funcionesAsociadas := ["renunciaGeneralCubrePretensionArt2364"] }
  , { unidadId := "art-2365", categoria := .regla_determinista, resumen := "Exigibilidad acumulada de la pena estipulada junto con el cumplimiento de la transacción.", funcionesAsociadas := ["exigiblePenaYCumplimientoTransaccionArt2365"] }
  , { unidadId := "art-2366", categoria := .regla_determinista, resumen := "Indemnidad del derecho adquirido posteriormente por otro título sobre el mismo objeto.", funcionesAsociadas := ["derechoPosteriorAfectadoPorTransaccionArt2366"] }
  , { unidadId := "art-2367", categoria := .regla_derrotable, resumen := "Prenda general sobre bienes presentes y futuros del deudor excepto bienes inembargables.", funcionesAsociadas := ["bienEjecutablePorAcreedorArt2367"] }
  , { unidadId := "art-2368", categoria := .regla_derrotable, resumen := "Separación de bienes ajenos, subrogación concursal e inembargabilidad de usufructo legal y uso.", funcionesAsociadas := ["bienSubrogableOExcluidoEnConcursoArt2368"] }
  , { unidadId := "art-2369", categoria := .regla_determinista, resumen := "Nulidad de actos del deudor sobre bienes cedidos o sometidos a concurso de acreedores.", funcionesAsociadas := ["actoDeudorTrasCesionOConcursoValidoArt2369"] }
  , { unidadId := "art-2370", categoria := .regla_mixta, resumen := "Acción revocatoria pauliana sobre actos onerosos o gratuitos previos con caducidad de 1 año.", funcionesAsociadas := ["aniosCaducidadAccionPaulianaArt2370", "procedeRescisionPaulianaConcursalArt2370"] }
  , { unidadId := "art-2371", categoria := .regla_mixta, resumen := "Realización concursal de bienes para pago íntegro o a prorrata salvo causas de preferencia.", funcionesAsociadas := ["distribucionSinPreferenciaArt2371"] }
  , { unidadId := "art-2372", categoria := .definicion, resumen := "Definición de causas de preferencia (privilegio e hipoteca) y su transmisibilidad con el crédito.", funcionesAsociadas := ["CausaPreferenciaCreditoArt2372", "preferenciaTransmisibleArt2372"] }
  , { unidadId := "art-2373", categoria := .regla_determinista, resumen := "Enumeración taxativa de clases con privilegio: primera, segunda y cuarta clase.", funcionesAsociadas := ["ClaseCreditoArt2373", "claseCreditoPrivilegiadoArt2373"] }
  , { unidadId := "art-2374", categoria := .regla_mixta, resumen := "Nueve causales de primera clase con límite de 6 meses en enfermedad y 3 meses en subsistencia.", funcionesAsociadas := ["CausalPrimeraClaseArt2374", "mesesEnfermedadSinLimiteArt2374", "mesesSubsistenciaPrivilegiadaArt2374", "calificaCreditoPrimeraClaseArt2374"] }
  , { unidadId := "art-2375", categoria := .regla_determinista, resumen := "Orden numérico de prelación interna en primera clase e inoponibilidad a terceros poseedores.", funcionesAsociadas := ["rangoCausalPrimeraClaseArt2375", "ordenPrelacionPrimeraClaseArt2375"] }
  , { unidadId := "art-2376", categoria := .regla_determinista, resumen := "Créditos privilegiados de segunda clase: posadero, acarreador y acreedor prendario.", funcionesAsociadas := ["CausalSegundaClaseArt2376", "calificaCreditoSegundaClaseArt2376"] }
  , { unidadId := "art-2377", categoria := .no_operativa, resumen := "Remisión normativa al Código de Comercio, leyes de minería y leyes especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-2378", categoria := .regla_derrotable, resumen := "Preferencia de segunda clase sobre misma especie salvo déficit para cubrir primera clase.", funcionesAsociadas := ["prelacionSegundaVsPrimeraSobreEspecieArt2378"] }
  , { unidadId := "art-2379", categoria := .regla_determinista, resumen := "Tercera clase hipotecaria, concurso particular por finca y orden por fecha e inscripción.", funcionesAsociadas := ["ordenPrelacionHipotecariaArt2379"] }
  , { unidadId := "art-2380", categoria := .regla_derrotable, resumen := "Afectación subsidiaria de fincas hipotecadas por primera clase salvo preferencia laboral absoluta.", funcionesAsociadas := ["afectaFincaHipotecadaPorPrimeraClaseArt2380"] }
  , { unidadId := "art-2381", categoria := .regla_determinista, resumen := "Ejecución hipotecaria anticipada previa consignación o fianza prudencial para primera clase.", funcionesAsociadas := ["ejecucionHipotecariaAnticipadaPermitidaArt2381"] }
  , { unidadId := "art-2382", categoria := .regla_determinista, resumen := "Créditos de cuarta clase: hijos de familia y pupilos por administración parental o guardadora.", funcionesAsociadas := ["CausalCuartaClaseArt2382", "calificaCreditoCuartaClaseArt2382"] }
  , { unidadId := "art-2383", categoria := .regla_determinista, resumen := "Prelación en cuarta clase según fecha de nacimiento del hijo o discernimiento de guarda.", funcionesAsociadas := ["ordenPrelacionCuartaClaseArt2383"] }
  , { unidadId := "art-2384", categoria := .regla_determinista, resumen := "Extensión probatoria de cuarta clase a bienes inventariados y administración culpable o dolosa.", funcionesAsociadas := ["alcancePreferenciaCuartaClaseArt2384"] }
  , { unidadId := "art-2385", categoria := .regla_determinista, resumen := "Insuficiencia probatoria de la confesión aislada del padre o guardador fallido ante acreedores.", funcionesAsociadas := ["confesionAisladaPruebaContraAcreedoresArt2385"] }
  , { unidadId := "art-2386", categoria := .regla_determinista, resumen := "Subordinación de cuarta clase a las tres primeras e inoponibilidad a terceros poseedores.", funcionesAsociadas := ["procedePagoCuartaClaseArt2386"] }
  , { unidadId := "art-2387", categoria := .regla_derrotable, resumen := "Extensión de preferencias de primera y cuarta clase a bienes del heredero salvo inventario o separación.", funcionesAsociadas := ["alcancePreferenciaEnHerederoArt2387"] }
  , { unidadId := "art-2388", categoria := .regla_determinista, resumen := "Taxatividad legal de preferencias y privilegios taxativos frente a créditos públicos.", funcionesAsociadas := ["prefiereACreditoPublicoArt2388"] }
  , { unidadId := "art-2389", categoria := .regla_determinista, resumen := "Quinta clase de créditos comunes pagados a prorrata sobre el sobrante sin prelación temporal.", funcionesAsociadas := ["pagoQuintaClaseAProrrataArt2389"] }
  , { unidadId := "art-2390", categoria := .regla_determinista, resumen := "Pase a prorrata en quinta clase del déficit insoluto de créditos preferentes.", funcionesAsociadas := ["deficitPasaAQuintaClaseArt2390"] }
  , { unidadId := "art-2391", categoria := .regla_determinista, resumen := "Devengamiento de intereses hasta la extinción con igual preferencia que su capital.", funcionesAsociadas := ["preferenciaInteresesIgualCapitalArt2391"] }
  , { unidadId := "art-2392", categoria := .definicion, resumen := "Definición de la prescripción como modo adquisitivo de cosas o extintivo de acciones.", funcionesAsociadas := ["TipoPrescripcionArt2392", "cumpleDefinicionPrescripcionArt2392"] }
  , { unidadId := "art-2393", categoria := .regla_determinista, resumen := "Carga de alegación de parte y prohibición de declaración judicial de oficio de la prescripción.", funcionesAsociadas := ["juezPuedeDeclararPrescripcionArt2393"] }
  , { unidadId := "art-2394", categoria := .regla_determinista, resumen := "Renuncia expresa o tácita de la prescripción permitida únicamente tras haberse cumplido.", funcionesAsociadas := ["renunciaPrescripcionValidaArt2394"] }
  , { unidadId := "art-2395", categoria := .regla_determinista, resumen := "Exigencia de capacidad de enajenar para renunciar a la prescripción.", funcionesAsociadas := ["capazRenunciarPrescripcionArt2395"] }
  , { unidadId := "art-2396", categoria := .regla_determinista, resumen := "Facultad autónoma del fiador de oponer la prescripción renunciada por el deudor.", funcionesAsociadas := ["fiadorPuedeOponerPrescripcionRenunciadaArt2396"] }
  , { unidadId := "art-2397", categoria := .regla_determinista, resumen := "Aplicación simétrica de las reglas de prescripción al Estado, GADs, corporaciones y particulares.", funcionesAsociadas := ["sujetoAfectadoPorPrescripcionArt2397"] }
  , { unidadId := "art-2398", categoria := .regla_derrotable, resumen := "Susceptibilidad de prescripción adquisitiva de bienes en el comercio salvo excepciones constitucionales.", funcionesAsociadas := ["bienSusceptiblePrescripcionArt2398"] }
  , { unidadId := "art-2399", categoria := .regla_determinista, resumen := "Ineficacia posesoria y prescriptiva de omisión de mera facultad y de actos de mera tolerancia.", funcionesAsociadas := ["generaPrescripcionActoToleradoArt2399"] }
  , { unidadId := "art-2400", categoria := .regla_determinista, resumen := "Accesión de posesiones sucesivas y continuidad posesoria del difunto en la herencia yacente.", funcionesAsociadas := ["continuidadPosesionSucesoriaArt2400"] }
  , { unidadId := "art-2401", categoria := .definicion, resumen := "Definición de posesión no interrumpida como ausencia de interrupción natural o civil.", funcionesAsociadas := ["posesionNoInterrumpidaArt2401"] }
  , { unidadId := "art-2402", categoria := .regla_mixta, resumen := "Efectos de la interrupción natural de primera especie (descuento) y segunda especie (pérdida salvo recobro).", funcionesAsociadas := ["efectoInterrupcionNaturalArt2402"] }
  , { unidadId := "art-2403", categoria := .regla_derrotable, resumen := "Interrupción civil por demanda judicial salvo vicio de citación, desistimiento, absolución o cesación > 3 años.", funcionesAsociadas := ["aniosCesacionPersecucionArt2403", "interrupcionCivilEficazArt2403"] }
  , { unidadId := "art-2404", categoria := .regla_determinista, resumen := "Comunicabilidad de la interrupción de la prescripción entre copropietarios comunes.", funcionesAsociadas := ["interrupcionComuneroAfectaTodosArt2404"] }
  , { unidadId := "art-2405", categoria := .definicion, resumen := "Clasificación de la prescripción adquisitiva en ordinaria y extraordinaria.", funcionesAsociadas := ["ModalidadPrescripcionAdquisitivaArt2405", "esModalidadAdquisitivaArt2405"] }
  , { unidadId := "art-2406", categoria := .regla_determinista, resumen := "Exigencia de segundo título inscrito y cómputo desde su inscripción frente a título inscrito previo.", funcionesAsociadas := ["iniciaPrescripcionContraTituloInscritoArt2406"] }
  , { unidadId := "art-2408", categoria := .regla_determinista, resumen := "Plazos de prescripción ordinaria de 3 años (muebles) y 5 años (raíces), con cómputo 2 a 1 entre ausentes.", funcionesAsociadas := ["aniosPrescripcionOrdinariaMueblesArt2408", "aniosPrescripcionOrdinariaRaicesArt2408", "factorDiasAusentesArt2408", "cumpleTiempoPrescripcionOrdinariaArt2408"] }
  , { unidadId := "art-2409", categoria := .no_operativa, resumen := "Unidad no operativa (estado = inconstitucional documentado en el corpus).", funcionesAsociadas := [] }
  , { unidadId := "art-2412", categoria := .regla_determinista, resumen := "Adquisición de derechos reales y plazo de 15 años para prescripción extraordinaria de herencia.", funcionesAsociadas := ["aniosPrescripcionHerenciaArt2412", "cumplePrescripcionHerenciaArt2412"] }
  , { unidadId := "art-2413", categoria := .regla_determinista, resumen := "Valor de escritura pública de la sentencia de prescripción e inscripción para oponibilidad a terceros.", funcionesAsociadas := ["sentenciaPrescripcionOponibleTercerosArt2413"] }
  , { unidadId := "art-2416", categoria := .regla_determinista, resumen := "Prescripción conjunta de la acción hipotecaria y acciones accesorias con la obligación principal.", funcionesAsociadas := ["accionAccesoriaPrescritaArt2416"] }
  , { unidadId := "art-2417", categoria := .regla_determinista, resumen := "Extinción de la acción reclamatoria de un derecho por prescripción adquisitiva del mismo derecho.", funcionesAsociadas := ["accionExtinguidaPorUsucapionArt2417"] }
  , { unidadId := "art-2418", categoria := .regla_derrotable, resumen := "Interrupción natural por reconocimiento y civil por citación judicial en prescripción extintiva.", funcionesAsociadas := ["prescripcionExtintivaInterrumpidaArt2418"] }
  , { unidadId := "art-2419", categoria := .regla_derrotable, resumen := "Efecto personal de la interrupción entre coacreedores y codeudores salvo solidaridad no renunciada.", funcionesAsociadas := ["interrupcionExtiendeACoobligadosArt2419"] }
  , { unidadId := "art-2420", categoria := .regla_derrotable, resumen := "Suspensión de la prescripción extintiva con tope máximo de 15 años transcurridos.", funcionesAsociadas := ["maxAniosSuspensionExtintivaArt2420", "suspensionExtintivaVigenteArt2420"] }
  , { unidadId := "art-2421", categoria := .regla_derrotable, resumen := "Prescripción en 3 años de honorarios de profesiones liberales fuera del Código del Trabajo.", funcionesAsociadas := ["aniosPrescripcionHonorariosLiberalesArt2421", "prescribioHonorariosLiberalesArt2421"] }
  , { unidadId := "art-2422", categoria := .regla_derrotable, resumen := "Prescripción en 2 años de créditos de mercaderes al menudeo y servicios fuera del Código del Trabajo.", funcionesAsociadas := ["aniosPrescripcionMenudeoYServiciosArt2422", "prescribioCreditoCortoPlazoArt2422"] }
  , { unidadId := "art-2423", categoria := .regla_determinista, resumen := "Improcedencia de suspensión en prescripciones cortas y conversión a Art. 2415 tras interrupción.", funcionesAsociadas := ["regimenTrasInterrupcionCortoPlazoArt2423"] }
  , { unidadId := "art-2424", categoria := .no_operativa, resumen := "Remisión normativa a títulos especiales para otras prescripciones de corto tiempo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .no_operativa, resumen := "Disposición transitoria sin texto operativo vigente en el corpus.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Cláusula formal de vigencia general y nueva numeración codificada.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b22_enajenacion_bienes_hipotecados_irrenunciable_art2317 :
    ∀ (pactoProhibitivo : Bool),
      enajenacionORehipotecaPermitidaArt2317 pactoProhibitivo = true := by
  intro pactoProhibitivo
  rfl

theorem thm_cc_b22_hipoteca_acotada_al_duplo_obligacion_art2333 :
    ∀ (c p : CentavosUSD),
      c.valor > 2 * p.valor →
      hipotecaDentroTopeDuploArt2333 c p = false := by
  intro c p hc
  unfold hipotecaDentroTopeDuploArt2333 cuantiaMaximaHipotecaArt2333 factorMaximoDuploHipotecaArt2333
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b22_transaccion_estado_civil_prohibida_art2352 :
    transaccionEstadoCivilPermitidaArt2352 true = false := by
  rfl

theorem thm_cc_b22_clase_preferente_taxativa_art2373 :
    claseCreditoPrivilegiadoArt2373 .terceraClaseHipotecaria = false ∧
    claseCreditoPrivilegiadoArt2373 .quintaClaseSinPreferencia = false := by
  constructor <;> rfl

theorem thm_cc_b22_juez_no_declara_prescripcion_de_oficio_art2393 :
    juezPuedeDeclararPrescripcionArt2393 false = false := by
  rfl

theorem thm_cc_b22_suspension_extintiva_cesa_a_los_15_anios_art2420 :
    ∀ (p : Bool) (n : Nat),
      n ≥ 15 → suspensionExtintivaVigenteArt2420 p ⟨n⟩ = false := by
  intro p n hn
  unfold suspensionExtintivaVigenteArt2420 maxAniosSuspensionExtintivaArt2420
  cases p
  · rfl
  · simp only [Bool.true_and, decide_eq_false_iff_not]
    omega

theorem thm_cc_b22_prescripcion_herencia_exige_15_anios_art2412 :
    ∀ (n : Nat),
      n < 15 → cumplePrescripcionHerenciaArt2412 ⟨n⟩ = false := by
  intro n hn
  unfold cumplePrescripcionHerenciaArt2412 aniosPrescripcionHerenciaArt2412
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b22_corto_plazo_excluido_si_rige_codigo_trabajo_art2421_2422 :
    ∀ (a : Anios),
      prescribioHonorariosLiberalesArt2421 a true = false ∧
      prescribioCreditoCortoPlazoArt2422 a true = false := by
  intro a
  constructor <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    constitucionHipotecaYSinAccionPersonalArt2316 true true true false = (true, false) ∧
    constitucionHipotecaYSinAccionPersonalArt2316 true true true true = (true, true) ∧
    enajenacionORehipotecaPermitidaArt2317 true = true ∧
    hipotecaDerechoLimitadoArt2318 true = true ∧
    hipotecaDerechoLimitadoArt2318 false = false ∧
    subsistenciaHipotecaComuneroTrasParticionArt2319 false true = true ∧
    subsistenciaHipotecaComuneroTrasParticionArt2319 false false = false ∧
    bienHipotecableArt2320 .bienRaizEnPropiedad = true ∧
    bienHipotecableArt2320 .nave = true ∧
    bienHipotecableArt2320 .bienMuebleOrdinario = false ∧
    inscribibleInmuebleFuturoArt2321 true = true ∧
    inscribibleInmuebleFuturoArt2321 false = false ∧
    hipotecaCubreMuebleAccesionArt2322 true false = true ∧
    hipotecaCubreMuebleAccesionArt2322 true true = false ∧
    hipotecaCubreAumentosYMejorasArt2323 true = true ∧
    hipotecaCubreRentasYSegurosArt2324 true false = true ∧
    excluidoDeHipotecaUsufructoOMinasArt2325 true false = true ∧
    facultadesRealizacionHipotecaArt2326 true = true ∧
    accionPersonalComplementariaSinPreferenciaArt2327 true false = (true, false) ∧
    puedeRecobrarFincaAbandonadaArt2328 false true = true ∧
    puedeRecobrarFincaAbandonadaArt2328 true true = false ∧
    remedioDeterioroFincaHipotecadaArt2329 true false true = .pagoInmediatoDeudaLiquida ∧
    remedioDeterioroFincaHipotecadaArt2329 true false false = .providenciasConservativas ∧
    procedePersecucionContraTercerAdquirenteArt2330 true false = true ∧
    procedePersecucionContraTercerAdquirenteArt2330 true true = false ∧
    regimenTercerPoseedorHipotecaArt2331 true = (false, true) ∧
    regimenFianzaHipotecariaArt2332 false = (false, false) ∧
    hipotecaDentroTopeDuploArt2333 ⟨1999⟩ ⟨1000⟩ = true ∧
    hipotecaDentroTopeDuploArt2333 ⟨2000⟩ ⟨1000⟩ = true ∧
    hipotecaDentroTopeDuploArt2333 ⟨2001⟩ ⟨1000⟩ = false ∧
    inscripcionHipotecaCompletaArt2334 ⟨true, true, true, true, true⟩ = true ∧
    inscripcionHipotecaCompletaArt2334 ⟨true, false, true, true, true⟩ = false ∧
    inscripcionHipotecaSaneadaArt2335 true true false = true ∧
    inscripcionHipotecaSaneadaArt2335 true true true = false ∧
    hipotecaExtinguidaArt2336 .extincionObligacionPrincipal true = true ∧
    hipotecaExtinguidaArt2336 .llegadaDiaTermino false = false := by
  decide

example :
    esContratoAnticresisValidoArt2337 ⟨true, true, true⟩ = true ∧
    esContratoAnticresisValidoArt2337 ⟨false, true, true⟩ = false ∧
    legitimadoConstituirAnticresisArt2338 false true = true ∧
    anticresisPerfeccionadaArt2339 true = true ∧
    oponibilidadAnticresisArt2340 false = (false, true) ∧
    oponibilidadAnticresisArt2340 true = (false, false) ∧
    acumulacionHipotecaAnticresisValidaArt2341 true = true ∧
    regimenConservacionYMejorasAnticresisArt2342 true = true ∧
    pactoAnticreticoValidoArt2343 false true = (true, true) ∧
    pactoAnticreticoValidoArt2343 true true = (false, true) ∧
    imputacionFrutosPrimeroInteresesArt2344 ⟨500⟩ ⟨300⟩ = (⟨300⟩, ⟨200⟩) ∧
    excesoFrutosImputableCapitalArt2345 ⟨700⟩ ⟨500⟩ = ⟨200⟩ ∧
    restitucionAnticresisProcedenteArt2346 true true false = true ∧
    restitucionAnticresisProcedenteArt2346 true false false = false ∧
    esTransaccionValidaArt2348 true true true = true ∧
    esTransaccionValidaArt2348 true false true = false ∧
    capazParaTransigirArt2349 true = true ∧
    poderEspecialTransigirValidoArt2350 true true = true ∧
    poderEspecialTransigirValidoArt2350 true false = false ∧
    transaccionAccionCivilDelitoValidaArt2351 true = true ∧
    transaccionEstadoCivilPermitidaArt2352 false = true ∧
    transaccionEstadoCivilPermitidaArt2352 true = false ∧
    transaccionAlimentosFuturosValidaArt2353 true true = true ∧
    transaccionAlimentosFuturosValidaArt2353 false true = false ∧
    transaccionObjetoExistenteYPropioArt2354 true true = true ∧
    transaccionObjetoExistenteYPropioArt2354 false true = false ∧
    transaccionViciadaFalsificacionDoloViolenciaArt2355 false true false = true ∧
    transaccionViciadaFalsificacionDoloViolenciaArt2355 false false false = false ∧
    transaccionSobreTituloNuloValidaArt2356 true true = true ∧
    transaccionSobreTituloNuloValidaArt2356 true false = false ∧
    transaccionTrasCosaJuzgadaNulaArt2357 true true = true ∧
    efectosErrorPersonaTransaccionArt2358 true true = (true, false) ∧
    transaccionNulaPorErrorObjetoArt2359 true = true ∧
    efectoErrorCalculoTransaccionArt2360 true = (false, true) ∧
    procedeRescisionPorTitulosDesconocidosArt2361 true false false = true ∧
    procedeRescisionPorTitulosDesconocidosArt2361 true true false = false ∧
    transaccionCosaJuzgadaFirmeArt2362 false = true ∧
    efectoRelativoTransaccionPluralArt2363 false true = true ∧
    renunciaGeneralCubrePretensionArt2364 true = true ∧
    exigiblePenaYCumplimientoTransaccionArt2365 true true = true ∧
    derechoPosteriorAfectadoPorTransaccionArt2366 true = false := by
  decide

example :
    bienEjecutablePorAcreedorArt2367 false = true ∧
    bienEjecutablePorAcreedorArt2367 true = false ∧
    bienSubrogableOExcluidoEnConcursoArt2368 false false true = true ∧
    bienSubrogableOExcluidoEnConcursoArt2368 false true true = false ∧
    actoDeudorTrasCesionOConcursoValidoArt2369 true = false ∧
    procedeRescisionPaulianaConcursalArt2370 true true true true ⟨0⟩ = true ∧
    procedeRescisionPaulianaConcursalArt2370 true true true true ⟨1⟩ = false ∧
    procedeRescisionPaulianaConcursalArt2370 true true true true ⟨2⟩ = false ∧
    distribucionSinPreferenciaArt2371 ⟨1000⟩ ⟨800⟩ = true ∧
    distribucionSinPreferenciaArt2371 ⟨700⟩ ⟨800⟩ = false ∧
    preferenciaTransmisibleArt2372 .hipoteca true = true ∧
    claseCreditoPrivilegiadoArt2373 .primeraClase = true ∧
    claseCreditoPrivilegiadoArt2373 .segundaClase = true ∧
    claseCreditoPrivilegiadoArt2373 .cuartaClase = true ∧
    calificaCreditoPrimeraClaseArt2374 .gastosUltimaEnfermedad ⟨5⟩ false = true ∧
    calificaCreditoPrimeraClaseArt2374 .gastosUltimaEnfermedad ⟨6⟩ false = true ∧
    calificaCreditoPrimeraClaseArt2374 .gastosUltimaEnfermedad ⟨7⟩ false = false ∧
    calificaCreditoPrimeraClaseArt2374 .gastosUltimaEnfermedad ⟨7⟩ true = true ∧
    calificaCreditoPrimeraClaseArt2374 .articulosSubsistenciaUltimosTresMeses ⟨2⟩ false = true ∧
    calificaCreditoPrimeraClaseArt2374 .articulosSubsistenciaUltimosTresMeses ⟨3⟩ false = true ∧
    calificaCreditoPrimeraClaseArt2374 .articulosSubsistenciaUltimosTresMeses ⟨4⟩ false = false ∧
    rangoCausalPrimeraClaseArt2375 .costasJudicialesInteresComun = 1 ∧
    rangoCausalPrimeraClaseArt2375 .expensasFuneralesDeudorDifunto = 2 ∧
    rangoCausalPrimeraClaseArt2375 .gastosUltimaEnfermedad = 3 ∧
    rangoCausalPrimeraClaseArt2375 .derechosEstadoPorPeculado = 4 ∧
    rangoCausalPrimeraClaseArt2375 .creditosLaboralesEmpleador = 5 ∧
    rangoCausalPrimeraClaseArt2375 .alimentosMenores = 6 ∧
    rangoCausalPrimeraClaseArt2375 .aportesYCreditosIESS = 7 ∧
    rangoCausalPrimeraClaseArt2375 .derechosEstadoLeyesEspecialesBNF = 8 ∧
    rangoCausalPrimeraClaseArt2375 .articulosSubsistenciaUltimosTresMeses = 9 ∧
    ordenPrelacionPrimeraClaseArt2375 .costasJudicialesInteresComun .expensasFuneralesDeudorDifunto = true ∧
    ordenPrelacionPrimeraClaseArt2375 .derechosEstadoPorPeculado .gastosUltimaEnfermedad = false ∧
    ordenPrelacionPrimeraClaseArt2375 .creditosLaboralesEmpleador .alimentosMenores = true ∧
    ordenPrelacionPrimeraClaseArt2375 .aportesYCreditosIESS .derechosEstadoLeyesEspecialesBNF = true ∧
    ordenPrelacionPrimeraClaseArt2375 .derechosEstadoLeyesEspecialesBNF .articulosSubsistenciaUltimosTresMeses = true ∧
    calificaCreditoSegundaClaseArt2376 .acreedorPrendarioSobrePrenda true true = true ∧
    prelacionSegundaVsPrimeraSobreEspecieArt2378 true = true ∧
    ordenPrelacionHipotecariaArt2379 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ 1 2 = true ∧
    afectaFincaHipotecadaPorPrimeraClaseArt2380 true false = true ∧
    ejecucionHipotecariaAnticipadaPermitidaArt2381 true = true ∧
    calificaCreditoCuartaClaseArt2382 .pupilosContraTutoresOCuradores true = true ∧
    ordenPrelacionCuartaClaseArt2383 ⟨2020, 5, 1⟩ ⟨2021, 5, 1⟩ = true ∧
    alcancePreferenciaCuartaClaseArt2384 true false = true ∧
    confesionAisladaPruebaContraAcreedoresArt2385 true = false ∧
    procedePagoCuartaClaseArt2386 true false = true ∧
    alcancePreferenciaEnHerederoArt2387 true false = false ∧
    prefiereACreditoPublicoArt2388 false false false true = true ∧
    pagoQuintaClaseAProrrataArt2389 true = true ∧
    deficitPasaAQuintaClaseArt2390 ⟨1000⟩ ⟨650⟩ = ⟨350⟩ ∧
    preferenciaInteresesIgualCapitalArt2391 .terceraClaseHipotecaria = .terceraClaseHipotecaria := by
  decide

example :
    cumpleDefinicionPrescripcionArt2392 .adquisitiva true true true = true ∧
    juezPuedeDeclararPrescripcionArt2393 true = true ∧
    renunciaPrescripcionValidaArt2394 true = true ∧
    renunciaPrescripcionValidaArt2394 false = false ∧
    capazRenunciarPrescripcionArt2395 true = true ∧
    fiadorPuedeOponerPrescripcionRenunciadaArt2396 true true = true ∧
    sujetoAfectadoPorPrescripcionArt2397 true = true ∧
    bienSusceptiblePrescripcionArt2398 true false = true ∧
    bienSusceptiblePrescripcionArt2398 true true = false ∧
    generaPrescripcionActoToleradoArt2399 true = false ∧
    continuidadPosesionSucesoriaArt2400 false true = true ∧
    posesionNoInterrumpidaArt2401 false false = true ∧
    efectoInterrupcionNaturalArt2402 false true true = true ∧
    efectoInterrupcionNaturalArt2402 false true false = false ∧
    interrupcionCivilEficazArt2403 true false false ⟨2⟩ = true ∧
    interrupcionCivilEficazArt2403 true false false ⟨3⟩ = true ∧
    interrupcionCivilEficazArt2403 true false false ⟨4⟩ = false ∧
    interrupcionComuneroAfectaTodosArt2404 true true = true ∧
    esModalidadAdquisitivaArt2405 .ordinaria = true ∧
    iniciaPrescripcionContraTituloInscritoArt2406 true false = false ∧
    iniciaPrescripcionContraTituloInscritoArt2406 true true = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨2⟩ ⟨0⟩ = false ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨3⟩ ⟨0⟩ = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨4⟩ ⟨0⟩ = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 true ⟨4⟩ ⟨0⟩ = false ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 true ⟨5⟩ ⟨0⟩ = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 true ⟨6⟩ ⟨0⟩ = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨0⟩ ⟨5⟩ = false ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨0⟩ ⟨6⟩ = true ∧
    cumpleTiempoPrescripcionOrdinariaArt2408 false ⟨0⟩ ⟨7⟩ = true ∧
    cumplePrescripcionHerenciaArt2412 ⟨14⟩ = false ∧
    cumplePrescripcionHerenciaArt2412 ⟨15⟩ = true ∧
    cumplePrescripcionHerenciaArt2412 ⟨16⟩ = true ∧
    sentenciaPrescripcionOponibleTercerosArt2413 true true = true ∧
    accionAccesoriaPrescritaArt2416 true = true ∧
    accionExtinguidaPorUsucapionArt2417 true = true ∧
    prescripcionExtintivaInterrumpidaArt2418 true false = true ∧
    interrupcionExtiendeACoobligadosArt2419 true false = true ∧
    suspensionExtintivaVigenteArt2420 true ⟨14⟩ = true ∧
    suspensionExtintivaVigenteArt2420 true ⟨15⟩ = false ∧
    suspensionExtintivaVigenteArt2420 true ⟨16⟩ = false ∧
    prescribioHonorariosLiberalesArt2421 ⟨2⟩ false = false ∧
    prescribioHonorariosLiberalesArt2421 ⟨3⟩ false = true ∧
    prescribioHonorariosLiberalesArt2421 ⟨4⟩ false = true ∧
    prescribioCreditoCortoPlazoArt2422 ⟨1⟩ false = false ∧
    prescribioCreditoCortoPlazoArt2422 ⟨2⟩ false = true ∧
    prescribioCreditoCortoPlazoArt2422 ⟨3⟩ false = true ∧
    regimenTrasInterrupcionCortoPlazoArt2423 true false = (false, true) := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque22
