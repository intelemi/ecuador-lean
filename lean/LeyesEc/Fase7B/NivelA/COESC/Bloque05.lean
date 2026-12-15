import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque05

Formalización granular integral de las 113 unidades del Bloque05 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Libro III, Título III, Cap. VI, Sec. VIII: Indicaciones de procedencia (Arts. 455–458)
- Libro III, Título III, Cap. VI, Sec. IX: Signos distintivos notoriamente conocidos, factores,
  prescripción de 5 años salvo mala fe, dominios y cancelación (Arts. 459–470)
- Libro III, Título IV: Obtenciones vegetales — ámbito, exclusiones, requisitos (novedad 1/4/6 años,
  distinción, homogeneidad, estabilidad, denominación), prioridad 12 meses, duración 18/15 años,
  derechos del obtentor, privilegio del agricultor, agotamiento, licencias, nulidad, tasas anuales
  (4 meses + 6 meses de gracia), libre disponibilidad y licencias obligatorias (Arts. 471–505)
- Libro III, Título V: Información no divulgada y datos de prueba — exclusividad de 5 años
  farmacéuticos y 10 años químico-agrícolas, acceso por interés público/emergencia (Arts. 506–510)
- Libro III, Título VI: Conocimientos tradicionales — legítimos poseedores, prohibición absoluta a
  personas jurídicas, subrogación estatal excepcional, CT compartidos, depósito voluntario sin
  formalidad constitutiva, consentimiento previo libre e informado, contratos en lengua materna,
  jurisdicción ecuatoriana y Consejo Consultivo (Arts. 511, 513–537)
- Libro III, Título VII, Caps. I–III: Observancia de derechos intelectuales — litispendencia,
  reconvención conexa, inversión de carga probatoria, procedimiento sumario judicial, observancia
  negativa, tutela administrativa (48 h cautelares, 24 h allanamiento, 15 días prueba/información),
  sanciones de clausura (3–7 días) o multa (1,5–142 SBU) y uso estatal (Arts. 538–572).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-455", "art-456", "art-457", "art-458", "art-459", "art-460", "art-461", "art-462"
  , "art-463", "art-464", "art-465", "art-466", "art-467", "art-468", "art-469", "art-470"
  , "art-471", "art-472", "art-473", "art-474", "art-475", "art-476", "art-477", "art-478"
  , "art-479", "art-480", "art-481", "art-482", "art-483", "art-484", "art-485", "art-486"
  , "art-487", "art-488", "art-489", "art-490", "art-491", "art-492", "art-493", "art-494"
  , "art-495", "art-496", "art-497", "art-498", "art-499", "art-500", "art-501", "art-502"
  , "art-503", "art-504", "art-505", "art-506", "art-507", "art-508", "art-509", "art-510"
  , "art-511", "art-513", "art-514", "art-515", "art-516", "art-517", "art-518", "art-519"
  , "art-520", "art-521", "art-522", "art-523", "art-524", "art-525", "art-526", "art-527"
  , "art-528", "art-529", "art-530", "art-531", "art-532", "art-533", "art-534", "art-535"
  , "art-536", "art-537", "art-538", "art-539", "art-542", "art-543", "art-544", "art-545"
  , "art-546", "art-547", "art-548", "art-549", "art-550", "art-551", "art-552", "art-554"
  , "art-555", "art-556", "art-557", "art-558", "art-559", "art-560", "art-561", "art-562"
  , "art-564", "art-565", "art-566", "art-567", "art-568", "art-569", "art-570", "art-571"
  , "art-572"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Décimas de Salario Básico Unificado (`15` = 1,5 SBU; `1420` = 142,0 SBU). -/
structure DecimasSBU where
  decimas : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Art. 459 COESC: ámbito territorial o convencional de reconocimiento del signo notorio. -/
inductive AmbitoNotoriedadArt459 where
  | pais
  | convenioParis
  | adpic
  | tratadoPropiedadIndustrial
  deriving DecidableEq, Repr, BEq

/-- Art. 462 COESC: sectores pertinentes de referencia para declarar notoriedad. -/
inductive SectorPertinenteArt462 where
  | consumidoresRealesOPotenciales
  | circulosEmpresarialesGiro
  deriving DecidableEq, Repr, BEq

/-- Art. 465 COESC: efectos prohibidos frente a productos o servicios diferentes. -/
inductive EfectoUsoNotorioDiferenteArt465 where
  | riesgoConfusionOAsociacion
  | danoDilucionValorComercial
  | aprovechamientoInjustoPrestigio
  deriving DecidableEq, Repr, BEq

/-- Art. 469 COESC: remedio administrativo sobre nombre de dominio o correo electrónico. -/
inductive RemedioDominioNotorioArt469 where
  | cancelacion
  | modificacion
  | transferenciaAlTitular
  deriving DecidableEq, Repr, BEq

/-- Art. 475 COESC: supuestos taxativos en que la venta o entrega no destruye la novedad. -/
inductive ExcepcionNovedadArt475 where
  | actoIlicitoOAbuso
  | acuerdoTransferenciaSinExplotacion
  | incrementoExistenciasBajoControl
  | pruebasPequenaEscala
  | productoSecundarioSinIdentificacion
  | obligacionLegalOAmbiental
  deriving DecidableEq, Repr, BEq

/-- Art. 485 COESC: categoría biológica de la variedad vegetal para duración del derecho. -/
inductive CategoriaVariedadDuracionArt485 where
  | vid
  | arbolForestal
  | arbolFrutal
  | arbolOrnamental
  | portainjertoDeVidOArbol
  | otraVariedad
  deriving DecidableEq, Repr, BEq

/-- Art. 499 COESC: estado de vigencia del derecho de obtentor según pago de tasa anual. -/
inductive EstadoTasaObtentorArt499 where
  | vigentePagoOportuno
  | vigentePorPagoAdelantado
  | vigenteEnPlazoGracia
  | caducadoDePlenoDerecho
  deriving DecidableEq, Repr, BEq

/-- Art. 500 COESC: causales declaradas para libre disponibilidad de una variedad protegida. -/
inductive CausalLibreDisponibilidadArt500 where
  | interesPublico
  | emergencia
  | seguridadNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 509 COESC: tipo de producto con nueva entidad química para exclusividad de datos. -/
inductive TipoProductoNEQArt509 where
  | farmaceutico
  | quimicoAgricola
  deriving DecidableEq, Repr, BEq

/-- Art. 513 COESC: colectivos reconocidos como legítimos poseedores en el territorio nacional. -/
inductive ColectivoLegitimoPoseedorArt513 where
  | comunidadIndigena
  | puebloIndigena
  | nacionalidadIndigena
  | puebloAfroecuatoriano
  | puebloMontubio
  | comunaLegalmenteReconocida
  deriving DecidableEq, Repr, BEq

/-- Art. 521 COESC: categorías del patrimonio colectivo de conocimientos tradicionales. -/
inductive CategoriaConocimientoTradicionalArt521 where
  | metodosTerapeuticosAncestrales
  | extractosBiologicosMedicina
  | compuestosBiologicosAlimenticiosCosmeticos
  | productosNaturalesAgropecuariosCazaPesca
  | practicasSiembraSemillasAgropecuarias
  | expresionesCulturalesTangibles
  | expresionesCulturalesIntangibles
  deriving DecidableEq, Repr, BEq

/-- Art. 536 COESC: integración del Consejo Consultivo de Conocimientos Tradicionales. -/
inductive MiembroConsejoCTArt536 where
  | representanteNacionalidadesIndigenas
  | representantePueblosAfroecuatorianos
  | representantePueblosMontubios
  | representanteInstitucionesEducacionSuperior
  deriving DecidableEq, Repr, BEq

/-- Art. 560 COESC: medidas administrativas que puede ordenar la autoridad de DI. -/
inductive MedidaAdminPIArt560 where
  | inspeccion
  | requerimientoInformacion
  | sancionInfraccion
  | providenciaPreventivaCOGEP
  deriving DecidableEq, Repr, BEq

/-- Art. 565 COESC: catálogo de medidas cautelares administrativas. -/
inductive MedidaCautelarAdminArt565 where
  | ceseInmediatoActos
  | retiroCircuitosComerciales
  | suspensionComunicacionDigital
  | suspensionServiciosPortalWeb
  | suspensionImportacionExportacion
  | cierreTemporalEstablecimiento
  | otraMedidaRazonableSinAfectarTerceros
  deriving DecidableEq, Repr, BEq

/-- Art. 569 COESC: modalidad sancionatoria administrativa por infracción de PI. -/
inductive SancionAdminPIArt569 where
  | clausura (dias : Dias)
  | multa (monto : DecimasSBU)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes y funciones ejecutables por artículo / grupo coherente
-- ============================================================================

-- Arts. 455–457: Indicaciones de procedencia
def esIndicacionProcedenciaArt455 (designaOEvoqueLugar : Bool) : Bool :=
  designaOEvoqueLugar

def usoIndicacionProcedenciaLicitoArt456
    (usoEnComercioOProducto enPublicidadODocComercial esFalsaOEnganosa induceConfusion : Bool) : Bool :=
  (usoEnComercioOProducto || enPublicidadODocComercial) && !(esFalsaOEnganosa || induceConfusion)

def usoNombreDomicilioOtroOrigenLicitoArt457
    (indicaLugarFabricacion caracteresSuficientementeDestacados evitaErrorOrigen : Bool) : Bool :=
  indicaLugarFabricacion && caracteresSuficientementeDestacados && evitaErrorOrigen

-- Arts. 459–465, 468–470: Signos distintivos notoriamente conocidos
def signoReconocidoNotorioArt459 (ambito : AmbitoNotoriedadArt459) (reconocidoSectorPertinente : Bool) : Bool :=
  match ambito with
  | .pais | .convenioParis | .adpic | .tratadoPropiedadIndustrial => reconocidoSectorPertinente

def negativaNotoriedadImprocedenteArt461
    (unicoMotivoNoRegistro unicoMotivoNoUsoPais unicoMotivoNoNotorioExtranjero : Bool) : Bool :=
  unicoMotivoNoRegistro || unicoMotivoNoUsoPais || unicoMotivoNoNotorioExtranjero

def sectorPertinenteSuficienteArt462 (sector : SectorPertinenteArt462) (conocidoEnSector : Bool) : Bool :=
  match sector with
  | .consumidoresRealesOPotenciales | .circulosEmpresarialesGiro => conocidoEnSector

def solicitudNotoriedadAdmisibleArt463
    (enRecursoOrdinario alegadaEnImpugnada alegacionExpresa pruebasAdjuntas tasaPagada : Bool) : Bool :=
  if enRecursoOrdinario then alegadaEnImpugnada && tasaPagada
  else alegacionExpresa && pruebasAdjuntas && tasaPagada

def proteccionNotorioFrenteSignoPrevioArt464
    (usadoORegistradoAntesNotoriedad malaFe : Bool) : Bool :=
  if usadoORegistradoAntesNotoriedad then malaFe else true

def puedeImpedirUsoSignoNotorioArt465
    (sinConsentimiento productosSimilares susceptibleConfusion : Bool)
    (efectoDiferente : Option EfectoUsoNotorioDiferenteArt465) : Bool :=
  if !sinConsentimiento then false
  else if productosSimilares then susceptibleConfusion
  else efectoDiferente.isSome

def prescripcionAccionNotorioAniosArt468 : Anios := ⟨5⟩

def accionUsoNotorioEnTiempoArt468 (aniosDesdeConocimiento : Anios) (iniciadoDeMalaFe : Bool) : Bool :=
  if iniciadoDeMalaFe then true
  else aniosDesdeConocimiento.valor ≤ prescripcionAccionNotorioAniosArt468.valor

def ordenDominioNotorioProcedeArt469
    (inscritoIndebidamenteNoAutorizado generaEfectosArt465 : Bool)
    (remedio : RemedioDominioNotorioArt469) : Bool :=
  match remedio with
  | .cancelacion | .modificacion | .transferenciaAlTitular =>
    inscritoIndebidamenteNoAutorizado && generaEfectosArt465

def cancelacionMarcaPorNotoriedadProcedeArt470
    (peticionTitularLegitimo identicaOSimilar declaradaNotoriaAlSolicitar : Bool) : Bool :=
  peticionTitularLegitimo && identicaOSimilar && declaradaNotoriaAlSolicitar

-- Arts. 471–480, 483, 485–504: Obtenciones vegetales
def variedadProtegibleArt471
    (cultivoProhibidoSaludOAlimentariaOAmbiental silvestreNaturalONativa
     meroDescubrimiento esMutacionNaturalSeleccionada cumpleDHE
     simbiosisLargoPlazo requierePermisoGenetico tienePermisoGenetico : Bool) : Bool :=
  if cultivoProhibidoSaludOAlimentariaOAmbiental then false
  else if silvestreNaturalONativa || simbiosisLargoPlazo then false
  else if meroDescubrimiento && !(esMutacionNaturalSeleccionada && cumpleDHE) then false
  else if requierePermisoGenetico && !tienePermisoGenetico then false
  else cumpleDHE

def cumpleRequisitosObtentorArt472
    (nueva distinta homogenea estable tieneDenominacionGenerica
     alMenosUnCaracterAgronomicoDiferencial : Bool) : Bool :=
  nueva && distinta && homogenea && estable && tieneDenominacionGenerica && alMenosUnCaracterAgronomicoDiferencial

def notificacionOGMObligatoriaArt473 (comprendidaNormativaOGM informoOrganismosCompetentes : Bool) : Bool :=
  if comprendidaNormativaOGM then informoOrganismosCompetentes else true

def plazoNovedadPaisAniosArt474 : Anios := ⟨1⟩
def plazoNovedadExtranjeroGeneralAniosArt474 : Anios := ⟨4⟩
def plazoNovedadExtranjeroArbolesVidesAniosArt474 : Anios := ⟨6⟩

def variedadConservaNovedadArt474
    (explotadaEnPais : Bool) (aniosExplotacionPais : Anios)
    (explotadaEnExtranjero : Bool) (aniosExplotacionExtranjero : Anios)
    (esArbolOVid : Bool) : Bool :=
  let pierdeEnPais := explotadaEnPais && aniosExplotacionPais.valor ≥ plazoNovedadPaisAniosArt474.valor
  let limiteExt :=
    if esArbolOVid then plazoNovedadExtranjeroArbolesVidesAniosArt474.valor
    else plazoNovedadExtranjeroGeneralAniosArt474.valor
  let pierdeEnExt := explotadaEnExtranjero && aniosExplotacionExtranjero.valor ≥ limiteExt
  !(pierdeEnPais || pierdeEnExt)

def excepcionConservaNovedadArt475 (supuesto : ExcepcionNovedadArt475) (condicionesCumplidas : Bool) : Bool :=
  match supuesto with
  | .actoIlicitoOAbuso
  | .acuerdoTransferenciaSinExplotacion
  | .incrementoExistenciasBajoControl
  | .pruebasPequenaEscala
  | .productoSecundarioSinIdentificacion
  | .obligacionLegalOAmbiental => condicionesCumplidas

def variedadEsDistintaArt476 (diferenciaClaraDeNotoriasALaSolicitud : Bool) : Bool :=
  diferenciaClaraDeNotoriasALaSolicitud

def variedadEsEstableArt478 (caracteresInalteradosPorCiclo : Bool) : Bool :=
  caracteresInalteradosPorCiclo

def denominacionVariedadConformeArt479
    (designacionGenericaLibre mismaDenominacionUPOV impedimentoLegalOPrevio
     facilmenteReconocibleConMarca : Bool) : Bool :=
  designacionGenericaLibre && (mismaDenominacionUPOV || impedimentoLegalOPrevio) && facilmenteReconocibleConMarca

def titularidadObtentorValidaArt480 (esObtentorODerechohabiente esCotitularEnComun : Bool) : Bool :=
  esObtentorODerechohabiente || esCotitularEnComun

def plazoPrioridadObtentorMesesArt483 : Meses := ⟨12⟩

def prioridadObtentorValidaArt483
    (paisUPOVCANOReciprocidad : Bool) (mesesDesdePrimera : Meses)
    (reivindicaFechaNumeroOficinaInstrumento : Bool) : Bool :=
  paisUPOVCANOReciprocidad &&
  mesesDesdePrimera.valor ≤ plazoPrioridadObtentorMesesArt483.valor &&
  reivindicaFechaNumeroOficinaInstrumento

def duracionObtentorVidesArbolesAniosArt485 : Anios := ⟨18⟩
def duracionObtentorOtrasVariedadesAniosArt485 : Anios := ⟨15⟩

def plazoDuracionObtentorAniosArt485
    (cat : CategoriaVariedadDuracionArt485)
    (comercializadaEnPais : Bool) (aniosRestantesPrimerRegistroOrigen : Anios) : Anios :=
  let plazoBase :=
    match cat with
    | .vid | .arbolForestal | .arbolFrutal | .arbolOrnamental | .portainjertoDeVidOArbol =>
      duracionObtentorVidesArbolesAniosArt485
    | .otraVariedad => duracionObtentorOtrasVariedadesAniosArt485
  if !comercializadaEnPais then ⟨min plazoBase.valor aniosRestantesPrimerRegistroOrigen.valor⟩
  else plazoBase

def mantieneMaterialVariedadArt486 (duranteVigencia mantieneYRepone : Bool) : Bool :=
  if duranteVigencia then mantieneYRepone else true

def actoOrnamentalRequiereAutorizacionArt487
    (sobreMaterialReproduccion sobrePlantaEnteraDeMaterialNoAutorizado
     titularPudoEjercerEnMaterial usoComercialOrnamental : Bool) : Bool :=
  sobreMaterialReproduccion || usoComercialOrnamental ||
  (sobrePlantaEnteraDeMaterialNoAutorizado && !titularPudoEjercerEnMaterial)

def actoObtentorRequiereAutorizacionArt488
    (produccionComercialMaterial puestaEnVentaMaterial comercializacionMaterial
     sobreProductoCosechaNoAutorizado titularPudoEjercerEnMaterial : Bool) : Bool :=
  produccionComercialMaterial || puestaEnVentaMaterial || comercializacionMaterial ||
  (sobreProductoCosechaNoAutorizado && !titularPudoEjercerEnMaterial)

def privilegioAgricultorNoLesionaArt489
    (esFruticolaOrnamentalOForestalComercial usoPropio
     ventaIntercambioSinLucroAlimento practicaAncestralSemillasSinLucro : Bool) : Bool :=
  if esFruticolaOrnamentalOForestalComercial then false
  else usoPropio || ventaIntercambioSinLucroAlimento || practicaAncestralSemillasSinLucro

def excepcionGeneralObtentorAplicaArt490
    (ambitoPrivadoNoComercial experimentacion ensenanzaOInvestigacion
     obtenerNuevaVariedad intercambioAgricultoresSinFinComercialRespetaNormas : Bool) : Bool :=
  ambitoPrivadoNoComercial || experimentacion || ensenanzaOInvestigacion ||
  obtenerNuevaVariedad || intercambioAgricultoresSinFinComercialRespetaNormas

def intercambioSemillasSinMarcaPermitidoArt491
    (entreAgricultoresMultiplicacion extiendeAMarcaONombreComercial respetaNormasMovilizacion : Bool) : Bool :=
  entreAgricultoresMultiplicacion && !extiendeAMarcaONombreComercial && respetaNormasMovilizacion

def derechoObtentorAgotadoArt492
    (introducidoComercioConConsentimiento nuevaReproduccionParaComercializar
     exportacionAPaisSinProteccion destinadoAConsumo : Bool) : Bool :=
  if !introducidoComercioConConsentimiento then false
  else if nuevaReproduccionParaComercializar then false
  else if exportacionAPaisSinProteccion && !destinadoAConsumo then false
  else true

def transferenciaLicenciaObtentorSurtEfectoArt493 (constaPorEscrito inscritaEnAutoridadDI : Bool) : Bool :=
  constaPorEscrito && inscritaEnAutoridadDI

def contratoObtentorInscribibleArt494
    (cumpleRegimenComunYCompetencia esSublicencia autorizacionExpresaTitular
     regaliaProporcionalUsoVigente : Bool) : Bool :=
  cumpleRegimenComunYCompetencia &&
  (!esSublicencia || autorizacionExpresaTitular) &&
  regaliaProporcionalUsoVigente

def notificacionDomicilioRegistradoValidaArt495 (conformeDatosRegistro : Bool) : Bool :=
  conformeDatosRegistro

def procedeCancelacionObtentorArt496
    (perdioHomogeneidadOEstabilidad incumplioDocsOReposicionEnPlazo
     denominacionImprocedenteSinNuevaEnPlazo : Bool) : Bool :=
  perdioHomogeneidadOEstabilidad || incumplioDocsOReposicionEnPlazo || denominacionImprocedenteSinNuevaEnPlazo

def renunciaObtentorSurteEfectoArt497 (declaracionAnteAutoridadDI presentada : Bool) : Bool :=
  declaracionAnteAutoridadDI && presentada

def procedeNulidadObtentorArt498
    (incumplioRequisitosAlConceder otorgadoSinDerecho faltoContratoAccesoGenetico
     causalNulidadAdmin datosFalsosOViolacionSustancial : Bool) : Bool :=
  incumplioRequisitosAlConceder || otorgadoSinDerecho || faltoContratoAccesoGenetico ||
  causalNulidadAdmin || datosFalsosOViolacionSustancial

def mesesPagoOportunoTasaArt499 : Meses := ⟨4⟩
def mesesGraciaTasaArt499 : Meses := ⟨6⟩

def estadoTasaAnualObtentorArt499
    (pagadaPorAdelantado : Bool) (mesDelAnioPago : Meses) (pagoConRecargo : Bool) : EstadoTasaObtentorArt499 :=
  if pagadaPorAdelantado then .vigentePorPagoAdelantado
  else if mesDelAnioPago.valor ≥ 1 && mesDelAnioPago.valor ≤ mesesPagoOportunoTasaArt499.valor then .vigentePagoOportuno
  else if mesDelAnioPago.valor > mesesPagoOportunoTasaArt499.valor &&
          mesDelAnioPago.valor ≤ mesesPagoOportunoTasaArt499.valor + mesesGraciaTasaArt499.valor &&
          pagoConRecargo then .vigenteEnPlazoGracia
  else .caducadoDePlenoDerecho

def libreDisponibilidadObtentorValidaArt500
    (decretoOResolucionMinisterial : Bool) (_causal : CausalLibreDisponibilidadArt500)
    (audienciaEInformePericial compensacionEquitativaFijada : Bool) : Bool :=
  decretoOResolucionMinisterial && audienciaEInformePericial && compensacionEquitativaFijada

def terceroAptoExplotarLibreDisponibilidadArt501
    (libreDisponibilidadVigente garantiasTecnicasSuficientes registradoAnteAutoridad : Bool) : Bool :=
  libreDisponibilidadVigente && garantiasTecnicasSuficientes && registradoAnteAutoridad

def libreDisponibilidadSeMantieneArt502 (subsistenCausasMotivadoras : Bool) : Bool :=
  subsistenCausasMotivadoras

def licenciaObligatoriaCompetenciaProcedeArt503
    (practicaAnticompetitivaDeclarada remuneracionConsideraCorreccion : Bool) : Bool :=
  practicaAnticompetitivaDeclarada && remuneracionConsideraCorreccion

def licenciaObligatoriaReciprocaValidaArt504
    (necesariaParaExplotarPatente licenciaReciprocaAlObtentor
     transferidaJuntoConTituloDependiente : Bool) : Bool :=
  necesariaParaExplotarPatente && licenciaReciprocaAlObtentor && transferidaJuntoConTituloDependiente

-- Arts. 507–510: Información no divulgada y datos de prueba
def aprobacionComercializacionNEQValidaArt507
    (nuevaEntidadQuimica evidenciaConducenteSeguridadYEficacia : Bool) : Bool :=
  nuevaEntidadQuimica && evidenciaConducenteSeguridadYEficacia

def datosPruebaProtegiblesArt508
    (esSecreta valorComercialPorSerSecreta medidasRazonablesResguardo : Bool) : Bool :=
  esSecreta && valorComercialPorSerSecreta && medidasRazonablesResguardo

def exclusividadFarmaceuticosAniosArt509 : Anios := ⟨5⟩
def exclusividadQuimicoAgricolasAniosArt509 : Anios := ⟨10⟩

def datosPruebaEnExclusividadArt509
    (tipo : TipoProductoNEQArt509) (autoridadExigioDatos nuevaEntidadQuimica esfuerzoConsiderable : Bool)
    (aniosDesdeAprobacion : Anios) : Bool :=
  if !(autoridadExigioDatos && nuevaEntidadQuimica && esfuerzoConsiderable) then false
  else
    let limite :=
      match tipo with
      | .farmaceutico => exclusividadFarmaceuticosAniosArt509.valor
      | .quimicoAgricola => exclusividadQuimicoAgricolasAniosArt509.valor
    aniosDesdeAprobacion.valor ≤ limite

def accesoTerceroInfoNoDivulgadaValidoArt510
    (esCasoArt88 razonInteresPublicoOEmergencia compensacionRazonable reservaPermanente : Bool) : Bool :=
  if esCasoArt88 then false
  else razonInteresPublicoOEmergencia && compensacionRazonable && reservaPermanente

-- Arts. 513–519, 521–526, 529–537: Conocimientos tradicionales
def esLegitimoPoseedorColectivoArt513 (_colectivo : ColectivoLegitimoPoseedorArt513) (habitaTerritorioNacional : Bool) : Bool :=
  habitaTerritorioNacional

def personaJuridicaLegitimaPoseedoraCTArt514 (_esPersonaJuridica : Bool) : Bool :=
  false

def autorizacionUsoPersonaJuridicaCTArt514 (tieneAutorizacionOContrato dentroTerminosAutorizados : Bool) : Bool :=
  tieneAutorizacionOContrato && dentroTerminosAutorizados

def subrogacionEstatalCTValidaArt515
    (poseedoresNoEjercenPorVoluntadPropia medianteSENESCYT beneficiosDestinadosFortalecimientoCT : Bool) : Bool :=
  poseedoresNoEjercenPorVoluntadPropia && medianteSENESCYT && beneficiosDestinadosFortalecimientoCT

def contratoCTCompartidoValidoArt516
    (mejoresEsfuerzosBusqueda consentimientoIdentificados registrado : Bool)
    (_aparecenNuevosPoseedoresDesconocidos : Bool) : Bool :=
  mejoresEsfuerzosBusqueda && consentimientoIdentificados && registrado

def individuoLegitimoPoseedorPorExtincionArt517
    (grupoHumanoExtinguido recayoEnIndividuo pruebaGestacionColectiva : Bool) : Bool :=
  grupoHumanoExtinguido && recayoEnIndividuo && pruebaGestacionColectiva

def derechosCTFueraTerritorioVigentesArt518
    (perteneceComunidadOPueblo perjudicaLegitimosPoseedores : Bool) : Bool :=
  perteneceComunidadOPueblo && !perjudicaLegitimosPoseedores

def derechosCTTransfronterizosVigentesArt519 (sonTransfronterizos : Bool) : Bool :=
  sonTransfronterizos || !sonTransfronterizos

def exigeFormalidadParaProteccionCTArt522 (_requiereRegistroPrevio : Bool) : Bool :=
  false

def depositoCTAnteAutoridadValidoArt523
    (aPedidoPoseedores confidencialidadRespetada verificadoAntesConcederPI : Bool) : Bool :=
  aPedidoPoseedores && confidencialidadRespetada && verificadoAntesConcederPI

def apoyoEstatalRegistroComunitarioCTArt524
    (solicitudPoseedores gestionadoPorComunidad : Bool) : Bool :=
  solicitudPoseedores && gestionadoPorComunidad

def legitimacionImpedirUsoIndebidoCTArt525
    (esLegitimoPoseedor accesoOUsoSinAutorizacion : Bool) : Bool :=
  esLegitimoPoseedor && accesoOUsoSinAutorizacion

def derechoBeneficiosCTDifundidoArt526
    (conocimientoDifundido terminosMutuamenteConvenidos : Bool) : Bool :=
  conocimientoDifundido && terminosMutuamenteConvenidos

def solicitudAccesoCTValidaArt529
    (consentimientoPrevioLibreInformado reparticionJustaBeneficios : Bool) : Bool :=
  consentimientoPrevioLibreInformado && reparticionJustaBeneficios

def consentimientoInformadoCTValidoArt530
    (infoSuficienteRiesgosYUsos respetoDerechosYConfidencialidad
     asociadoARecursoGenetico planPresentadoSENESCYT perspectivaGeneroIntergeneracional : Bool) : Bool :=
  infoSuficienteRiesgosYUsos && respetoDerechosYConfidencialidad &&
  perspectivaGeneroIntergeneracional &&
  (!asociadoARecursoGenetico || planPresentadoSENESCYT)

def registroDecisionAccesoCTValidoArt531 (decisionRegistradaAnteAutoridadDI : Bool) : Bool :=
  decisionRegistradaAnteAutoridadDI

def contratoAccesoCTValidoArt532
    (porEscrito enCastellano lenguaSusceptibleEscritura enLenguaMaterna
     clausulaEfectosInternacionales clausulaRepartoYPlanSustentabilidad clausulaCesionesFuturas : Bool) : Bool :=
  porEscrito && enCastellano &&
  (!lenguaSusceptibleEscritura || enLenguaMaterna) &&
  clausulaEfectosInternacionales && clausulaRepartoYPlanSustentabilidad && clausulaCesionesFuturas

def inscripcionContratoCTValidaArt533
    (criterioFavorableSENESCYT verificadoCPLIYBeneficioJusto
     sinPerjuicioPoseedores inscritoAutoridadDI : Bool) : Bool :=
  criterioFavorableSENESCYT && verificadoCPLIYBeneficioJusto && sinPerjuicioPoseedores && inscritoAutoridadDI

def resolucionConflictoCTValidaArt534
    (jurisdiccionEcuatoriana mecanismoMasFavorablePoseedores : Bool) : Bool :=
  jurisdiccionEcuatoriana && mecanismoMasFavorablePoseedores

def procedeMedidaInfraccionCTArt535 (accesoOUsoIndebidoTotalOParcial : Bool) : Bool :=
  accesoOUsoIndebidoTotalOParcial

def consejoConsultivoCTCompletoArt536 (miembros : List MiembroConsejoCTArt536) : Bool :=
  miembros.contains .representanteNacionalidadesIndigenas &&
  miembros.contains .representantePueblosAfroecuatorianos &&
  miembros.contains .representantePueblosMontubios &&
  miembros.contains .representanteInstitucionesEducacionSuperior

def protocoloCTObligatorioValidoArt537 (expedidoPorAutoridadCompetente fondosAsignadosSENESCYT : Bool) : Bool :=
  expedidoPorAutoridadCompetente && fondosAsignadosSENESCYT

-- Arts. 538, 542–550, 552, 554, 556, 559–572: Observancia judicial y administrativa
def debeSuspenderPorLitispendenciaArt538
    (identidadPersonasObjetosDerechos radicoPrimero mismoOrgano esSuperior : Bool) : Bool :=
  if !identidadPersonasObjetosDerechos then false
  else if mismoOrgano then !esSuperior
  else !radicoPrimero

def cotitularLegitimadoSoloArt542 (esCotitular acuerdoOLeyEnContrario : Bool) : Bool :=
  esCotitular && !acuerdoOLeyEnContrario

def reconvencionConexaAdmisibleArt543 (esConexa planteadaEnContestacion : Bool) : Bool :=
  esConexa && planteadaEnContestacion

def presuncionAutoriaObraAplicaArt544
    (nombreOSeudonimoEnObraFormaUsual pruebaEnContrario : Bool) : Bool :=
  nombreOSeudonimoEnObraFormaUsual && !pruebaEnContrario

def accesoSecretoEmpresarialEnProcesoArt545
    (esAutoridadOPeritoDesignado indispensableParaDiligencia revelacionPertinente : Bool) : Bool :=
  esAutoridadOPeritoDesignado && indispensableParaDiligencia && revelacionPertinente

def inversionCargaPruebaPatenteAplicaArt546
    (productoIdenticoSinConsentimiento productoNuevo
     posibilidadSustancialYTitularNoPudoDeterminar : Bool) : Bool :=
  productoIdenticoSinConsentimiento && (productoNuevo || posibilidadSustancialYTitularNoPudoDeterminar)

def observanciaJudicialEsSumariaArt547 (tramiteSumarioCOGEP : Bool) : Bool :=
  tramiteSumarioCOGEP

def juezDebeRequerirInfoDIArt548 (solicitoInfoExistenciaValidezAntesSentencia : Bool) : Bool :=
  solicitoInfoExistenciaValidezAntesSentencia

def impugnacionContenciosaSinAgotarViaArt549
    (actoAdminAutoridadDI : Bool) (_agotoViaAdministrativa : Bool) : Bool :=
  actoAdminAutoridadDI

def legitimacionJudicialInfraccionOInminenciaArt550
    (titularOLegitimado infraccionConsumadaOInminente : Bool) : Bool :=
  titularOLegitimado && infraccionConsumadaOInminente

def observanciaNegativaJudicialAdmisibleArt552
    (esSignoDistintivo notificadoTitularORepresentante : Bool) : Bool :=
  !esSignoDistintivo && notificadoTitularORepresentante

def legitimacionAdminInfraccionOInminenciaArt554
    (titularOLegitimado infraccionConsumadaOInminente : Bool) : Bool :=
  titularOLegitimado && infraccionConsumadaOInminente

def designacionPeritoAdminValidaArt556
    (enNominaConsejoJudicatura existenAcreditadosEnCJ expertoSuficiente : Bool) : Bool :=
  if existenAcreditadosEnCJ then enNominaConsejoJudicatura
  else enNominaConsejoJudicatura || expertoSuficiente

def facultadAdminOficioOParteArt559 (inspeccionOMonitoreoOSancion : Bool) : Bool :=
  inspeccionOMonitoreoOSancion

def medidaAdminAutorizadaArt560 (m : MedidaAdminPIArt560) : Bool :=
  match m with
  | .inspeccion | .requerimientoInformacion | .sancionInfraccion | .providenciaPreventivaCOGEP => true

def plazoCalificacionCautelarHorasArt561 : Horas := ⟨48⟩

def solicitudCautelarAdminValidaArt561
    (esReservada garantiaProporcionalSiExigida : Bool) (horasHastaCalificacion : Horas) : Bool :=
  esReservada && garantiaProporcionalSiExigida &&
  horasHastaCalificacion.valor ≤ plazoCalificacionCautelarHorasArt561.valor

def plazoAutorizacionAllanamientoHorasArt562 : Horas := ⟨24⟩

def inspeccionYAllanamientoValidoArt562
    (notificadoAlPresuntoInfractorEnDiligencia requiereAllanamiento autorizadoPorJuez : Bool)
    (horasRespuestaJuez : Horas) : Bool :=
  if !notificadoAlPresuntoInfractorEnDiligencia then false
  else if !requiereAllanamiento then true
  else autorizadoPorJuez && horasRespuestaJuez.valor ≤ plazoAutorizacionAllanamientoHorasArt562.valor

def actuacionPericialInspeccionValidaArt564
    (dictamenEnActaOInformeEscrito audienciaOralSiOrdenada : Bool) : Bool :=
  dictamenEnActaOInformeEscrito && audienciaOralSiOrdenada

def medidaCautelarAdminValidaArt565
    (medida : MedidaCautelarAdminArt565)
    (otrasInsuficientes noAfectaInteresTerceros depositarioDeNominaCJ : Bool) : Bool :=
  match medida with
  | .otraMedidaRazonableSinAfectarTerceros =>
    otrasInsuficientes && noAfectaInteresTerceros && depositarioDeNominaCJ
  | .ceseInmediatoActos | .retiroCircuitosComerciales | .suspensionComunicacionDigital
  | .suspensionServiciosPortalWeb | .suspensionImportacionExportacion | .cierreTemporalEstablecimiento =>
    depositarioDeNominaCJ

def bienSujetoCautelarAdminArt566
    (productoOMedioPrincipal esDerechoAutorOConexo adquiridoBuenaFeUsoPersonal : Bool) : Bool :=
  if esDerechoAutorOConexo && adquiridoBuenaFeUsoPersonal then false
  else productoOMedioPrincipal

def plazoRequerimientoInfoDiasArt567 : Dias := ⟨15⟩

def requerimientoInfoGeneraIndicioEnContraArt567
    (entregada : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  !entregada || diasDesdeNotificacion.valor > plazoRequerimientoInfoDiasArt567.valor

def plazoDefensaAdminDiasArt568 : Dias := ⟨15⟩

def defensaYPruebaEnTerminoArt568 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor ≥ 1 && diasDesdeNotificacion.valor ≤ plazoDefensaAdminDiasArt568.valor

def clausuraMinimaDiasArt569 : Dias := ⟨3⟩
def clausuraMaximaDiasArt569 : Dias := ⟨7⟩
def multaMinimaDecimasSBUArt569 : DecimasSBU := ⟨15⟩
def multaMaximaDecimasSBUArt569 : DecimasSBU := ⟨1420⟩

def sancionAdminDentroDeRangoArt569 (sancion : SancionAdminPIArt569) : Bool :=
  match sancion with
  | .clausura d => d.valor ≥ clausuraMinimaDiasArt569.valor && d.valor ≤ clausuraMaximaDiasArt569.valor
  | .multa m => m.decimas ≥ multaMinimaDecimasSBUArt569.decimas && m.decimas ≤ multaMaximaDecimasSBUArt569.decimas

def procedeIndemnizacionContraSolicitanteArt570
    (cautelarRevocadaPorCulpaSolicitante seDeterminoNoInfraccion : Bool) : Bool :=
  cautelarRevocadaPorCulpaSolicitante || seDeterminoNoInfraccion

def cautelarAdminCaducaPorFaltaJuicioArt570 (_faltaProcesoJudicial : Bool) : Bool :=
  false

def aplicaRestriccionCompensacionUsoEstatalArt571
    (usoPorEstado usoPorPrivado relacionConEstado : Bool) : Bool :=
  usoPorEstado || (usoPorPrivado && relacionConEstado)

def procedeSancionObstruccionArt572
    (obstaculizoInjustificadamente noEnvioInfoEnTermino : Bool) (sancion : SancionAdminPIArt569) : Bool :=
  (obstaculizoInjustificadamente || noEnvioInfoEnTermino) && sancionAdminDentroDeRangoArt569 sancion

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-455", categoria := .definicion, resumen := "Define indicación de procedencia como nombre, expresión, imagen o signo que designa o evoca un lugar determinado.", funcionesAsociadas := ["esIndicacionProcedenciaArt455"] }
  , { unidadId := "art-456", categoria := .regla_determinista, resumen := "Prohíbe usar en el comercio, publicidad o documentación comercial indicaciones de procedencia falsas, engañosas o confusoras.", funcionesAsociadas := ["usoIndicacionProcedenciaLicitoArt456"] }
  , { unidadId := "art-457", categoria := .regla_derrotable, resumen := "Permite indicar nombre o domicilio en productos de otro origen si acompaña indicación destacada del lugar de fabricación.", funcionesAsociadas := ["usoNombreDomicilioOtroOrigenLicitoArt457"] }
  , { unidadId := "art-458", categoria := .no_operativa, resumen := "Remisión procedimental pura al trámite de indicaciones geográficas y reglamento respectivo.", funcionesAsociadas := [] }
  , { unidadId := "art-459", categoria := .definicion, resumen := "Define signo distintivo notoriamente conocido por su reconocimiento en el sector pertinente en el país, París, ADPIC o tratados.", funcionesAsociadas := ["AmbitoNotoriedadArt459", "signoReconocidoNotorioArt459"] }
  , { unidadId := "art-460", categoria := .estandar_abierto { unidadId := "art-460", conceptoIndeterminado := "Determinación ponderada de notoriedad según once factores no taxativos", motivoAbstencion := "Enumera once criterios cualitativos y cuantitativos abiertos ('entre otros') sin umbral determinista en el texto legal.", autoridadInterprete := "SENADI y órganos contencioso-administrativos" }, resumen := "Estándar abierto sobre once factores no taxativos para determinar la notoriedad de un signo distintivo.", funcionesAsociadas := [] }
  , { unidadId := "art-461", categoria := .regla_determinista, resumen := "Prohíbe negar la declaratoria de notoriedad por el solo hecho de no registro, no uso en el país o no notoriedad extranjera.", funcionesAsociadas := ["negativaNotoriedadImprocedenteArt461"] }
  , { unidadId := "art-462", categoria := .regla_determinista, resumen := "Establece sectores pertinentes de referencia (consumidores o círculos empresariales), bastando conocimiento en cualquiera.", funcionesAsociadas := ["SectorPertinenteArt462", "sectorPertinenteSuficienteArt462"] }
  , { unidadId := "art-463", categoria := .regla_determinista, resumen := "Regula solicitud directa o incidental de notoriedad con pruebas y tasa, y en recursos ordinarios solo si fue alegada antes.", funcionesAsociadas := ["solicitudNotoriedadAdmisibleArt463"] }
  , { unidadId := "art-464", categoria := .regla_derrotable, resumen := "Protege signo notorio contra uso/registro no autorizado, con excepción de signos previos usados o solicitados de buena fe.", funcionesAsociadas := ["proteccionNotorioFrenteSignoPrevioArt464"] }
  , { unidadId := "art-465", categoria := .regla_determinista, resumen := "Faculta impedir uso no autorizado frente a productos similares (confusión) o diferentes (asociación, dilución o aprovechamiento injusto).", funcionesAsociadas := ["EfectoUsoNotorioDiferenteArt465", "puedeImpedirUsoSignoNotorioArt465"] }
  , { unidadId := "art-466", categoria := .no_operativa, resumen := "Cláusula de remisión pura a los artículos 367 al 371 del Título III.", funcionesAsociadas := [] }
  , { unidadId := "art-467", categoria := .estandar_abierto { unidadId := "art-467", conceptoIndeterminado := "Valoración de buena o mala fe en la adopción y utilización del signo", motivoAbstencion := "Estándar subjetivo de apreciación probatoria sobre buena o mala fe sin criterios numéricos cerrados.", autoridadInterprete := "SENADI y jueces competentes" }, resumen := "Estándar abierto que ordena valorar la buena o mala fe en acciones por uso no autorizado de signo notorio.", funcionesAsociadas := [] }
  , { unidadId := "art-468", categoria := .regla_derrotable, resumen := "Fija prescripción de cinco años desde el conocimiento del uso no autorizado del signo notorio, salvo inicio de mala fe (imprescriptible).", funcionesAsociadas := ["prescripcionAccionNotorioAniosArt468", "accionUsoNotorioEnTiempoArt468"] }
  , { unidadId := "art-469", categoria := .regla_determinista, resumen := "Ordena cancelación, modificación o transferencia de dominio o correo inscrito indebidamente si produce efectos del Art. 465.", funcionesAsociadas := ["RemedioDominioNotorioArt469", "ordenDominioNotorioProcedeArt469"] }
  , { unidadId := "art-470", categoria := .regla_determinista, resumen := "Dispone cancelación del registro de marca idéntica o similar a una declarada notoriamente conocida al solicitarse.", funcionesAsociadas := ["cancelacionMarcaPorNotoriedadProcedeArt470"] }
  , { unidadId := "art-471", categoria := .regla_derrotable, resumen := "Extiende derecho de obtentor a géneros vegetales no prohibidos; excluye silvestres, mero descubrimiento (salvo mutación seleccionada) y simbiosis.", funcionesAsociadas := ["variedadProtegibleArt471"] }
  , { unidadId := "art-472", categoria := .definicion, resumen := "Define creación de variedad vegetal y requisitos DHE, novedad, denominación genérica y al menos un carácter agronómico diferencial.", funcionesAsociadas := ["cumpleRequisitosObtentorArt472"] }
  , { unidadId := "art-473", categoria := .regla_determinista, resumen := "Obliga informar a organismos nacionales competentes cuando se solicite derecho de obtentor sobre OGM.", funcionesAsociadas := ["notificacionOGMObligatoriaArt473"] }
  , { unidadId := "art-474", categoria := .regla_determinista, resumen := "Define novedad de la variedad y fija su pérdida tras 1 año de explotación en el país, 4 en extranjero o 6 en árboles y vides.", funcionesAsociadas := ["plazoNovedadPaisAniosArt474", "plazoNovedadExtranjeroGeneralAniosArt474", "plazoNovedadExtranjeroArbolesVidesAniosArt474", "variedadConservaNovedadArt474"] }
  , { unidadId := "art-475", categoria := .regla_derrotable, resumen := "Enumera seis supuestos excepcionales en que la entrega o venta a terceros no destruye la novedad de la variedad.", funcionesAsociadas := ["ExcepcionNovedadArt475", "excepcionConservaNovedadArt475"] }
  , { unidadId := "art-476", categoria := .definicion, resumen := "Define distinción de la variedad frente a cualquier otra cuya existencia sea notoriamente conocida a la solicitud o prioridad.", funcionesAsociadas := ["variedadEsDistintaArt476"] }
  , { unidadId := "art-477", categoria := .estandar_abierto { unidadId := "art-477", conceptoIndeterminado := "Uniformidad suficiente de caracteres esenciales y tolerancia de plantas fuera de tipo", motivoAbstencion := "Estándar técnico agronómico cualitativo ('suficientemente uniforme') y porcentaje de fuera de tipo remitido al reglamento.", autoridadInterprete := "SENADI y autoridad agraria competente" }, resumen := "Estándar abierto técnico sobre homogeneidad de caracteres esenciales y variaciones previsibles.", funcionesAsociadas := [] }
  , { unidadId := "art-478", categoria := .definicion, resumen := "Define estabilidad como inalterabilidad de caracteres esenciales y discriminatorios tras cada ciclo de reproducción.", funcionesAsociadas := ["variedadEsEstableArt478"] }
  , { unidadId := "art-479", categoria := .regla_derrotable, resumen := "Regula denominación genérica de libre utilización, exigencia de misma denominación UPOV salvo impedimento legal y uso conjunto con marca.", funcionesAsociadas := ["denominacionVariedadConformeArt479"] }
  , { unidadId := "art-480", categoria := .regla_determinista, resumen := "Asigna titularidad al obtentor (persona natural o jurídica), transferible, transmisible y en común en caso de cocreación.", funcionesAsociadas := ["titularidadObtentorValidaArt480"] }
  , { unidadId := "art-481", categoria := .no_operativa, resumen := "Cláusula de remisión pura al artículo 276 para variedades obtenidas en investigaciones académicas o públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-482", categoria := .no_operativa, resumen := "Cláusula de remisión pura al artículo 277 para variedades obtenidas en contrato de obra o relación laboral.", funcionesAsociadas := [] }
  , { unidadId := "art-483", categoria := .regla_determinista, resumen := "Concede derecho de prioridad de doce meses desde primera solicitud en país UPOV, CAN o de reciprocidad.", funcionesAsociadas := ["plazoPrioridadObtentorMesesArt483", "prioridadObtentorValidaArt483"] }
  , { unidadId := "art-484", categoria := .no_operativa, resumen := "Remisión procedimental pura al reglamento sobre solicitud, examen, publicación y oposiciones de obtenciones vegetales.", funcionesAsociadas := [] }
  , { unidadId := "art-485", categoria := .regla_derrotable, resumen := "Fija duración de 18 años para vides y árboles (forestales, frutales, ornamentales) y 15 años para demás variedades, limitada al resto en origen si no comercializada.", funcionesAsociadas := ["CategoriaVariedadDuracionArt485", "duracionObtentorVidesArbolesAniosArt485", "duracionObtentorOtrasVariedadesAniosArt485", "plazoDuracionObtentorAniosArt485"] }
  , { unidadId := "art-486", categoria := .regla_determinista, resumen := "Impone al titular la obligación de mantener y reponer el material de la variedad durante la vigencia del certificado.", funcionesAsociadas := ["mantieneMaterialVariedadArt486"] }
  , { unidadId := "art-487", categoria := .regla_derrotable, resumen := "Detalla actos sujetos a autorización del obtentor en variedades ornamentales, incluyendo plantas enteras si no pudo ejercer en el material.", funcionesAsociadas := ["actoOrnamentalRequiereAutorizacionArt487"] }
  , { unidadId := "art-488", categoria := .regla_derrotable, resumen := "Somete a autorización producción comercial, puesta a la venta y comercialización de material reproductivo, y producto de cosecha subsidiariamente.", funcionesAsociadas := ["actoObtentorRequiereAutorizacionArt488"] }
  , { unidadId := "art-489", categoria := .regla_derrotable, resumen := "Consagra privilegio del agricultor para uso propio, alimento sin lucro y prácticas ancestrales, exceptuando multiplicación comercial frutícola, ornamental y forestal.", funcionesAsociadas := ["privilegioAgricultorNoLesionaArt489"] }
  , { unidadId := "art-490", categoria := .regla_determinista, resumen := "Excluye del ius prohibendi actos privados sin fines comerciales, experimentación, enseñanza/investigación, obtención de nueva variedad e intercambio agrícola.", funcionesAsociadas := ["excepcionGeneralObtentorAplicaArt490"] }
  , { unidadId := "art-491", categoria := .regla_determinista, resumen := "Prohíbe al obtentor impedir uso o intercambio de semillas entre agricultores para multiplicación, sin extenderse a su marca o nombre comercial.", funcionesAsociadas := ["intercambioSemillasSinMarcaPermitidoArt491"] }
  , { unidadId := "art-492", categoria := .regla_derrotable, resumen := "Regula agotamiento internacional del derecho de obtentor salvo nueva reproducción comercial o exportación reproductiva a país sin protección (no consumo).", funcionesAsociadas := ["derechoObtentorAgotadoArt492"] }
  , { unidadId := "art-493", categoria := .regla_determinista, resumen := "Exige forma escrita e inscripción ante la autoridad de derechos intelectuales para perfeccionamiento y efectos de transferencias y licencias.", funcionesAsociadas := ["transferenciaLicenciaObtentorSurtEfectoArt493"] }
  , { unidadId := "art-494", categoria := .regla_derrotable, resumen := "Veda inscripción de contratos contrarios a libre competencia, exige autorización expresa para sublicencias y proporcionalidad de regalías.", funcionesAsociadas := ["contratoObtentorInscribibleArt494"] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Obliga inscribir cambios de datos del titular o representante y reputa válida toda notificación practicada según el registro.", funcionesAsociadas := ["notificacionDomicilioRegistradoValidaArt495"] }
  , { unidadId := "art-496", categoria := .regla_determinista, resumen := "Establece tres causales de cancelación de oficio o a petición: pérdida DHE, falta de documentos/reposición o denominación improcedente no subsanada.", funcionesAsociadas := ["procedeCancelacionObtentorArt496"] }
  , { unidadId := "art-497", categoria := .regla_determinista, resumen := "Permite renuncia del titular en cualquier momento con efecto desde su presentación ante la autoridad competente.", funcionesAsociadas := ["renunciaObtentorSurteEfectoArt497"] }
  , { unidadId := "art-498", categoria := .regla_determinista, resumen := "Establece cinco causales de nulidad del derecho de obtentor declarable en cualquier momento, incluida falta de contrato de acceso genético.", funcionesAsociadas := ["procedeNulidadObtentorArt498"] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Fija pago de tasas anuales en 4 primeros meses del año, pago adelantado o gracia de 6 meses con recargo; falta de pago caduca de pleno derecho.", funcionesAsociadas := ["EstadoTasaObtentorArt499", "mesesPagoOportunoTasaArt499", "mesesGraciaTasaArt499", "estadoTasaAnualObtentorArt499"] }
  , { unidadId := "art-500", categoria := .regla_determinista, resumen := "Habilita declaratoria de libre disponibilidad por interés público, emergencia o seguridad nacional con compensación equitativa.", funcionesAsociadas := ["CausalLibreDisponibilidadArt500", "libreDisponibilidadObtentorValidaArt500"] }
  , { unidadId := "art-501", categoria := .regla_determinista, resumen := "Permite explotación bajo libre disponibilidad a interesados con garantías técnicas suficientes registrados ante la autoridad.", funcionesAsociadas := ["terceroAptoExplotarLibreDisponibilidadArt501"] }
  , { unidadId := "art-502", categoria := .regla_determinista, resumen := "Limita la vigencia de la declaración de libre disponibilidad mientras subsistan las causas que la motivaron.", funcionesAsociadas := ["libreDisponibilidadSeMantieneArt502"] }
  , { unidadId := "art-503", categoria := .regla_determinista, resumen := "Ordena licencias obligatorias ante prácticas anticompetitivas o abuso de posición dominante declaradas por autoridad de competencia.", funcionesAsociadas := ["licenciaObligatoriaCompetenciaProcedeArt503"] }
  , { unidadId := "art-504", categoria := .regla_determinista, resumen := "Establece licencias obligatorias dependientes y recíprocas entre patente y obtentor, transferibles solo con el título dependiente.", funcionesAsociadas := ["licenciaObligatoriaReciprocaValidaArt504"] }
  , { unidadId := "art-505", categoria := .no_operativa, resumen := "Cláusula de remisión pura a la Sección X del Capítulo II del Título III sobre licencias obligatorias.", funcionesAsociadas := [] }
  , { unidadId := "art-506", categoria := .no_operativa, resumen := "Principio declarativo general de protección eficaz de la información no divulgada frente a prácticas desleales.", funcionesAsociadas := [] }
  , { unidadId := "art-507", categoria := .regla_determinista, resumen := "Exige evidencia conducente de seguridad y eficacia (datos, bioequivalencia o registros homologables) para nuevas entidades químicas.", funcionesAsociadas := ["aprobacionComercializacionNEQValidaArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Establece tres condiciones acumulativas (secreto, valor comercial y medidas razonables) para proteger datos de prueba farmacéuticos y agrícolas.", funcionesAsociadas := ["datosPruebaProtegiblesArt508"] }
  , { unidadId := "art-509", categoria := .regla_derrotable, resumen := "Fija exclusividad de datos de prueba exigidos: 5 años para productos farmacéuticos y 10 años para químico-agrícolas, con salvedad de otra evidencia.", funcionesAsociadas := ["TipoProductoNEQArt509", "exclusividadFarmaceuticosAniosArt509", "exclusividadQuimicoAgricolasAniosArt509", "datosPruebaEnExclusividadArt509"] }
  , { unidadId := "art-510", categoria := .regla_derrotable, resumen := "Autoriza acceso de terceros a datos no divulgados por interés público o emergencia con compensación y reserva, excluido el Art. 88.", funcionesAsociadas := ["accesoTerceroInfoNoDivulgadaValidoArt510"] }
  , { unidadId := "art-511", categoria := .definicion, resumen := "Define conocimientos tradicionales como saberes colectivos, ancestrales, locales, componente intangible y expresiones culturales tradicionales.", funcionesAsociadas := [] }
  , { unidadId := "art-513", categoria := .definicion, resumen := "Define legítimos poseedores como comunidades, pueblos y nacionalidades indígenas, afroecuatoriano, montubio y comunas reconocidas en el país.", funcionesAsociadas := ["ColectivoLegitimoPoseedorArt513", "esLegitimoPoseedorColectivoArt513"] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Prohíbe de modo absoluto que una persona jurídica sea sujeto de derechos o legítima poseedora de conocimientos tradicionales.", funcionesAsociadas := ["personaJuridicaLegitimaPoseedoraCTArt514", "autorizacionUsoPersonaJuridicaCTArt514"] }
  , { unidadId := "art-515", categoria := .regla_derrotable, resumen := "Excluye titularidad estatal pero habilita subrogación excepcional por SENESCYT cuando poseedores no ejerzan por voluntad propia, destinando beneficios a CT.", funcionesAsociadas := ["subrogacionEstatalCTValidaArt515"] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Regula conocimientos tradicionales compartidos, deber de búsqueda diligente, estabilidad del contrato registrado y ausencia de exclusividad entre grupos.", funcionesAsociadas := ["contratoCTCompartidoValidoArt516"] }
  , { unidadId := "art-517", categoria := .regla_determinista, resumen := "Reconoce legitimación al individuo sobreviviente por extinción del grupo custodio si prueba la gestación colectiva del conocimiento.", funcionesAsociadas := ["individuoLegitimoPoseedorPorExtincionArt517"] }
  , { unidadId := "art-518", categoria := .regla_derrotable, resumen := "Mantiene derechos colectivos de integrantes fuera de su territorio originario siempre que no se perjudique a legítimos poseedores.", funcionesAsociadas := ["derechosCTFueraTerritorioVigentesArt518"] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Garantiza que el carácter transfronterizo de los conocimientos tradicionales no afecta el ejercicio de los derechos colectivos.", funcionesAsociadas := ["derechosCTTransfronterizosVigentesArt519"] }
  , { unidadId := "art-520", categoria := .no_operativa, resumen := "Reconocimiento declarativo de la libre determinación y formas propias de decisión sobre conocimientos tradicionales.", funcionesAsociadas := [] }
  , { unidadId := "art-521", categoria := .definicion, resumen := "Enumera siete categorías protegidas de patrimonio colectivo de conocimientos tradicionales y expresiones culturales tangibles e intangibles.", funcionesAsociadas := ["CategoriaConocimientoTradicionalArt521"] }
  , { unidadId := "art-522", categoria := .regla_determinista, resumen := "Consagra protección efectiva de conocimientos tradicionales sin sujeción a formalidad ni registro constitutivo alguno.", funcionesAsociadas := ["exigeFormalidadParaProteccionCTArt522"] }
  , { unidadId := "art-523", categoria := .regla_determinista, resumen := "Regula depósito voluntario (confidencial o no) ante autoridad DI, sin otorgar uso a terceros y con verificación previa obligatoria.", funcionesAsociadas := ["depositoCTAnteAutoridadValidoArt523"] }
  , { unidadId := "art-524", categoria := .regla_determinista, resumen := "Obliga al Estado a otorgar recursos técnicos y económicos previa solicitud para registros comunitarios gestionados por comunidades.", funcionesAsociadas := ["apoyoEstatalRegistroComunitarioCTArt524"] }
  , { unidadId := "art-525", categoria := .regla_determinista, resumen := "Atribuye exclusividad colectiva a legítimos poseedores para impedir acceso, uso o aprovechamiento indebido de terceros.", funcionesAsociadas := ["legitimacionImpedirUsoIndebidoCTArt525"] }
  , { unidadId := "art-526", categoria := .regla_derrotable, resumen := "Reconoce derecho a participación justa y equitativa en beneficios sobre conocimientos tradicionales difundidos mediante términos mutuamente convenidos.", funcionesAsociadas := ["derechoBeneficiosCTDifundidoArt526"] }
  , { unidadId := "art-527", categoria := .no_operativa, resumen := "Mandato programático estatal de fortalecimiento de capacidades, investigación y asignación de recursos para CT.", funcionesAsociadas := [] }
  , { unidadId := "art-528", categoria := .no_operativa, resumen := "Enunciado declarativo sobre uso, goce y disposición de CT conforme convivencia cultural y promoción de incentivos.", funcionesAsociadas := [] }
  , { unidadId := "art-529", categoria := .regla_determinista, resumen := "Exige consentimiento previo, libre e informado y reparto justo de beneficios monetarios y no monetarios para acceder o usar CT.", funcionesAsociadas := ["solicitudAccesoCTValidaArt529"] }
  , { unidadId := "art-530", categoria := .regla_determinista, resumen := "Detalla requisitos del CPLI, plan de acceso ante SENESCYT para componente intangible genético y perspectiva intergeneracional y de género.", funcionesAsociadas := ["consentimientoInformadoCTValidoArt530"] }
  , { unidadId := "art-531", categoria := .regla_determinista, resumen := "Ordena registrar tanto la concesión como la negativa del legítimo poseedor ante la autoridad de DI para control.", funcionesAsociadas := ["registroDecisionAccesoCTValidoArt531"] }
  , { unidadId := "art-532", categoria := .regla_derrotable, resumen := "Exige contrato escrito en castellano y simultáneamente en lengua materna (si es registrable por escrito) con cláusulas obligatorias.", funcionesAsociadas := ["contratoAccesoCTValidoArt532"] }
  , { unidadId := "art-533", categoria := .regla_determinista, resumen := "Supedita eficacia del contrato de acceso CT a su inscripción previa aprobación con criterio favorable de SENESCYT y control de CPLI.", funcionesAsociadas := ["inscripcionContratoCTValidaArt533"] }
  , { unidadId := "art-534", categoria := .regla_determinista, resumen := "Impone jurisdicción ecuatoriana obligatoria y mecanismos más favorables a los legítimos poseedores para conflictos contractuales sobre CT.", funcionesAsociadas := ["resolucionConflictoCTValidaArt534"] }
  , { unidadId := "art-535", categoria := .regla_determinista, resumen := "Autoriza sanciones y medidas de oficio o a petición para cesar, evitar y reparar infracciones por uso indebido de CT.", funcionesAsociadas := ["procedeMedidaInfraccionCTArt535"] }
  , { unidadId := "art-536", categoria := .regla_determinista, resumen := "Crea el Consejo Consultivo de Conocimientos Tradicionales con cuatro representantes (indígenas, afroecuatorianos, montubios e IES).", funcionesAsociadas := ["MiembroConsejoCTArt536", "consejoConsultivoCTCompletoArt536"] }
  , { unidadId := "art-537", categoria := .regla_determinista, resumen := "Asigna fondos en SENESCYT y ordena protocolo de acceso, uso y aprovechamiento de CT de obligatorio cumplimiento.", funcionesAsociadas := ["protocoloCTObligatorioValidoArt537"] }
  , { unidadId := "art-538", categoria := .regla_determinista, resumen := "Regula litispendencia y prevención en procesos de PI: suspende la autoridad posterior o remite la subordinada a la superior.", funcionesAsociadas := ["debeSuspenderPorLitispendenciaArt538"] }
  , { unidadId := "art-539", categoria := .no_operativa, resumen := "Declaración general introductoria de medidas judiciales y administrativas de observancia de derechos intelectuales.", funcionesAsociadas := [] }
  , { unidadId := "art-542", categoria := .regla_derrotable, resumen := "Autoriza a cualquier cotitular a entablar acciones de observancia sin consentimiento de los demás, salvo ley o pacto en contrario.", funcionesAsociadas := ["cotitularLegitimadoSoloArt542"] }
  , { unidadId := "art-543", categoria := .regla_determinista, resumen := "Declara admisible la reconvención conexa en la contestación en sede administrativa y judicial para nulidad, cancelación, reivindicación o caducidad.", funcionesAsociadas := ["reconvencionConexaAdmisibleArt543"] }
  , { unidadId := "art-544", categoria := .regla_derrotable, resumen := "Presume autoría salvo prueba en contrario cuando nombre, seudónimo o denominación inequívoca consta en la obra en forma usual.", funcionesAsociadas := ["presuncionAutoriaObraAplicaArt544"] }
  , { unidadId := "art-545", categoria := .regla_determinista, resumen := "Restringe acceso procesal a secretos empresariales a autoridad y peritos indispensables bajo reserva absoluta y pertinencia.", funcionesAsociadas := ["accesoSecretoEmpresarialEnProcesoArt545"] }
  , { unidadId := "art-546", categoria := .regla_derrotable, resumen := "Invierte carga de la prueba en patente de procedimiento si producto es nuevo o existe posibilidad sustancial sin determinación razonable.", funcionesAsociadas := ["inversionCargaPruebaPatenteAplicaArt546"] }
  , { unidadId := "art-547", categoria := .regla_determinista, resumen := "Somete las acciones judiciales de observancia en propiedad intelectual al procedimiento sumario del COGEP.", funcionesAsociadas := ["observanciaJudicialEsSumariaArt547"] }
  , { unidadId := "art-548", categoria := .regla_determinista, resumen := "Obliga al juez a requerir información a la autoridad de DI sobre existencia, validez o reconocimiento antes de preventivas o sentencia.", funcionesAsociadas := ["juezDebeRequerirInfoDIArt548"] }
  , { unidadId := "art-549", categoria := .regla_determinista, resumen := "Fija competencia territorial y habilita impugnación contencioso-administrativa directa sin agotar vía administrativa.", funcionesAsociadas := ["impugnacionContenciosaSinAgotarViaArt549"] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Legitima al titular o habilitado para accionar judicialmente contra infracción consumada o inminencia de infracción.", funcionesAsociadas := ["legitimacionJudicialInfraccionOInminenciaArt550"] }
  , { unidadId := "art-551", categoria := .no_operativa, resumen := "Cláusula de remisión pura a diligencias preparatorias y providencias preventivas del COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-552", categoria := .regla_derrotable, resumen := "Habilita acción judicial de observancia negativa sobre licitud de actos, exceptuando signos distintivos y exigiendo notificación al titular.", funcionesAsociadas := ["observanciaNegativaJudicialAdmisibleArt552"] }
  , { unidadId := "art-554", categoria := .regla_determinista, resumen := "Legitima acciones administrativas ante autoridad de DI contra infracción o inminencia de infracción de derechos protegidos.", funcionesAsociadas := ["legitimacionAdminInfraccionOInminenciaArt554"] }
  , { unidadId := "art-555", categoria := .no_operativa, resumen := "Remisión pura a diligencias preparatorias de la norma general de procesos previo a observancia administrativa.", funcionesAsociadas := [] }
  , { unidadId := "art-556", categoria := .regla_derrotable, resumen := "Exige nombrar peritos de nómina del Consejo de la Judicatura y solo permite profesional experto externo si no existen acreditados.", funcionesAsociadas := ["designacionPeritoAdminValidaArt556"] }
  , { unidadId := "art-557", categoria := .no_operativa, resumen := "Cláusula simple atributiva de competencia administrativa general a la autoridad nacional de derechos intelectuales.", funcionesAsociadas := [] }
  , { unidadId := "art-558", categoria := .no_operativa, resumen := "Remisión normativa subsidiaria al reglamento y normas generales sobre procedimientos administrativos.", funcionesAsociadas := [] }
  , { unidadId := "art-559", categoria := .regla_determinista, resumen := "Confiere potestades de inspección, monitoreo y sanción a la autoridad de DI, de oficio o a petición de parte.", funcionesAsociadas := ["facultadAdminOficioOParteArt559"] }
  , { unidadId := "art-560", categoria := .regla_determinista, resumen := "Enumera cuatro medidas administrativas ordenables: inspección, requerimiento de información, sanción y preventivas.", funcionesAsociadas := ["MedidaAdminPIArt560", "medidaAdminAutorizadaArt560"] }
  , { unidadId := "art-561", categoria := .regla_determinista, resumen := "Declara reservadas las solicitudes cautelares administrativas, permite fianza proporcional y fija calificación en 48 horas.", funcionesAsociadas := ["plazoCalificacionCautelarHorasArt561", "solicitudCautelarAdminValidaArt561"] }
  , { unidadId := "art-562", categoria := .regla_determinista, resumen := "Exige notificación en diligencia de inspección y autorización judicial en 24 horas para allanamiento o ruptura de seguridades.", funcionesAsociadas := ["plazoAutorizacionAllanamientoHorasArt562", "inspeccionYAllanamientoValidoArt562"] }
  , { unidadId := "art-564", categoria := .regla_determinista, resumen := "Regula concurrencia pericial en inspecciones, dictamen en acta o informe y eventual audiencia oral técnica.", funcionesAsociadas := ["actuacionPericialInspeccionValidaArt564"] }
  , { unidadId := "art-565", categoria := .regla_derrotable, resumen := "Catálogo de siete medidas cautelares administrativas (incluida medida residual sin afectar terceros) y depositario judicial del CJ.", funcionesAsociadas := ["MedidaCautelarAdminArt565", "medidaCautelarAdminValidaArt565"] }
  , { unidadId := "art-566", categoria := .regla_derrotable, resumen := "Recaen cautelares sobre productos/medios principales, exceptuando en derecho de autor el ejemplar de buena fe para uso personal.", funcionesAsociadas := ["bienSujetoCautelarAdminArt566"] }
  , { unidadId := "art-567", categoria := .regla_determinista, resumen := "Fija término de quince días para entregar información requerida; la falta de contestación constituye indicio en contra.", funcionesAsociadas := ["plazoRequerimientoInfoDiasArt567", "requerimientoInfoGeneraIndicioEnContraArt567"] }
  , { unidadId := "art-568", categoria := .regla_determinista, resumen := "Concede término de quince días desde notificación de inspección o requerimiento para defensa, pruebas y solicitud de audiencia.", funcionesAsociadas := ["plazoDefensaAdminDiasArt568", "defensaYPruebaEnTerminoArt568"] }
  , { unidadId := "art-569", categoria := .regla_determinista, resumen := "Fija sanción administrativa de clausura de 3 a 7 días o multa de 1,5 SBU a 142 SBU, aplicable también a competencia desleal.", funcionesAsociadas := ["SancionAdminPIArt569", "clausuraMinimaDiasArt569", "clausuraMaximaDiasArt569", "multaMinimaDecimasSBUArt569", "multaMaximaDecimasSBUArt569", "sancionAdminDentroDeRangoArt569"] }
  , { unidadId := "art-570", categoria := .regla_determinista, resumen := "Habilita acción de daños y costas por cautelar revocada o inexistente infracción; dispone que cautelares admin no caducan por falta de juicio.", funcionesAsociadas := ["procedeIndemnizacionContraSolicitanteArt570", "cautelarAdminCaducaPorFaltaJuicioArt570"] }
  , { unidadId := "art-571", categoria := .regla_derrotable, resumen := "Restringe acciones contra uso estatal o autorizado por relación con el Estado al pago de compensación fijada por el órgano.", funcionesAsociadas := ["aplicaRestriccionCompensacionUsoEstatalArt571"] }
  , { unidadId := "art-572", categoria := .regla_derrotable, resumen := "Aplica igual sanción del Art. 569 a quien injustificadamente obstaculice actos/inspecciones o no envíe información en término.", funcionesAsociadas := ["procedeSancionObstruccionArt572"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b5_mala_fe_notorio_imprescriptible_art468 :
    ∀ (a : Anios),
      accionUsoNotorioEnTiempoArt468 a true = true := by
  intro a
  rfl

theorem thm_coesc_b5_buena_fe_notorio_prescribe_tras_5_anios_art468 :
    ∀ (a : Anios),
      a.valor > 5 →
      accionUsoNotorioEnTiempoArt468 a false = false := by
  intro a ha
  unfold accionUsoNotorioEnTiempoArt468 prescripcionAccionNotorioAniosArt468
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_false_iff_not]
  omega

theorem thm_coesc_b5_silvestre_nunca_protegible_art471 :
    ∀ (p md ms dhe sim rp tp : Bool),
      variedadProtegibleArt471 p true md ms dhe sim rp tp = false := by
  intro p md ms dhe sim rp tp
  cases p <;> rfl

theorem thm_coesc_b5_privilegio_agricultor_excluye_comercial_fruticola_ornamental_forestal_art489 :
    ∀ (up vi pa : Bool),
      privilegioAgricultorNoLesionaArt489 true up vi pa = false := by
  intro up vi pa
  rfl

theorem thm_coesc_b5_datos_prueba_quimico_agricolas_vencen_tras_10_anios_art509 :
    ∀ (a : Anios) (ex ne es : Bool),
      a.valor > 10 →
      datosPruebaEnExclusividadArt509 .quimicoAgricola ex ne es a = false := by
  intro a ex ne es ha
  unfold datosPruebaEnExclusividadArt509 exclusividadQuimicoAgricolasAniosArt509
  cases ex <;> cases ne <;> cases es <;> simp
  omega

theorem thm_coesc_b5_persona_juridica_nunca_poseedora_ct_art514 :
    ∀ (pj : Bool),
      personaJuridicaLegitimaPoseedoraCTArt514 pj = false := by
  intro pj
  rfl

theorem thm_coesc_b5_proteccion_ct_sin_formalidad_ni_registro_art522 :
    ∀ (req : Bool),
      exigeFormalidadParaProteccionCTArt522 req = false := by
  intro req
  rfl

theorem thm_coesc_b5_observancia_negativa_excluye_signos_distintivos_art552 :
    ∀ (notif : Bool),
      observanciaNegativaJudicialAdmisibleArt552 true notif = false := by
  intro notif
  rfl

theorem thm_coesc_b5_cautelar_admin_no_caduca_sin_juicio_art570 :
    ∀ (falta : Bool),
      cautelarAdminCaducaPorFaltaJuicioArt570 falta = false := by
  intro falta
  rfl

theorem thm_coesc_b5_sancion_clausura_y_multa_acotadas_art569 :
    ∀ (d : Dias) (m : DecimasSBU),
      (d.valor < 3 ∨ d.valor > 7 → sancionAdminDentroDeRangoArt569 (.clausura d) = false) ∧
      (m.decimas < 15 ∨ m.decimas > 1420 → sancionAdminDentroDeRangoArt569 (.multa m) = false) := by
  intro d m
  constructor
  · intro hd
    unfold sancionAdminDentroDeRangoArt569 clausuraMinimaDiasArt569 clausuraMaximaDiasArt569
    simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
    omega
  · intro hm
    unfold sancionAdminDentroDeRangoArt569 multaMinimaDecimasSBUArt569 multaMaximaDecimasSBUArt569
    simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
    omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esIndicacionProcedenciaArt455 true = true ∧
    esIndicacionProcedenciaArt455 false = false ∧
    usoIndicacionProcedenciaLicitoArt456 true false false false = true ∧
    usoIndicacionProcedenciaLicitoArt456 false true true false = false ∧
    usoNombreDomicilioOtroOrigenLicitoArt457 true true true = true ∧
    usoNombreDomicilioOtroOrigenLicitoArt457 true false true = false ∧
    signoReconocidoNotorioArt459 .pais true = true ∧
    signoReconocidoNotorioArt459 .adpic false = false ∧
    negativaNotoriedadImprocedenteArt461 true false false = true ∧
    negativaNotoriedadImprocedenteArt461 false false false = false ∧
    sectorPertinenteSuficienteArt462 .consumidoresRealesOPotenciales true = true ∧
    sectorPertinenteSuficienteArt462 .circulosEmpresarialesGiro false = false ∧
    solicitudNotoriedadAdmisibleArt463 false false true true true = true ∧
    solicitudNotoriedadAdmisibleArt463 true false true true true = false ∧
    solicitudNotoriedadAdmisibleArt463 true true false false true = true ∧
    proteccionNotorioFrenteSignoPrevioArt464 true false = false ∧
    proteccionNotorioFrenteSignoPrevioArt464 true true = true ∧
    proteccionNotorioFrenteSignoPrevioArt464 false false = true ∧
    puedeImpedirUsoSignoNotorioArt465 true true true none = true ∧
    puedeImpedirUsoSignoNotorioArt465 true false false (some .aprovechamientoInjustoPrestigio) = true ∧
    puedeImpedirUsoSignoNotorioArt465 false true true none = false ∧
    -- Art. 468 frontera 5 años (4, 5, 6)
    accionUsoNotorioEnTiempoArt468 ⟨4⟩ false = true ∧
    accionUsoNotorioEnTiempoArt468 ⟨5⟩ false = true ∧
    accionUsoNotorioEnTiempoArt468 ⟨6⟩ false = false ∧
    accionUsoNotorioEnTiempoArt468 ⟨20⟩ true = true ∧
    ordenDominioNotorioProcedeArt469 true true .transferenciaAlTitular = true ∧
    ordenDominioNotorioProcedeArt469 true false .cancelacion = false ∧
    cancelacionMarcaPorNotoriedadProcedeArt470 true true true = true ∧
    cancelacionMarcaPorNotoriedadProcedeArt470 true false true = false := by
  decide

example :
    variedadProtegibleArt471 false false false false true false false false = true ∧
    variedadProtegibleArt471 false true false false true false false false = false ∧
    variedadProtegibleArt471 false false true true true false true false = false ∧
    cumpleRequisitosObtentorArt472 true true true true true true = true ∧
    cumpleRequisitosObtentorArt472 true true true true true false = false ∧
    notificacionOGMObligatoriaArt473 true false = false ∧
    notificacionOGMObligatoriaArt473 true true = true ∧
    -- Art. 474 fronteras 1 año país (0, 1, 2), 4 años extranjero general (3, 4, 5), 6 años árboles/vides (5, 6, 7)
    variedadConservaNovedadArt474 true ⟨0⟩ false ⟨0⟩ false = true ∧
    variedadConservaNovedadArt474 true ⟨1⟩ false ⟨0⟩ false = false ∧
    variedadConservaNovedadArt474 true ⟨2⟩ false ⟨0⟩ false = false ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨3⟩ false = true ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨4⟩ false = false ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨5⟩ false = false ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨5⟩ true = true ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨6⟩ true = false ∧
    variedadConservaNovedadArt474 false ⟨0⟩ true ⟨7⟩ true = false ∧
    excepcionConservaNovedadArt475 .pruebasPequenaEscala true = true ∧
    excepcionConservaNovedadArt475 .actoIlicitoOAbuso false = false ∧
    variedadEsDistintaArt476 true = true ∧
    variedadEsDistintaArt476 false = false ∧
    variedadEsEstableArt478 true = true ∧
    variedadEsEstableArt478 false = false ∧
    denominacionVariedadConformeArt479 true true false true = true ∧
    denominacionVariedadConformeArt479 true false true true = true ∧
    denominacionVariedadConformeArt479 true false false true = false ∧
    titularidadObtentorValidaArt480 true false = true ∧
    titularidadObtentorValidaArt480 false false = false ∧
    -- Art. 483 frontera 12 meses (11, 12, 13)
    prioridadObtentorValidaArt483 true ⟨11⟩ true = true ∧
    prioridadObtentorValidaArt483 true ⟨12⟩ true = true ∧
    prioridadObtentorValidaArt483 true ⟨13⟩ true = false ∧
    -- Art. 485 fronteras 18 años y 15 años
    plazoDuracionObtentorAniosArt485 .vid true ⟨10⟩ = ⟨18⟩ ∧
    plazoDuracionObtentorAniosArt485 .otraVariedad true ⟨10⟩ = ⟨15⟩ ∧
    plazoDuracionObtentorAniosArt485 .arbolFrutal false ⟨17⟩ = ⟨17⟩ ∧
    plazoDuracionObtentorAniosArt485 .arbolFrutal false ⟨19⟩ = ⟨18⟩ ∧
    plazoDuracionObtentorAniosArt485 .otraVariedad false ⟨14⟩ = ⟨14⟩ ∧
    plazoDuracionObtentorAniosArt485 .otraVariedad false ⟨16⟩ = ⟨15⟩ := by
  decide

example :
    mantieneMaterialVariedadArt486 true true = true ∧
    mantieneMaterialVariedadArt486 true false = false ∧
    actoOrnamentalRequiereAutorizacionArt487 true false true false = true ∧
    actoOrnamentalRequiereAutorizacionArt487 false true true false = false ∧
    actoObtentorRequiereAutorizacionArt488 false false false true false = true ∧
    actoObtentorRequiereAutorizacionArt488 false false false true true = false ∧
    privilegioAgricultorNoLesionaArt489 false true false false = true ∧
    privilegioAgricultorNoLesionaArt489 true true false false = false ∧
    excepcionGeneralObtentorAplicaArt490 false true false false false = true ∧
    excepcionGeneralObtentorAplicaArt490 false false false false false = false ∧
    intercambioSemillasSinMarcaPermitidoArt491 true false true = true ∧
    intercambioSemillasSinMarcaPermitidoArt491 true true true = false ∧
    derechoObtentorAgotadoArt492 true false false false = true ∧
    derechoObtentorAgotadoArt492 true false true false = false ∧
    derechoObtentorAgotadoArt492 true false true true = true ∧
    transferenciaLicenciaObtentorSurtEfectoArt493 true true = true ∧
    transferenciaLicenciaObtentorSurtEfectoArt493 true false = false ∧
    contratoObtentorInscribibleArt494 true true false true = false ∧
    contratoObtentorInscribibleArt494 true true true true = true ∧
    notificacionDomicilioRegistradoValidaArt495 true = true ∧
    notificacionDomicilioRegistradoValidaArt495 false = false ∧
    procedeCancelacionObtentorArt496 true false false = true ∧
    procedeCancelacionObtentorArt496 false false false = false ∧
    renunciaObtentorSurteEfectoArt497 true true = true ∧
    renunciaObtentorSurteEfectoArt497 true false = false ∧
    procedeNulidadObtentorArt498 false false true false false = true ∧
    procedeNulidadObtentorArt498 false false false false false = false ∧
    -- Art. 499 fronteras 1..4 meses oportuno y +6 meses (hasta 10) gracia
    estadoTasaAnualObtentorArt499 true ⟨12⟩ false = .vigentePorPagoAdelantado ∧
    estadoTasaAnualObtentorArt499 false ⟨0⟩ false = .caducadoDePlenoDerecho ∧
    estadoTasaAnualObtentorArt499 false ⟨1⟩ false = .vigentePagoOportuno ∧
    estadoTasaAnualObtentorArt499 false ⟨2⟩ false = .vigentePagoOportuno ∧
    estadoTasaAnualObtentorArt499 false ⟨3⟩ false = .vigentePagoOportuno ∧
    estadoTasaAnualObtentorArt499 false ⟨4⟩ false = .vigentePagoOportuno ∧
    estadoTasaAnualObtentorArt499 false ⟨5⟩ true = .vigenteEnPlazoGracia ∧
    estadoTasaAnualObtentorArt499 false ⟨5⟩ false = .caducadoDePlenoDerecho ∧
    estadoTasaAnualObtentorArt499 false ⟨9⟩ true = .vigenteEnPlazoGracia ∧
    estadoTasaAnualObtentorArt499 false ⟨10⟩ true = .vigenteEnPlazoGracia ∧
    estadoTasaAnualObtentorArt499 false ⟨11⟩ true = .caducadoDePlenoDerecho ∧
    libreDisponibilidadObtentorValidaArt500 true .interesPublico true true = true ∧
    libreDisponibilidadObtentorValidaArt500 false .emergencia true true = false ∧
    terceroAptoExplotarLibreDisponibilidadArt501 true true true = true ∧
    terceroAptoExplotarLibreDisponibilidadArt501 true false true = false ∧
    libreDisponibilidadSeMantieneArt502 true = true ∧
    libreDisponibilidadSeMantieneArt502 false = false ∧
    licenciaObligatoriaCompetenciaProcedeArt503 true true = true ∧
    licenciaObligatoriaCompetenciaProcedeArt503 false true = false ∧
    licenciaObligatoriaReciprocaValidaArt504 true true true = true ∧
    licenciaObligatoriaReciprocaValidaArt504 true true false = false := by
  decide

example :
    aprobacionComercializacionNEQValidaArt507 true true = true ∧
    aprobacionComercializacionNEQValidaArt507 true false = false ∧
    datosPruebaProtegiblesArt508 true true true = true ∧
    datosPruebaProtegiblesArt508 true false true = false ∧
    -- Art. 509 fronteras 5 años farmacéuticos (4, 5, 6) y 10 años químico-agrícolas (9, 10, 11)
    datosPruebaEnExclusividadArt509 .farmaceutico true true true ⟨4⟩ = true ∧
    datosPruebaEnExclusividadArt509 .farmaceutico true true true ⟨5⟩ = true ∧
    datosPruebaEnExclusividadArt509 .farmaceutico true true true ⟨6⟩ = false ∧
    datosPruebaEnExclusividadArt509 .quimicoAgricola true true true ⟨9⟩ = true ∧
    datosPruebaEnExclusividadArt509 .quimicoAgricola true true true ⟨10⟩ = true ∧
    datosPruebaEnExclusividadArt509 .quimicoAgricola true true true ⟨11⟩ = false ∧
    accesoTerceroInfoNoDivulgadaValidoArt510 false true true true = true ∧
    accesoTerceroInfoNoDivulgadaValidoArt510 true true true true = false ∧
    esLegitimoPoseedorColectivoArt513 .puebloMontubio true = true ∧
    esLegitimoPoseedorColectivoArt513 .comunaLegalmenteReconocida false = false ∧
    personaJuridicaLegitimaPoseedoraCTArt514 true = false ∧
    autorizacionUsoPersonaJuridicaCTArt514 true true = true ∧
    autorizacionUsoPersonaJuridicaCTArt514 true false = false ∧
    subrogacionEstatalCTValidaArt515 true true true = true ∧
    subrogacionEstatalCTValidaArt515 false true true = false ∧
    contratoCTCompartidoValidoArt516 true true true true = true ∧
    contratoCTCompartidoValidoArt516 false true true false = false ∧
    individuoLegitimoPoseedorPorExtincionArt517 true true true = true ∧
    individuoLegitimoPoseedorPorExtincionArt517 true true false = false ∧
    derechosCTFueraTerritorioVigentesArt518 true false = true ∧
    derechosCTFueraTerritorioVigentesArt518 true true = false ∧
    derechosCTTransfronterizosVigentesArt519 true = true ∧
    exigeFormalidadParaProteccionCTArt522 true = false ∧
    depositoCTAnteAutoridadValidoArt523 true true true = true ∧
    depositoCTAnteAutoridadValidoArt523 true false true = false ∧
    apoyoEstatalRegistroComunitarioCTArt524 true true = true ∧
    apoyoEstatalRegistroComunitarioCTArt524 false true = false ∧
    legitimacionImpedirUsoIndebidoCTArt525 true true = true ∧
    legitimacionImpedirUsoIndebidoCTArt525 false true = false ∧
    derechoBeneficiosCTDifundidoArt526 true true = true ∧
    derechoBeneficiosCTDifundidoArt526 true false = false ∧
    solicitudAccesoCTValidaArt529 true true = true ∧
    solicitudAccesoCTValidaArt529 true false = false ∧
    consentimientoInformadoCTValidoArt530 true true true true true = true ∧
    consentimientoInformadoCTValidoArt530 true true true false true = false ∧
    registroDecisionAccesoCTValidoArt531 true = true ∧
    registroDecisionAccesoCTValidoArt531 false = false ∧
    contratoAccesoCTValidoArt532 true true true false true true true = false ∧
    contratoAccesoCTValidoArt532 true true false false true true true = true ∧
    inscripcionContratoCTValidaArt533 true true true true = true ∧
    inscripcionContratoCTValidaArt533 false true true true = false ∧
    resolucionConflictoCTValidaArt534 true true = true ∧
    resolucionConflictoCTValidaArt534 false true = false ∧
    procedeMedidaInfraccionCTArt535 true = true ∧
    procedeMedidaInfraccionCTArt535 false = false ∧
    consejoConsultivoCTCompletoArt536
      [ .representanteNacionalidadesIndigenas, .representantePueblosAfroecuatorianos
      , .representantePueblosMontubios, .representanteInstitucionesEducacionSuperior ] = true ∧
    consejoConsultivoCTCompletoArt536 [.representanteNacionalidadesIndigenas] = false ∧
    protocoloCTObligatorioValidoArt537 true true = true ∧
    protocoloCTObligatorioValidoArt537 false true = false := by
  decide

example :
    debeSuspenderPorLitispendenciaArt538 true false false false = true ∧
    debeSuspenderPorLitispendenciaArt538 true true false false = false ∧
    debeSuspenderPorLitispendenciaArt538 true false true false = true ∧
    debeSuspenderPorLitispendenciaArt538 true false true true = false ∧
    cotitularLegitimadoSoloArt542 true false = true ∧
    cotitularLegitimadoSoloArt542 true true = false ∧
    reconvencionConexaAdmisibleArt543 true true = true ∧
    reconvencionConexaAdmisibleArt543 false true = false ∧
    presuncionAutoriaObraAplicaArt544 true false = true ∧
    presuncionAutoriaObraAplicaArt544 true true = false ∧
    accesoSecretoEmpresarialEnProcesoArt545 true true true = true ∧
    accesoSecretoEmpresarialEnProcesoArt545 true true false = false ∧
    inversionCargaPruebaPatenteAplicaArt546 true true false = true ∧
    inversionCargaPruebaPatenteAplicaArt546 true false true = true ∧
    inversionCargaPruebaPatenteAplicaArt546 true false false = false ∧
    observanciaJudicialEsSumariaArt547 true = true ∧
    observanciaJudicialEsSumariaArt547 false = false ∧
    juezDebeRequerirInfoDIArt548 true = true ∧
    juezDebeRequerirInfoDIArt548 false = false ∧
    impugnacionContenciosaSinAgotarViaArt549 true false = true ∧
    impugnacionContenciosaSinAgotarViaArt549 false true = false ∧
    legitimacionJudicialInfraccionOInminenciaArt550 true true = true ∧
    legitimacionJudicialInfraccionOInminenciaArt550 false true = false ∧
    observanciaNegativaJudicialAdmisibleArt552 false true = true ∧
    observanciaNegativaJudicialAdmisibleArt552 true true = false ∧
    legitimacionAdminInfraccionOInminenciaArt554 true true = true ∧
    legitimacionAdminInfraccionOInminenciaArt554 true false = false ∧
    designacionPeritoAdminValidaArt556 false true true = false ∧
    designacionPeritoAdminValidaArt556 false false true = true ∧
    facultadAdminOficioOParteArt559 true = true ∧
    facultadAdminOficioOParteArt559 false = false ∧
    medidaAdminAutorizadaArt560 .inspeccion = true := by
  decide

example :
    -- Art. 561 frontera 48 horas (47, 48, 49)
    solicitudCautelarAdminValidaArt561 true true ⟨47⟩ = true ∧
    solicitudCautelarAdminValidaArt561 true true ⟨48⟩ = true ∧
    solicitudCautelarAdminValidaArt561 true true ⟨49⟩ = false ∧
    -- Art. 562 frontera 24 horas (23, 24, 25)
    inspeccionYAllanamientoValidoArt562 true true true ⟨23⟩ = true ∧
    inspeccionYAllanamientoValidoArt562 true true true ⟨24⟩ = true ∧
    inspeccionYAllanamientoValidoArt562 true true true ⟨25⟩ = false ∧
    actuacionPericialInspeccionValidaArt564 true true = true ∧
    actuacionPericialInspeccionValidaArt564 false true = false ∧
    medidaCautelarAdminValidaArt565 .otraMedidaRazonableSinAfectarTerceros true true true = true ∧
    medidaCautelarAdminValidaArt565 .otraMedidaRazonableSinAfectarTerceros true false true = false ∧
    bienSujetoCautelarAdminArt566 true true true = false ∧
    bienSujetoCautelarAdminArt566 true true false = true ∧
    -- Art. 567 frontera 15 días (14, 15, 16)
    requerimientoInfoGeneraIndicioEnContraArt567 true ⟨14⟩ = false ∧
    requerimientoInfoGeneraIndicioEnContraArt567 true ⟨15⟩ = false ∧
    requerimientoInfoGeneraIndicioEnContraArt567 true ⟨16⟩ = true ∧
    -- Art. 568 fronteras 1..15 días (0, 1, 2 y 14, 15, 16)
    defensaYPruebaEnTerminoArt568 ⟨0⟩ = false ∧
    defensaYPruebaEnTerminoArt568 ⟨1⟩ = true ∧
    defensaYPruebaEnTerminoArt568 ⟨2⟩ = true ∧
    defensaYPruebaEnTerminoArt568 ⟨14⟩ = true ∧
    defensaYPruebaEnTerminoArt568 ⟨15⟩ = true ∧
    defensaYPruebaEnTerminoArt568 ⟨16⟩ = false ∧
    -- Art. 569 fronteras clausura 3..7 días (2,3,4 y 6,7,8) y multa 15..1420 décimas SBU (14,15,16 y 1419,1420,1421)
    sancionAdminDentroDeRangoArt569 (.clausura ⟨2⟩) = false ∧
    sancionAdminDentroDeRangoArt569 (.clausura ⟨3⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.clausura ⟨4⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.clausura ⟨6⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.clausura ⟨7⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.clausura ⟨8⟩) = false ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨14⟩) = false ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨15⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨16⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨1419⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨1420⟩) = true ∧
    sancionAdminDentroDeRangoArt569 (.multa ⟨1421⟩) = false ∧
    procedeIndemnizacionContraSolicitanteArt570 true false = true ∧
    procedeIndemnizacionContraSolicitanteArt570 false false = false ∧
    cautelarAdminCaducaPorFaltaJuicioArt570 true = false ∧
    aplicaRestriccionCompensacionUsoEstatalArt571 false true true = true ∧
    aplicaRestriccionCompensacionUsoEstatalArt571 false true false = false ∧
    procedeSancionObstruccionArt572 true false (.clausura ⟨5⟩) = true ∧
    procedeSancionObstruccionArt572 false false (.clausura ⟨5⟩) = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque05
