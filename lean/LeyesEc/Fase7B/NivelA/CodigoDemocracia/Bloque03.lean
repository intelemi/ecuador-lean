import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque03

Formalización granular integral de las 93 unidades del Bloque03 de la
**Ley Orgánica Electoral y de Organizaciones Políticas de la República del Ecuador
(Código de la Democracia)**
(`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador`):
- Título III, Cap. IV–V: Cuenta bancaria única electoral, cancelación `30` días, umbral
  de pago bancarizado `$100`, conservación contable `5` años, rendición de cuentas `90` días,
  requerimiento `15` días, conminatoria `15` días, examen `30` días / subsanación `15` días /
  recurso TCE `3` días (Arts. 225–236)
- Título IV, Cap. I–II: Instancias administrativas CNE (`30` días fuera de período, `2`/`3` días
  objeciones e impugnaciones, `15`/`2` días registro electoral), legitimación, requisitos
  formales y aclaración `2` días, admisión `2` días, excusa/recusación (`5` años), plazos TCE
  (`15` días subjetivo, `30` días queja/infracciones, `10` días remoción GAD), apertura urnas
  `8`–`12` días, verificación firmas `3`–`8` días, ejecutoria `3` días, acción de queja (`5`/`2`/`5`
  días, `1`–`30` SBU), revisión de cuentas `5` años, aclaración `2` días (Arts. 237–274)
- Título IV, Cap. III: Infracciones leves (`1`–`5` SBU), graves (`6`–`10` SBU, suspensión `6` meses),
  muy graves (`11`–`50` SBU, `1` año), violencia política de género, financiamiento (`20`–`70` SBU,
  multas `2x`/`4x` exceso `> 30%`, `3x` aporte prohibido), medios (`10`–`50`, `11`–`20`, `25`–`255`
  SBU, veda `10` días), encuestadoras (`25`–`100` SBU), sanciones `3` SBU, `50%` SBU, `10%`/`15%`
  SBU (calamidad `8` días), prescripción `2`/`2`/`4` años (Arts. 275–304)
- Título V, Cap. I–II: Organizaciones políticas, prohibición FFAA/Policía, reserva de nombres,
  inscripción `90` días antes de convocatoria, requisitos y símbolos (Arts. 306–317).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador"
def codigoPadre : String := "CodigoDemocracia"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-225", "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232"
  , "art-233", "art-234", "art-236", "art-237", "art-238", "art-239", "art-240", "art-241"
  , "art-242", "art-243", "art-244", "art-244-1", "art-245", "art-245-1", "art-245-2", "art-245-3"
  , "art-245-4", "art-245-5", "art-246", "art-247", "art-248", "art-248-1", "art-248-2", "art-248-3"
  , "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-256"
  , "art-257", "art-258", "art-259", "art-259-1", "art-259-2", "art-260", "art-262", "art-263"
  , "art-264", "art-265", "art-266", "art-267", "art-268", "art-269-1", "art-269-2", "art-269-3"
  , "art-269-4", "art-270", "art-272", "art-274", "art-275", "art-276", "art-277", "art-278"
  , "art-279", "art-280", "art-281", "art-282", "art-283", "art-284", "art-284-1", "art-284-2"
  , "art-286", "art-290", "art-291", "art-292", "art-295", "art-299", "art-300", "art-301"
  , "art-304", "art-306", "art-307", "art-308", "art-309", "art-310", "art-311", "art-312"
  , "art-313", "art-314", "art-315", "art-316", "art-317"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoCuentaElectoralArt225 where
  | corrienteUnicaElectoral
  | ahorrosSoloJuntaParroquial
  deriving DecidableEq, Repr, BEq

inductive TipoProcesoTCEArt248_2 where
  | recursoSubjetivo
  | accionDeQueja
  | infraccionElectoral
  | conflictoInternoOrganizacion
  | consultaRemocionGAD
  deriving DecidableEq, Repr, BEq

inductive EfectoInasistenciaAudienciaArt251 where
  | celebracionEnRebeldia
  | abandonoYArchivo
  | audienciaInstaladaConPartes
  deriving DecidableEq, Repr, BEq

inductive CategoriaInfraccionArt276 where
  | leve
  | grave
  | muyGrave
  | financiamientoYGasto
  | mediosYEncuestadoras
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionMedioArt282 where
  | generalOEncuestaEnVeda
  | denegacionReplica
  | desigualdadSegundaVuelta
  deriving DecidableEq, Repr, BEq

inductive TipoFaltaCiudadanaArt292 where
  | noSufragar
  | noIntegrarJRV
  deriving DecidableEq, Repr, BEq

inductive AmbitoOrganizacionPoliticaArt310 where
  | partidoNacional
  | movimientoNacional
  | movimientoLocal
  deriving DecidableEq, Repr, BEq

inductive EstadoSancionCuentasArt301 where
  | sinNegativa
  | suspendidaUnPeriodoElectoral
  | eliminadaDefinitivamenteRegistro
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes de dominio jurídico (todas conectadas a funciones ejecutables)
-- ============================================================================

def diasCierreCuentaElectoralArt225 : Dias := ⟨30⟩
def umbralPagoBancarizadoDolaresArt225 : DolaresUSD := ⟨100⟩
def aniosConservacionContableArt229 : Anios := ⟨5⟩
def diasRendicionCuentasArt230 : Dias := ⟨90⟩
def diasRequerimientoCuentasArt233 : Dias := ⟨15⟩
def diasConminatoriaCuentasArt234 : Dias := ⟨15⟩
def diasResolucionExamenCuentasArt236 : Dias := ⟨30⟩
def diasSubsanacionCuentasArt236 : Dias := ⟨15⟩
def diasAuditoriaEspecialArt236 : Dias := ⟨30⟩
def diasRecursoCuentasTCEArt236 : Dias := ⟨3⟩
def diasReclamoFueraEleccionesArt237 : Dias := ⟨30⟩
def diasPresentacionImpugnacionArt238 : Dias := ⟨2⟩
def diasResolucionImpugnacionArt238 : Dias := ⟨3⟩
def diasReclamoRegistroElectoralArt240 : Dias := ⟨15⟩
def diasResolucionRegistroElectoralArt240 : Dias := ⟨2⟩
def diasAclaracionEscritoArt245_2 : Dias := ⟨2⟩
def diasAdmisionCausaTCEArt245_2 : Dias := ⟨2⟩
def aniosIncompatibilidadRecusacionArt248_1 : Anios := ⟨5⟩
def diasSubjetivoTCEArt248_2 : Dias := ⟨15⟩
def diasQuejaEInfraccionesTCEArt248_2 : Dias := ⟨30⟩
def diasRemocionGADTCEArt248_2 : Dias := ⟨10⟩
def diasMinAperturaPaquetesArt250 : Dias := ⟨8⟩
def diasMaxAperturaPaquetesArt250 : Dias := ⟨12⟩
def diasMinVerificacionFirmasArt259_1 : Dias := ⟨3⟩
def diasMaxVerificacionFirmasArt259_1 : Dias := ⟨8⟩
def diasEjecutoriaSentenciaArt263 : Dias := ⟨3⟩
def diasPresentacionQuejaArt270 : Dias := ⟨5⟩
def diasApelacionQuejaArt270 : Dias := ⟨2⟩
def diasResolucionApelacionQuejaArt270 : Dias := ⟨5⟩
def multaMinQuejaSBUArt270 : SBU := ⟨1⟩
def multaMaxQuejaSBUArt270 : SBU := ⟨30⟩
def aniosMaxSuspensionQuejaArt270 : Anios := ⟨2⟩
def aniosPlazoRevisionCuentasArt272 : Anios := ⟨5⟩
def diasAclaracionAmpliacionTCEArt274 : Dias := ⟨2⟩
def multaMinLeveSBUArt277 : SBU := ⟨1⟩
def multaMaxLeveSBUArt277 : SBU := ⟨5⟩
def multaMinGraveSBUArt278 : SBU := ⟨6⟩
def multaMaxGraveSBUArt278 : SBU := ⟨10⟩
def mesesMaxSuspensionGraveArt278 : Meses := ⟨6⟩
def multaMinMuyGraveSBUArt279 : SBU := ⟨11⟩
def multaMaxMuyGraveSBUArt279 : SBU := ⟨50⟩
def mesesMaxSuspensionMuyGraveArt279 : Meses := ⟨12⟩
def multaMinFinanciamientoSBUArt281 : SBU := ⟨20⟩
def multaMaxFinanciamientoSBUArt281 : SBU := ⟨70⟩
def aniosMinSuspensionFinanciamientoArt281 : Anios := ⟨2⟩
def aniosMaxSuspensionFinanciamientoArt281 : Anios := ⟨4⟩
def bpsExcesoGastoCuadrupleArt281 : PuntosBase := ⟨3000⟩
def diasVedaEncuestasMediosArt282 : Dias := ⟨10⟩
def multaMinEncuestadoraSBUArt283 : SBU := ⟨25⟩
def multaMaxEncuestadoraSBUArt283 : SBU := ⟨100⟩
def mesesSuspensionReincidenciaEncuestaArt283 : Meses := ⟨6⟩
def multaFaltaElectoral3SBUArt290 : SBU := ⟨3⟩
def bpsMultaPropagandaYVedaArt291 : PuntosBase := ⟨5000⟩
def bpsMultaNoSufragarArt292 : PuntosBase := ⟨1000⟩
def bpsMultaNoIntegrarJRVArt292 : PuntosBase := ⟨1500⟩
def diasCalamidadDomesticaArt292 : Dias := ⟨8⟩
def aniosPrescripcionAccionYProcesoArt304 : Anios := ⟨2⟩
def aniosPrescripcionSancionArt304 : Anios := ⟨4⟩
def diasPreviosRegistroOrganizacionArt314 : Dias := ⟨90⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

-- Art. 225
def modalidadCuentaElectoralValidaArt225
    (tipo : TipoCuentaElectoralArt225) (exclusivoJuntaParroquial sigiloBancario cuentaExtranjera : Bool)
    (diasPostCampanaCierre : Dias) : Bool :=
  let tipoOk := match tipo with
    | .corrienteUnicaElectoral => true
    | .ahorrosSoloJuntaParroquial => exclusivoJuntaParroquial
  tipoOk && !sigiloBancario && !cuentaExtranjera &&
  diasPostCampanaCierre.valor ≤ diasCierreCuentaElectoralArt225.valor

def pagoEgresoElectoralValidoArt225 (montoDolares : DolaresUSD) (porTransferenciaOCheque tieneRespaldo : Bool) : Bool :=
  tieneRespaldo &&
  (montoDolares.valor ≤ umbralPagoBancarizadoDolaresArt225.valor || porTransferenciaOCheque)

-- Art. 226
def contabilidadOrganizacionValidaArt226 (suscritaPorCPA cuentaSeparadaSubvenciones informeAnualCNE : Bool) : Bool :=
  suscritaPorCPA && cuentaSeparadaSubvenciones && informeAnualCNE

-- Art. 228
def aperturaRegistrosContablesValidaArt228 (notificadaAlOrgano registraTodosAportesYGastos : Bool) : Bool :=
  notificadaAlOrgano && registraTodosAportesYGastos

-- Art. 229
def conservacionContableCumplidaArt229 (aniosConservadosPostJuzgamiento : Anios) : Bool :=
  aniosConservadosPostJuzgamiento.valor ≥ aniosConservacionContableArt229.valor

-- Art. 230
def rendicionCuentasEnPlazoArt230 (diasPostSufragio : Dias) (intervencionCPA balanceConsolidado : Bool) : Bool :=
  intervencionCPA && balanceConsolidado &&
  diasPostSufragio.valor ≤ diasRendicionCuentasArt230.valor

-- Art. 231
def presentacionCuentasOrganoCompetenteArt231 (presentadaAnteCNEODelegado conDocumentosJustificativos : Bool) : Bool :=
  presentadaAnteCNEODelegado && conDocumentosJustificativos

-- Art. 232
def documentacionRendicionCompletaArt232
    (identificacionAportanteOriginal conciliacionesBancarias facturasRespaldo : Bool) : Bool :=
  identificacionAportanteOriginal && conciliacionesBancarias && facturasRespaldo

-- Art. 233
def entregaPorRequerimientoEnPlazoArt233 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor ≤ diasRequerimientoCuentasArt233.valor

-- Art. 234
def entregaPorConminatoriaEnPlazoArt234 (diasDesdeConminatoria : Dias) : Bool :=
  diasDesdeConminatoria.valor ≤ diasConminatoriaCuentasArt234.valor

-- Art. 236
def examenCuentasEnPlazosArt236
    (diasResolucionCNE diasSubsanacion diasAuditoriaEspecial diasRecursoTCE : Dias) : Bool :=
  diasResolucionCNE.valor ≤ diasResolucionExamenCuentasArt236.valor &&
  diasSubsanacion.valor ≤ diasSubsanacionCuentasArt236.valor &&
  diasAuditoriaEspecial.valor ≤ diasAuditoriaEspecialArt236.valor &&
  diasRecursoTCE.valor ≤ diasRecursoCuentasTCEArt236.valor

-- Art. 237
def reclamoCNEFueraEleccionesEnPlazoArt237 (diasResolucion : Dias) : Bool :=
  diasResolucion.valor ≤ diasReclamoFueraEleccionesArt237.valor

-- Art. 238
def impugnacionAdjudicacionEnPlazosArt238 (diasPresentacion diasResolucion : Dias) : Bool :=
  diasPresentacion.valor ≤ diasPresentacionImpugnacionArt238.valor &&
  diasResolucion.valor ≤ diasResolucionImpugnacionArt238.valor

-- Art. 239
def solicitudAdministrativaEnPlazoArt239 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor ≤ diasPresentacionImpugnacionArt238.valor

-- Art. 240
def reclamoRegistroElectoralEnPlazosArt240 (diasPresentacion diasResolucion : Dias) : Bool :=
  diasPresentacion.valor ≤ diasReclamoRegistroElectoralArt240.valor &&
  diasResolucion.valor ≤ diasResolucionRegistroElectoralArt240.valor

-- Art. 241
def peticionCorreccionAdmisibleArt241
    (especificaTipo esObjecionCandidaturas esResultadoNumericoProvisional : Bool) (diasResolucion : Dias) : Bool :=
  especificaTipo && !esObjecionCandidaturas && !esResultadoNumericoProvisional &&
  diasResolucion.valor ≤ diasResolucionImpugnacionArt238.valor

-- Art. 242
def objecionResultadosEnPlazosArt242
    (motivada adjuntaPruebas : Bool) (diasPresentacion diasResolucion : Dias) : Bool :=
  motivada && adjuntaPruebas &&
  diasPresentacion.valor ≤ diasPresentacionImpugnacionArt238.valor &&
  diasResolucion.valor ≤ diasResolucionImpugnacionArt238.valor

-- Art. 243
def impugnacionSegundaInstanciaAdminEnPlazosArt243 (diasPresentacion diasResolucion : Dias) : Bool :=
  diasPresentacion.valor ≤ diasPresentacionImpugnacionArt238.valor &&
  diasResolucion.valor ≤ diasResolucionImpugnacionArt238.valor

-- Art. 244
def tieneLegitimacionActivaArt244 (esSujetoPolitico esVeeduriaCiudadana derechoSubjetivoVulnerado : Bool) : Bool :=
  if esVeeduriaCiudadana then false
  else esSujetoPolitico || derechoSubjetivoVulnerado

-- Art. 244.1
def intervencionTerceroOAmicusAdmisibleArt244_1 (antesDeSentencia interesDirectoOLegitimo esAmicus : Bool) : Bool :=
  antesDeSentencia && (interesDirectoOLegitimo || esAmicus)

-- Art. 245
def recepcionRecursoTCEValidaArt245 (expedienteCompletoYFoliado patrocinioAbogado : Bool) : Bool :=
  expedienteCompletoYFoliado && patrocinioAbogado

-- Art. 245.1
def remisionExpedienteAlTCEEnPlazoArt245_1 (diasRemision : Dias) (expedienteIntegroSinCalificar : Bool) : Bool :=
  expedienteIntegroSinCalificar && diasRemision.valor ≤ diasAdmisionCausaTCEArt245_2.valor

-- Art. 245.2
def tramiteAdmisionEscritoTCEArt245_2 (diasAclaracion diasRemision diasAdmision : Dias) : Bool :=
  diasAclaracion.valor ≤ diasAclaracionEscritoArt245_2.valor &&
  diasRemision.valor ≤ diasAclaracionEscritoArt245_2.valor &&
  diasAdmision.valor ≤ diasAdmisionCausaTCEArt245_2.valor

-- Art. 245.3
def admisionTCEIrrecurribleYFoliadaArt245_3 (debidamenteFoliada : Bool) : Bool :=
  debidamenteFoliada

-- Art. 245.4
def causalInadmisionTCEArt245_4
    (incompetencia faltaAgotamientoInterno pretensionesIncompatibles extemporaneo faltaLegitimacion : Bool) : Bool :=
  incompetencia || faltaAgotamientoInterno || pretensionesIncompatibles || extemporaneo || faltaLegitimacion

-- Art. 246
def senalamientoCasillaYDomicilioValidoArt246 (tieneCasillaPrevio pideCasilla tieneCorreoElectronico : Bool) : Bool :=
  (tieneCasillaPrevio || pideCasilla) && tieneCorreoElectronico

-- Art. 248
def procedeAcumulacionAutosArt248 (identidadSujetoYAccion : Bool) : Bool :=
  identidadSujetoYAccion

-- Art. 248.1 (Nota: num. 7 dice literalmente "no menor a cinco años"; nums. 5,10,11,12,13 dicen dentro de los últimos 5 años)
def procedeRecusacionJuezTCEArt248_1
    (incidentesPreviosMismaParte aniosDesdeVinculoPoliticoOSocietario aniosDesdeAporteONegocio : Nat) : Bool :=
  incidentesPreviosMismaParte == 0 &&
  (aniosDesdeVinculoPoliticoOSocietario ≤ aniosIncompatibilidadRecusacionArt248_1.valor ||
   aniosDesdeAporteONegocio ≥ aniosIncompatibilidadRecusacionArt248_1.valor)

-- Art. 248.2
def plazoResolucionCausaTCEArt248_2 (tipo : TipoProcesoTCEArt248_2) (diasAdmision diasResolucion : Dias) : Bool :=
  let lim := match tipo with
    | .recursoSubjetivo => diasSubjetivoTCEArt248_2.valor
    | .accionDeQueja => diasQuejaEInfraccionesTCEArt248_2.valor
    | .infraccionElectoral => diasQuejaEInfraccionesTCEArt248_2.valor
    | .conflictoInternoOrganizacion => diasQuejaEInfraccionesTCEArt248_2.valor
    | .consultaRemocionGAD => diasRemocionGADTCEArt248_2.valor
  diasAdmision.valor ≤ diasAdmisionCausaTCEArt245_2.valor &&
  diasResolucion.valor ≤ lim

-- Art. 248.3
def suspensionPlazoTCELegitimaArt248_3 (motivoValido razonSecretarial : Bool) : Bool :=
  motivoValido && razonSecretarial

-- Art. 249
def requiereAudienciaOralUnicaArt249 (tipo : TipoProcesoTCEArt248_2) (esAsuntoInternoOGastoOFondo : Bool) : Bool :=
  match tipo with
  | .accionDeQueja | .infraccionElectoral | .conflictoInternoOrganizacion => true
  | .recursoSubjetivo => esAsuntoInternoOGastoOFondo
  | .consultaRemocionGAD => false

-- Art. 250
def aperturaPaquetesEnVentanaArt250 (diasDesdeAuto : Dias) : Bool :=
  diasDesdeAuto.valor ≥ diasMinAperturaPaquetesArt250.valor &&
  diasDesdeAuto.valor ≤ diasMaxAperturaPaquetesArt250.valor

-- Art. 251
def efectoInasistenciaAudienciaArt251 (asisteLegitimadoActivo asisteAccionado : Bool) :
    EfectoInasistenciaAudienciaArt251 :=
  if !asisteLegitimadoActivo then .abandonoYArchivo
  else if !asisteAccionado then .celebracionEnRebeldia
  else .audienciaInstaladaConPartes

-- Art. 259
def suspensionAudienciaValidaArt259 (casoFortuitoOFuerzaMayor debidamenteJustificada : Bool) : Bool :=
  casoFortuitoOFuerzaMayor && debidamenteJustificada

-- Art. 259.1
def verificacionFirmasEnVentanaArt259_1 (diasDesdeAuto : Dias) (cubreCostoSolicitante : Bool) : Bool :=
  cubreCostoSolicitante &&
  diasDesdeAuto.valor ≥ diasMinVerificacionFirmasArt259_1.valor &&
  diasDesdeAuto.valor ≤ diasMaxVerificacionFirmasArt259_1.valor

-- Art. 259.2
def audienciaEstradosAdmisibleArt259_2 (noPreveOtraAudiencia consideradaPertinente : Bool) : Bool :=
  noPreveOtraAudiencia && consideradaPertinente

-- Art. 262
def sentenciaTCEValidaArt262 (motivada resuelveTodosPuntos votoSalvadoMotivadoSiExiste : Bool) : Bool :=
  motivada && resuelveTodosPuntos && votoSalvadoMotivadoSiExiste

-- Art. 263
def sentenciaEjecutoriadaArt263 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor > diasEjecutoriaSentenciaArt263.valor

-- Art. 267
def debeRemitirAFiscaliaArt267 (incumplimientoSentencia indiciosDelitoCOIP : Bool) : Bool :=
  incumplimientoSentencia || indiciosDelitoCOIP

-- Art. 268
def competenciaMaterialTCEArt268 (esMateriaElectoralContenciosa : Bool) : Bool :=
  esMateriaElectoralContenciosa

-- Art. 269.1
def legitimacionRecursoRegistroArt269_1 (esAfectacionColectiva porSiOProcuradorJudicial porProcuradorComun : Bool) : Bool :=
  if esAfectacionColectiva then porProcuradorComun else porSiOProcuradorJudicial

-- Art. 269.2
def legitimacionDirectaCandidatoCPCCSArt269_2 (esCandidatoOPostulanteCPCCS derechoVulnerado : Bool) : Bool :=
  esCandidatoOPostulanteCPCCS && derechoVulnerado

-- Art. 269.3
def recursoNumericoPorErrorAritmeticoArt269_3 (errorAritmeticoEnActa generaPerjuicio : Bool) : Bool :=
  errorAritmeticoEnActa && generaPerjuicio

-- Art. 269.4
def recursoConflictoInternoAdmisibleArt269_4
    (agotoInstanciasInternas organosNoInstalados sinRespuestaInterna : Bool)
    (diasInterposicion diasRemisionExpediente : Dias) : Bool :=
  (agotoInstanciasInternas || organosNoInstalados || sinRespuestaInterna) &&
  diasInterposicion.valor ≤ diasEjecutoriaSentenciaArt263.valor &&
  diasRemisionExpediente.valor ≤ diasAdmisionCausaTCEArt245_2.valor

-- Art. 270
def accionDeQuejaAdmisibleYEnPlazoArt270
    (sobreResolucionJurisdiccional : Bool) (diasDesdeConocimiento diasApelacion diasResolucionPleno : Dias) : Bool :=
  !sobreResolucionJurisdiccional &&
  diasDesdeConocimiento.valor ≤ diasPresentacionQuejaArt270.valor &&
  diasApelacion.valor ≤ diasApelacionQuejaArt270.valor &&
  diasResolucionPleno.valor ≤ diasResolucionApelacionQuejaArt270.valor

def sancionQuejaValidaArt270
    (esConsejeroCNEOJuezTCE : Bool) (multaSBU : SBU) (aniosSuspension : Anios) (destitucion : Bool) : Bool :=
  multaSBU.cantidad ≥ multaMinQuejaSBUArt270.cantidad &&
  multaSBU.cantidad ≤ multaMaxQuejaSBUArt270.cantidad &&
  aniosSuspension.valor ≤ aniosMaxSuspensionQuejaArt270.valor &&
  (!esConsejeroCNEOJuezTCE || (aniosSuspension.valor == 0 && !destitucion))

-- Art. 272
def recursoRevisionCuentasAdmisibleArt272
    (sobreCuentasCampana causalVerificada : Bool) (aniosDesdeResolucionFirme : Anios) : Bool :=
  sobreCuentasCampana && causalVerificada &&
  aniosDesdeResolucionFirme.valor ≤ aniosPlazoRevisionCuentasArt272.valor

-- Art. 274
def pronunciamientoAclaracionEnPlazoArt274 (diasDesdeSolicitud : Dias) : Bool :=
  diasDesdeSolicitud.valor ≤ diasAclaracionAmpliacionTCEArt274.valor

-- Art. 277
def sancionInfraccionLeveValidaArt277 (esVotoFacultativoEnNoExigirCertificado : Bool) (multaSBU : SBU) : Bool :=
  !esVotoFacultativoEnNoExigirCertificado &&
  multaSBU.cantidad ≥ multaMinLeveSBUArt277.cantidad &&
  multaSBU.cantidad ≤ multaMaxLeveSBUArt277.cantidad

-- Art. 278
def sancionInfraccionGraveValidaArt278 (multaSBU : SBU) (mesesSuspension : Meses) : Bool :=
  multaSBU.cantidad ≥ multaMinGraveSBUArt278.cantidad &&
  multaSBU.cantidad ≤ multaMaxGraveSBUArt278.cantidad &&
  mesesSuspension.valor ≤ mesesMaxSuspensionGraveArt278.valor

-- Art. 279
def sancionInfraccionMuyGraveValidaArt279
    (esConsejeroCNE destitucion : Bool) (multaSBU : SBU) (mesesSuspension : Meses) : Bool :=
  multaSBU.cantidad ≥ multaMinMuyGraveSBUArt279.cantidad &&
  multaSBU.cantidad ≤ multaMaxMuyGraveSBUArt279.cantidad &&
  mesesSuspension.valor ≤ mesesMaxSuspensionMuyGraveArt279.valor &&
  (!esConsejeroCNE || (mesesSuspension.valor == 0 && !destitucion))

-- Art. 281
def sancionFinanciamientoEnRangoArt281 (multaSBU : SBU) (aniosSuspension : Anios) : Bool :=
  multaSBU.cantidad ≥ multaMinFinanciamientoSBUArt281.cantidad &&
  multaSBU.cantidad ≤ multaMaxFinanciamientoSBUArt281.cantidad &&
  aniosSuspension.valor ≥ aniosMinSuspensionFinanciamientoArt281.valor &&
  aniosSuspension.valor ≤ aniosMaxSuspensionFinanciamientoArt281.valor

def multaExcesoGastoCentavosArt281 (excesoGasto limitePermitido : CentavosUSD) : CentavosUSD :=
  if limitePermitido.valor > 0 &&
     excesoGasto.valor * 10000 > limitePermitido.valor * bpsExcesoGastoCuadrupleArt281.valor then
    ⟨excesoGasto.valor * 4⟩
  else
    ⟨excesoGasto.valor * 2⟩

def multaAporteProhibidoOIlicitoCentavosArt281 (esAporteProhibidoNum8 : Bool) (montoAporte : CentavosUSD) : CentavosUSD :=
  if esAporteProhibidoNum8 then ⟨montoAporte.valor * 3⟩ else ⟨montoAporte.valor * 2⟩

-- Art. 282
def sancionMedioComunicacionValidaArt282 (tipo : TipoInfraccionMedioArt282) (multaSBU : SBU) : Bool :=
  match tipo with
  | .generalOEncuestaEnVeda => multaSBU.cantidad ≥ 10 && multaSBU.cantidad ≤ 50
  | .denegacionReplica => multaSBU.cantidad ≥ 11 && multaSBU.cantidad ≤ 20
  | .desigualdadSegundaVuelta => multaSBU.cantidad ≥ 25 && multaSBU.cantidad ≤ 255

def encuestaEnPeriodoVedaMediosArt282 (diasAntesComicios : Dias) : Bool :=
  diasAntesComicios.valor ≤ diasVedaEncuestasMediosArt282.valor

-- Art. 283
def sancionEncuestadoraValidaArt283 (multaSBU : SBU) (reincidente : Bool) (mesesSuspension : Meses) : Bool :=
  multaSBU.cantidad ≥ multaMinEncuestadoraSBUArt283.cantidad &&
  multaSBU.cantidad ≤ multaMaxEncuestadoraSBUArt283.cantidad &&
  (!reincidente || mesesSuspension.valor == mesesSuspensionReincidenciaEncuestaArt283.valor)

-- Art. 284
def resolucionInfraccionEnPlazoArt284 (diasDesdeAdmision : Dias) : Bool :=
  diasDesdeAdmision.valor ≤ diasQuejaEInfraccionesTCEArt248_2.valor

-- Art. 284.1
def procesoViolenciaGeneroCumpleGarantiasArt284_1
    (noRevictimizacion patrocinioGratuito enfoqueGenero confidencialidadVictima : Bool) : Bool :=
  noRevictimizacion && patrocinioGratuito && enfoqueGenero && confidencialidadVictima

-- Art. 284.2
def sentenciaViolenciaGeneroCompletaArt284_2 (medidasProteccion reparacionIntegralCOIP : Bool) : Bool :=
  medidasProteccion && reparacionIntegralCOIP

-- Art. 286
def medidaPreventivaCNEProcedenteArt286 (publicidadOEventoContrarioALey : Bool) : Bool :=
  publicidadOEventoContrarioALey

-- Art. 290
def multaInfraccionArt290 (incurreConducta : Bool) : SBU :=
  if incurreConducta then multaFaltaElectoral3SBUArt290 else ⟨0⟩

-- Art. 291
def multaPropagandaAlcoholOArmasCentavosArt291 (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor bpsMultaPropagandaYVedaArt291⟩

-- Art. 292
def multaOmisionSufragioOJRVArt292
    (falta : TipoFaltaCiudadanaArt292) (sbuCentavos : CentavosUSD)
    (votoFacultativo impedimentoMedico diaCalamidadAntes : Bool) (diasAntesCalamidad : Dias) : CentavosUSD :=
  let exentoPorCalamidad := diaCalamidadAntes && diasAntesCalamidad.valor ≤ diasCalamidadDomesticaArt292.valor
  if votoFacultativo || impedimentoMedico || exentoPorCalamidad then ⟨0⟩
  else
    let bps := match falta with
      | .noSufragar => bpsMultaNoSufragarArt292
      | .noIntegrarJRV => bpsMultaNoIntegrarJRVArt292
    ⟨aplicarPuntosBase sbuCentavos.valor bps⟩

-- Art. 295
def procedeInmovilizacionCuentaArt295 (excedeMontoFinanciamientoOGasto : Bool) : Bool :=
  excedeMontoFinanciamientoOGasto

-- Art. 299
def cobroMultaYDebitoEstatalArt299 (enMoraMultas aporteOrigenIlicito : Bool) : Bool :=
  !(enMoraMultas || aporteOrigenIlicito)

-- Art. 300
def habilitadoRecibirFranjasPublicitariasArt300 (multasFirmesYInteresesPagados : Bool) : Bool :=
  multasFirmesYInteresesPagados

-- Art. 301
def estadoPorNegativaCuentasArt301 (negativasConsecutivas : Nat) : EstadoSancionCuentasArt301 :=
  if negativasConsecutivas == 0 then .sinNegativa
  else if negativasConsecutivas == 1 then .suspendidaUnPeriodoElectoral
  else .eliminadaDefinitivamenteRegistro

-- Art. 304
def accionProcesoOSancionPrescritaArt304
    (aniosDesdeInfraccion aniosDesdeDenuncia aniosDesdeFalloEjecutoriado : Anios) : Bool × Bool × Bool :=
  ( aniosDesdeInfraccion.valor ≥ aniosPrescripcionAccionYProcesoArt304.valor
  , aniosDesdeDenuncia.valor ≥ aniosPrescripcionAccionYProcesoArt304.valor
  , aniosDesdeFalloEjecutoriado.valor ≥ aniosPrescripcionSancionArt304.valor
  )

-- Art. 309
def puedeParticiparEnOrganizacionPoliticaArt309 (miembroFFAAOPoliciaEnServicioActivo : Bool) : Bool :=
  !miembroFFAAOPoliciaEnServicioActivo

-- Art. 310
def candidaturaPermitidaPorAmbitoArt310 (ambito : AmbitoOrganizacionPoliticaArt310) (dentroDeSuJurisdiccion : Bool) : Bool :=
  match ambito with
  | .partidoNacional | .movimientoNacional => true
  | .movimientoLocal => dentroDeSuJurisdiccion

-- Art. 311
def usoDenominacionReservadaValidoArt311 (inscritaEnRegistroCNE : Bool) : Bool :=
  inscritaEnRegistroCNE

-- Art. 313
def inscripcionOrganizacionAdmitidaArt313 (cumpleRequisitos legalesHuellasVerificadas : Bool) : Bool :=
  cumpleRequisitos && legalesHuellasVerificadas

-- Art. 314
def habilitadaParaPresentarCandidaturasArt314 (diasRegistroAntesConvocatoria : Dias) : Bool :=
  diasRegistroAntesConvocatoria.valor ≥ diasPreviosRegistroOrganizacionArt314.valor

-- Art. 315
def solicitudInscripcionCompletaArt315 (documentosPresentados : Nat) : Bool :=
  documentosPresentados == 7

-- Art. 316
def nombreYSimbolosOrganizacionLicitosArt316
    (aludePersonasVivas usaFeReligiosa expresaAntagonismos usaNombrePaisOJurisdiccion usaSimbolosPatrios : Bool) : Bool :=
  !(aludePersonasVivas || usaFeReligiosa || expresaAntagonismos || usaNombrePaisOJurisdiccion || usaSimbolosPatrios)

-- Art. 317
def programaGobiernoValidoArt317 (contieneMedidasParaNivelesParticipacion : Bool) : Bool :=
  contieneMedidasParaNivelesParticipacion

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque03 (93 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-225", categoria := .regla_derrotable, resumen := "Cuenta bancaria única electoral corriente (ahorros si exclusiva JPR), cierre en 30 días, pagos > $100 por cheque/transferencia y prohibición de cuentas extranjeras salvo exterior.", funcionesAsociadas := ["modalidadCuentaElectoralValidaArt225", "pagoEgresoElectoralValidoArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Contabilidad suscrita por CPA y cuenta separada para subvenciones estatales con informe anual al CNE.", funcionesAsociadas := ["contabilidadOrganizacionValidaArt226"] }
  , { unidadId := "art-227", categoria := .no_operativa, resumen := "Obligación general de sujeción a Normas Ecuatorianas de Contabilidad y valor probatorio en rendición de cuentas.", funcionesAsociadas := [] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Notificación de apertura de registros contables con aportes, gastos y cumplimiento tributario.", funcionesAsociadas := ["aperturaRegistrosContablesValidaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Conservación obligatoria de registros y contabilidad electoral durante 5 años después de su juzgamiento.", funcionesAsociadas := ["conservacionContableCumplidaArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Liquidación y rendición de cuentas con CPA dentro de 90 días después de cumplido el acto de sufragio.", funcionesAsociadas := ["rendicionCuentasEnPlazoArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Presentación de cuentas ante el CNE o su delegado con todos los documentos justificativos.", funcionesAsociadas := ["presentacionCuentasOrganoCompetenteArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Requisitos de detalle documental (origen, aportante original, rubros, conciliaciones bancarias y facturas).", funcionesAsociadas := ["documentacionRendicionCompletaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Requerimiento de entrega de liquidación vencido el plazo ordinario dentro de máximo 15 días.", funcionesAsociadas := ["entregaPorRequerimientoEnPlazoArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Conminatoria de oficio por 15 días adicionales antes de denunciar ante el Tribunal Contencioso Electoral.", funcionesAsociadas := ["entregaPorConminatoriaEnPlazoArt234"] }
  , { unidadId := "art-236", categoria := .regla_derrotable, resumen := "Examen de cuentas en 30 días, subsanación en 15 días, auditoría especial en 30 días y recurso ante TCE en 3 días.", funcionesAsociadas := ["examenCuentasEnPlazosArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Plazo máximo de 30 días para resolver reclamaciones fuera del período electoral y habilitación al TCE.", funcionesAsociadas := ["reclamoCNEFueraEleccionesEnPlazoArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Impugnación de adjudicación de puestos dentro de 2 días y resolución administrativa en 3 días.", funcionesAsociadas := ["impugnacionAdjudicacionEnPlazosArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Plazo de 2 días desde notificación para corregir, objetar o impugnar resoluciones en sede administrativa.", funcionesAsociadas := ["solicitudAdministrativaEnPlazoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Reclamación por inclusión o domicilio en registro electoral en 15 días y resolución CNE en 2 días.", funcionesAsociadas := ["reclamoRegistroElectoralEnPlazosArt240"] }
  , { unidadId := "art-241", categoria := .regla_derrotable, resumen := "Petición de corrección en 3 días especificando modalidad; improcedente en objeciones de candidaturas y resultados provisionales.", funcionesAsociadas := ["peticionCorreccionAdmisibleArt241"] }
  , { unidadId := "art-242", categoria := .regla_derrotable, resumen := "Derecho de objeción motivada con pruebas (sin exigir copias de actas JRV); 2 días para objetar resultados y 3 para resolver.", funcionesAsociadas := ["objecionResultadosEnPlazosArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Segunda instancia administrativa ante CNE en 2 días desde resolución de Junta Provincial y resolución en 3 días.", funcionesAsociadas := ["impugnacionSegundaInstanciaAdminEnPlazosArt243"] }
  , { unidadId := "art-244", categoria := .regla_derrotable, resumen := "Legitimación activa de sujetos políticos, afectados en derechos subjetivos y exclusión procesal de veedurías.", funcionesAsociadas := ["tieneLegitimacionActivaArt244"] }
  , { unidadId := "art-244-1", categoria := .regla_determinista, resumen := "Intervención de terceros interesados o coadyuvantes y amicus curiae hasta antes de dictar sentencia.", funcionesAsociadas := ["intervencionTerceroOAmicusAdmisibleArt244_1"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Recepción foliada en Secretaría General del TCE y exigencia de patrocinio de abogado.", funcionesAsociadas := ["recepcionRecursoTCEValidaArt245"] }
  , { unidadId := "art-245-1", categoria := .regla_determinista, resumen := "Remisión del expediente íntegro sin calificar dentro de máximo 2 días al Tribunal Contencioso Electoral.", funcionesAsociadas := ["remisionExpedienteAlTCEEnPlazoArt245_1"] }
  , { unidadId := "art-245-2", categoria := .regla_derrotable, resumen := "Requisitos del escrito contencioso, aclaración en 2 días, remisión en 2 días y admisión en 2 días.", funcionesAsociadas := ["tramiteAdmisionEscritoTCEArt245_2"] }
  , { unidadId := "art-245-3", categoria := .regla_determinista, resumen := "Irrecurribilidad del auto de admisión y verificación de foliatura en Secretaría General.", funcionesAsociadas := ["admisionTCEIrrecurribleYFoliadaArt245_3"] }
  , { unidadId := "art-245-4", categoria := .regla_determinista, resumen := "Cinco causales taxativas de inadmisión en causas contencioso electorales.", funcionesAsociadas := ["causalInadmisionTCEArt245_4"] }
  , { unidadId := "art-245-5", categoria := .definicion, resumen := "Define al juez sustanciador y la suspensión secretarial de plazos por incidentes o diligencias.", funcionesAsociadas := [] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Petición obligatoria de casilla contencioso electoral y domicilio electrónico en el escrito inicial.", funcionesAsociadas := ["senalamientoCasillaYDomicilioValidoArt246"] }
  , { unidadId := "art-247", categoria := .no_operativa, resumen := "Regla procedimental general de citaciones y notificaciones físicas y electrónicas.", funcionesAsociadas := [] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Acumulación de autos por identidad de sujeto y acción al proceso admitido en primer lugar.", funcionesAsociadas := ["procedeAcumulacionAutosArt248"] }
  , { unidadId := "art-248-1", categoria := .regla_determinista, resumen := "Trece causales de excusa y recusación (límite de un incidente por parte y ventana de 5 años con anomalía literal en num. 7).", funcionesAsociadas := ["procedeRecusacionJuezTCEArt248_1"] }
  , { unidadId := "art-248-2", categoria := .regla_determinista, resumen := "Plazos TCE: admisión 2 días, subjetivo 15 días, queja/infracciones/conflictos internos 30 días y remoción GAD 10 días.", funcionesAsociadas := ["plazoResolucionCausaTCEArt248_2"] }
  , { unidadId := "art-248-3", categoria := .regla_determinista, resumen := "Suspensión de plazos o términos con constancia secretarial en recusación, apertura de urnas, firmas y revisión.", funcionesAsociadas := ["suspensionPlazoTCELegitimaArt248_3"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Exigencia de audiencia oral única de prueba y alegatos en queja, infracciones y asuntos internos/gasto.", funcionesAsociadas := ["requiereAudienciaOralUnicaArt249"] }
  , { unidadId := "art-250", categoria := .regla_mixta, resumen := "Diligencia de apertura de paquetes electorales y verificación de votos en ventana de 8 a 12 días desde el auto.", funcionesAsociadas := ["aperturaPaquetesEnVentanaArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Efectos de inasistencia a audiencia: rebeldía del accionado o abandono y archivo por ausencia del legitimado activo.", funcionesAsociadas := ["efectoInasistenciaAudienciaArt251"] }
  , { unidadId := "art-252", categoria := .no_operativa, resumen := "Orden formal de instalación de la audiencia oral y lectura de competencia.", funcionesAsociadas := [] }
  , { unidadId := "art-253", categoria := .no_operativa, resumen := "Práctica de pruebas en audiencia y obligación general de comparecencia de testigos y peritos.", funcionesAsociadas := [] }
  , { unidadId := "art-254", categoria := .estandar_abierto { unidadId := "art-254", conceptoIndeterminado := "Incidente que tienda a retardar la sustanciación del proceso", motivoAbstencion := "Calificación discrecional del carácter dilatorio de un incidente procesal sin umbral determinista.", autoridadInterprete := "Juezas, Jueces y Pleno del Tribunal Contencioso Electoral (TCE)" }, resumen := "Rechazo de plano de incidentes dilatorios en el proceso contencioso electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-255", categoria := .no_operativa, resumen := "Obligación secretarial de levantar acta y razón de audiencia oral única.", funcionesAsociadas := [] }
  , { unidadId := "art-256", categoria := .no_operativa, resumen := "Garantía procesal de la persona imputada a ser escuchada y a guardar silencio.", funcionesAsociadas := [] }
  , { unidadId := "art-257", categoria := .no_operativa, resumen := "Resguardo policial y responsabilidad judicial del orden y oralidad en audiencias.", funcionesAsociadas := [] }
  , { unidadId := "art-258", categoria := .no_operativa, resumen := "Publicidad de audiencias y deber de compostura y silencio del público asistente.", funcionesAsociadas := [] }
  , { unidadId := "art-259", categoria := .regla_derrotable, resumen := "Suspensión de audiencias exclusivamente por caso fortuito o fuerza mayor justificado; validez de audiencia telemática.", funcionesAsociadas := ["suspensionAudienciaValidaArt259"] }
  , { unidadId := "art-259-1", categoria := .regla_mixta, resumen := "Diligencia de verificación de firmas entre 3 y 8 días desde el auto con costo a cargo del solicitante.", funcionesAsociadas := ["verificacionFirmasEnVentanaArt259_1"] }
  , { unidadId := "art-259-2", categoria := .regla_mixta, resumen := "Audiencia de estrados excepcional cuando no exista otra audiencia prevista y se estime pertinente.", funcionesAsociadas := ["audienciaEstradosAdmisibleArt259_2"] }
  , { unidadId := "art-260", categoria := .no_operativa, resumen := "Facultad oficiosa del juzgador electoral para requerir documentación previa a sentencia.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Motivación constitucional, congruencia resolutiva de sentencias y voto salvado motivado por separado.", funcionesAsociadas := ["sentenciaTCEValidaArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Fe secretarial de sentencia y ejecutoria transcurrido el plazo de 3 días posteriores a la notificación.", funcionesAsociadas := ["sentenciaEjecutoriadaArt263"] }
  , { unidadId := "art-264", categoria := .no_operativa, resumen := "Notificación de sentencia ejecutoriada a organismos electorales y autoridades competentes.", funcionesAsociadas := [] }
  , { unidadId := "art-265", categoria := .no_operativa, resumen := "Remisión del expediente al CNE o Juntas Provinciales tras sentencia ejecutoriada sobre resultados.", funcionesAsociadas := [] }
  , { unidadId := "art-266", categoria := .no_operativa, resumen := "Valor jurisprudencial, última instancia y cumplimiento inmediato de sentencias y resoluciones del TCE.", funcionesAsociadas := [] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Remisión obligatoria a la Fiscalía General del Estado ante incumplimiento de sentencia o indicios de delito COIP.", funcionesAsociadas := ["debeRemitirAFiscaliaArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Catálogo de seis competencias materiales del Tribunal Contencioso Electoral.", funcionesAsociadas := ["competenciaMaterialTCEArt268"] }
  , { unidadId := "art-269-1", categoria := .regla_derrotable, resumen := "Legitimación individual en recursos de registro electoral salvo afectación colectiva mediante procurador común.", funcionesAsociadas := ["legitimacionRecursoRegistroArt269_1"] }
  , { unidadId := "art-269-2", categoria := .regla_determinista, resumen := "Legitimación directa de candidatas, candidatos y postulantes al CPCCS para recurso subjetivo.", funcionesAsociadas := ["legitimacionDirectaCandidatoCPCCSArt269_2"] }
  , { unidadId := "art-269-3", categoria := .regla_determinista, resumen := "Procedencia del recurso subjetivo sobre resultados numéricos únicamente por errores aritméticos con perjuicio.", funcionesAsociadas := ["recursoNumericoPorErrorAritmeticoArt269_3"] }
  , { unidadId := "art-269-4", categoria := .regla_derrotable, resumen := "Recurso por conflictos internos partidarios en 3 días previo agotamiento de instancia interna y remisión en 2 días.", funcionesAsociadas := ["recursoConflictoInternoAdmisibleArt269_4"] }
  , { unidadId := "art-270", categoria := .regla_derrotable, resumen := "Acción de queja en 5 días (apelación 2, Pleno 5), multa 1–30 SBU, suspensión hasta 2 años y exclusión de resoluciones jurisdiccionales.", funcionesAsociadas := ["accionDeQuejaAdmisibleYEnPlazoArt270", "sancionQuejaValidaArt270"] }
  , { unidadId := "art-272", categoria := .regla_derrotable, resumen := "Recurso excepcional de revisión ante el Pleno en 5 años únicamente sobre examen y juzgamiento de cuentas de campaña.", funcionesAsociadas := ["recursoRevisionCuentasAdmisibleArt272"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Plazo de 2 días para que el juez o TCE resuelva solicitudes de aclaración o ampliación.", funcionesAsociadas := ["pronunciamientoAclaracionEnPlazoArt274"] }
  , { unidadId := "art-275", categoria := .definicion, resumen := "Define infracción electoral y preserva de forma autónoma las acciones y sanciones del COIP.", funcionesAsociadas := [] }
  , { unidadId := "art-276", categoria := .definicion, resumen := "Clasificación en cinco categorías de infracciones electorales.", funcionesAsociadas := ["CategoriaInfraccionArt276"] }
  , { unidadId := "art-277", categoria := .regla_derrotable, resumen := "Infracciones electorales leves sancionadas con multa de 1 a 5 SBU (excluyendo voto facultativo en num. 1).", funcionesAsociadas := ["sancionInfraccionLeveValidaArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Infracciones electorales graves sancionadas con multa de 6 a 10 SBU, destitución y/o suspensión hasta 6 meses.", funcionesAsociadas := ["sancionInfraccionGraveValidaArt278"] }
  , { unidadId := "art-279", categoria := .regla_derrotable, resumen := "Infracciones electorales muy graves con multa de 11 a 50 SBU, destitución y/o suspensión hasta 1 año (consejeros CNE solo pecuniaria).", funcionesAsociadas := ["sancionInfraccionMuyGraveValidaArt279"] }
  , { unidadId := "art-280", categoria := .definicion, resumen := "Define la violencia política de género y enumera trece conductas constitutivas.", funcionesAsociadas := [] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Sanciones de financiamiento y gasto electoral: 20–70 SBU, suspensión 2–4 años, multas 2x/4x por exceso > 30% y 3x por aporte prohibido.", funcionesAsociadas := ["sancionFinanciamientoEnRangoArt281", "multaExcesoGastoCentavosArt281", "multaAporteProhibidoOIlicitoCentavosArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Infracciones de medios: 10–50 SBU (veda encuestas 10 días), 11–20 SBU por denegar réplica y 25–255 SBU en segunda vuelta.", funcionesAsociadas := ["sancionMedioComunicacionValidaArt282", "encuestaEnPeriodoVedaMediosArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Infracciones de encuestadoras: 25–100 SBU, suspensión de 6 meses y cancelación por reincidencia.", funcionesAsociadas := ["sancionEncuestadoraValidaArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Iniciación por reclamo/denuncia y plazo de 30 días desde la admisión para resolver infracciones electorales.", funcionesAsociadas := ["resolucionInfraccionEnPlazoArt284"] }
  , { unidadId := "art-284-1", categoria := .regla_determinista, resumen := "Ocho reglas procesales obligatorias en causas de violencia política de género.", funcionesAsociadas := ["procesoViolenciaGeneroCumpleGarantiasArt284_1"] }
  , { unidadId := "art-284-2", categoria := .regla_determinista, resumen := "Contenido obligatorio de sentencia condenatoria en violencia política de género (protección y reparación integral).", funcionesAsociadas := ["sentenciaViolenciaGeneroCompletaArt284_2"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Potestad preventiva y suspensiva del CNE sobre publicidad, eventos o hechos contrarios a la ley.", funcionesAsociadas := ["medidaPreventivaCNEProcedenteArt286"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Multa fija de 3 SBU por retardo de documentos, uso indebido de firmas, retención de cédula o alteración del voto.", funcionesAsociadas := ["multaInfraccionArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Multa del 50% (5000 bps) de 1 SBU por propaganda prohibida, alcohol en veda, embriaguez, alteración o armas.", funcionesAsociadas := ["multaPropagandaAlcoholOArmasCentavosArt291"] }
  , { unidadId := "art-292", categoria := .regla_derrotable, resumen := "Multa del 10% de 1 SBU por no sufragar y 15% por no integrar JRV, con eximentes (voto facultativo, salud, calamidad hasta 8 días antes).", funcionesAsociadas := ["multaOmisionSufragioOJRVArt292"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Inmovilización de la cuenta bancaria única electoral ante exceso de montos de financiamiento o gasto.", funcionesAsociadas := ["procedeInmovilizacionCuentaArt295"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Recaudación coactiva en Cuenta Multas y retención del financiamiento estatal ante mora o aportes ilícitos.", funcionesAsociadas := ["cobroMultaYDebitoEstatalArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Pérdida del derecho a franjas publicitarias por falta de pago de multas en firme e intereses.", funcionesAsociadas := ["habilitadoRecibirFranjasPublicitariasArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Suspensión por un período electoral ante negativa a presentar cuentas y eliminación definitiva por reincidencia.", funcionesAsociadas := ["estadoPorNegativaCuentasArt301"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Prescripción de 2 años para denunciar, 2 años del proceso y 4 años de la sanción desde fallo ejecutoriado.", funcionesAsociadas := ["accionProcesoOSancionPrescritaArt304"] }
  , { unidadId := "art-306", categoria := .no_operativa, resumen := "Principios constitucionales y democráticos rectores de las organizaciones políticas.", funcionesAsociadas := [] }
  , { unidadId := "art-307", categoria := .no_operativa, resumen := "Delimitación general del ámbito material del Título de Organizaciones Políticas.", funcionesAsociadas := [] }
  , { unidadId := "art-308", categoria := .definicion, resumen := "Define a partidos y movimientos políticos como organizaciones públicas no estatales.", funcionesAsociadas := [] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Prohibición a miembros de FFAA y Policía Nacional en servicio activo de integrar organizaciones políticas.", funcionesAsociadas := ["puedeParticiparEnOrganizacionPoliticaArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Ámbito territorial de candidaturas según carácter nacional de partidos o jurisdicción de movimientos.", funcionesAsociadas := ["candidaturaPermitidaPorAmbitoArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Reserva exclusiva de denominaciones partido político, movimiento político y alianza al registro del CNE.", funcionesAsociadas := ["usoDenominacionReservadaValidoArt311"] }
  , { unidadId := "art-312", categoria := .no_operativa, resumen := "Catálogo programático de funciones generales de cumplimiento por las organizaciones políticas.", funcionesAsociadas := [] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Trámite registral de inscripción ante el CNE, verificación de huellas y otorgamiento de personería jurídica.", funcionesAsociadas := ["inscripcionOrganizacionAdmitidaArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Exigencia de registro legal de la organización política hasta 90 días antes de la convocatoria a elecciones.", funcionesAsociadas := ["habilitadaParaPresentarCandidaturasArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Exigencia de los siete documentos habilitantes para solicitar inscripción en el Registro.", funcionesAsociadas := ["solicitudInscripcionCompletaArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Prohibiciones sobre denominación y símbolos (personas vivas, fe religiosa, antagonismos, país/jurisdicción, símbolos patrios).", funcionesAsociadas := ["nombreYSimbolosOrganizacionLicitosArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Obligación de que el programa de gobierno contenga medidas acordes al nivel de gobierno respectivo.", funcionesAsociadas := ["programaGobiernoValidoArt317"] }
  ]

-- ============================================================================
-- 5. Teoremas universales de cobertura y propiedades jurídicas sustantivas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_democracia_b3_consejero_cne_solo_pecuniaria_art279 :
    ∀ (m : SBU) (meses : Meses),
      meses.valor > 0 →
      sancionInfraccionMuyGraveValidaArt279 true false m meses = false := by
  intro m meses hm
  unfold sancionInfraccionMuyGraveValidaArt279
  have hne : (meses.valor == 0) = false := by
    cases h : meses.valor with
    | zero => omega
    | succ _ => rfl
  simp [hne]

theorem thm_democracia_b3_exceso_mayor_30pct_cuadruple_art281 :
    ∀ (exceso lim : CentavosUSD),
      lim.valor > 0 →
      exceso.valor * 10000 > lim.valor * bpsExcesoGastoCuadrupleArt281.valor →
      multaExcesoGastoCentavosArt281 exceso lim = ⟨exceso.valor * 4⟩ := by
  intro exceso lim hlim hex
  unfold multaExcesoGastoCentavosArt281
  simp only [hlim, hex, decide_true, Bool.and_self, ↓reduceIte]

theorem thm_democracia_b3_multa_omision_sufragio_monotona_art292 :
    ∀ (f : TipoFaltaCiudadanaArt292) (s1 s2 : CentavosUSD),
      s1.valor ≤ s2.valor →
      (multaOmisionSufragioOJRVArt292 f s1 false false false ⟨0⟩).valor ≤
      (multaOmisionSufragioOJRVArt292 f s2 false false false ⟨0⟩).valor := by
  intro f s1 s2 hs
  unfold multaOmisionSufragioOJRVArt292
  cases f <;> exact aplicarPuntosBase_monotono s1.valor s2.valor _ hs

theorem thm_democracia_b3_voto_facultativo_exento_multa_art292 :
    ∀ (f : TipoFaltaCiudadanaArt292) (s : CentavosUSD) (imp cal : Bool) (d : Dias),
      multaOmisionSufragioOJRVArt292 f s true imp cal d = ⟨0⟩ := by
  intro f s imp cal d
  rfl

theorem thm_democracia_b3_veeduria_no_es_parte_procesal_art244 :
    ∀ (sp ds : Bool),
      tieneLegitimacionActivaArt244 sp true ds = false := by
  intro sp ds
  rfl

theorem thm_democracia_b3_ffaa_policia_activo_prohibido_art309 :
    puedeParticiparEnOrganizacionPoliticaArt309 true = false := by
  rfl

theorem thm_democracia_b3_mora_impide_financiamiento_estatal_art299 :
    ∀ (il : Bool), cobroMultaYDebitoEstatalArt299 true il = false := by
  intro il
  rfl

theorem thm_democracia_b3_multa_medios_monotona_art291 :
    ∀ (s1 s2 : CentavosUSD),
      s1.valor ≤ s2.valor →
      (multaPropagandaAlcoholOArmasCentavosArt291 s1).valor ≤
      (multaPropagandaAlcoholOArmasCentavosArt291 s2).valor := by
  intro s1 s2 hs
  unfold multaPropagandaAlcoholOArmasCentavosArt291
  exact aplicarPuntosBase_monotono s1.valor s2.valor bpsMultaPropagandaYVedaArt291 hs

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura total
-- ============================================================================

example :
    modalidadCuentaElectoralValidaArt225 .corrienteUnicaElectoral false false false ⟨29⟩ = true ∧
    modalidadCuentaElectoralValidaArt225 .corrienteUnicaElectoral false false false ⟨30⟩ = true ∧
    modalidadCuentaElectoralValidaArt225 .corrienteUnicaElectoral false false false ⟨31⟩ = false ∧
    modalidadCuentaElectoralValidaArt225 .ahorrosSoloJuntaParroquial true false false ⟨30⟩ = true ∧
    modalidadCuentaElectoralValidaArt225 .ahorrosSoloJuntaParroquial false false false ⟨30⟩ = false ∧
    pagoEgresoElectoralValidoArt225 ⟨99⟩ false true = true ∧
    pagoEgresoElectoralValidoArt225 ⟨100⟩ false true = true ∧
    pagoEgresoElectoralValidoArt225 ⟨101⟩ false true = false ∧
    pagoEgresoElectoralValidoArt225 ⟨101⟩ true true = true ∧
    contabilidadOrganizacionValidaArt226 true true true = true ∧
    contabilidadOrganizacionValidaArt226 false true true = false ∧
    aperturaRegistrosContablesValidaArt228 true true = true ∧
    aperturaRegistrosContablesValidaArt228 false true = false ∧
    conservacionContableCumplidaArt229 ⟨4⟩ = false ∧
    conservacionContableCumplidaArt229 ⟨5⟩ = true ∧
    conservacionContableCumplidaArt229 ⟨6⟩ = true ∧
    rendicionCuentasEnPlazoArt230 ⟨89⟩ true true = true ∧
    rendicionCuentasEnPlazoArt230 ⟨90⟩ true true = true ∧
    rendicionCuentasEnPlazoArt230 ⟨91⟩ true true = false ∧
    presentacionCuentasOrganoCompetenteArt231 true true = true ∧
    presentacionCuentasOrganoCompetenteArt231 true false = false ∧
    documentacionRendicionCompletaArt232 true true true = true ∧
    documentacionRendicionCompletaArt232 true false true = false ∧
    entregaPorRequerimientoEnPlazoArt233 ⟨14⟩ = true ∧
    entregaPorRequerimientoEnPlazoArt233 ⟨15⟩ = true ∧
    entregaPorRequerimientoEnPlazoArt233 ⟨16⟩ = false ∧
    entregaPorConminatoriaEnPlazoArt234 ⟨14⟩ = true ∧
    entregaPorConminatoriaEnPlazoArt234 ⟨15⟩ = true ∧
    entregaPorConminatoriaEnPlazoArt234 ⟨16⟩ = false ∧
    examenCuentasEnPlazosArt236 ⟨29⟩ ⟨15⟩ ⟨30⟩ ⟨3⟩ = true ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨15⟩ ⟨30⟩ ⟨3⟩ = true ∧
    examenCuentasEnPlazosArt236 ⟨31⟩ ⟨15⟩ ⟨30⟩ ⟨3⟩ = false ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨14⟩ ⟨30⟩ ⟨3⟩ = true ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨16⟩ ⟨30⟩ ⟨3⟩ = false ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨15⟩ ⟨29⟩ ⟨3⟩ = true ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨15⟩ ⟨31⟩ ⟨3⟩ = false ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨15⟩ ⟨30⟩ ⟨2⟩ = true ∧
    examenCuentasEnPlazosArt236 ⟨30⟩ ⟨15⟩ ⟨30⟩ ⟨4⟩ = false := by
  decide

example :
    reclamoCNEFueraEleccionesEnPlazoArt237 ⟨29⟩ = true ∧
    reclamoCNEFueraEleccionesEnPlazoArt237 ⟨30⟩ = true ∧
    reclamoCNEFueraEleccionesEnPlazoArt237 ⟨31⟩ = false ∧
    impugnacionAdjudicacionEnPlazosArt238 ⟨1⟩ ⟨3⟩ = true ∧
    impugnacionAdjudicacionEnPlazosArt238 ⟨2⟩ ⟨3⟩ = true ∧
    impugnacionAdjudicacionEnPlazosArt238 ⟨3⟩ ⟨3⟩ = false ∧
    impugnacionAdjudicacionEnPlazosArt238 ⟨2⟩ ⟨2⟩ = true ∧
    impugnacionAdjudicacionEnPlazosArt238 ⟨2⟩ ⟨4⟩ = false ∧
    solicitudAdministrativaEnPlazoArt239 ⟨1⟩ = true ∧
    solicitudAdministrativaEnPlazoArt239 ⟨2⟩ = true ∧
    solicitudAdministrativaEnPlazoArt239 ⟨3⟩ = false ∧
    reclamoRegistroElectoralEnPlazosArt240 ⟨14⟩ ⟨2⟩ = true ∧
    reclamoRegistroElectoralEnPlazosArt240 ⟨15⟩ ⟨2⟩ = true ∧
    reclamoRegistroElectoralEnPlazosArt240 ⟨16⟩ ⟨2⟩ = false ∧
    reclamoRegistroElectoralEnPlazosArt240 ⟨15⟩ ⟨1⟩ = true ∧
    reclamoRegistroElectoralEnPlazosArt240 ⟨15⟩ ⟨3⟩ = false ∧
    peticionCorreccionAdmisibleArt241 true false false ⟨3⟩ = true ∧
    peticionCorreccionAdmisibleArt241 true true false ⟨3⟩ = false ∧
    objecionResultadosEnPlazosArt242 true true ⟨2⟩ ⟨3⟩ = true ∧
    objecionResultadosEnPlazosArt242 true true ⟨3⟩ ⟨3⟩ = false ∧
    impugnacionSegundaInstanciaAdminEnPlazosArt243 ⟨2⟩ ⟨3⟩ = true ∧
    impugnacionSegundaInstanciaAdminEnPlazosArt243 ⟨2⟩ ⟨4⟩ = false ∧
    tieneLegitimacionActivaArt244 true false false = true ∧
    tieneLegitimacionActivaArt244 true true false = false ∧
    intervencionTerceroOAmicusAdmisibleArt244_1 true true false = true ∧
    intervencionTerceroOAmicusAdmisibleArt244_1 false true false = false ∧
    recepcionRecursoTCEValidaArt245 true true = true ∧
    recepcionRecursoTCEValidaArt245 false true = false ∧
    remisionExpedienteAlTCEEnPlazoArt245_1 ⟨2⟩ true = true ∧
    remisionExpedienteAlTCEEnPlazoArt245_1 ⟨3⟩ true = false ∧
    tramiteAdmisionEscritoTCEArt245_2 ⟨1⟩ ⟨2⟩ ⟨2⟩ = true ∧
    tramiteAdmisionEscritoTCEArt245_2 ⟨2⟩ ⟨2⟩ ⟨2⟩ = true ∧
    tramiteAdmisionEscritoTCEArt245_2 ⟨3⟩ ⟨2⟩ ⟨2⟩ = false ∧
    tramiteAdmisionEscritoTCEArt245_2 ⟨2⟩ ⟨3⟩ ⟨2⟩ = false ∧
    tramiteAdmisionEscritoTCEArt245_2 ⟨2⟩ ⟨2⟩ ⟨3⟩ = false ∧
    admisionTCEIrrecurribleYFoliadaArt245_3 true = true ∧
    admisionTCEIrrecurribleYFoliadaArt245_3 false = false ∧
    causalInadmisionTCEArt245_4 false false false false false = false ∧
    causalInadmisionTCEArt245_4 true false false false false = true ∧
    senalamientoCasillaYDomicilioValidoArt246 false true true = true ∧
    senalamientoCasillaYDomicilioValidoArt246 false false true = false ∧
    procedeAcumulacionAutosArt248 true = true ∧
    procedeAcumulacionAutosArt248 false = false := by
  decide

example :
    procedeRecusacionJuezTCEArt248_1 0 4 4 = true ∧
    procedeRecusacionJuezTCEArt248_1 0 5 4 = true ∧
    procedeRecusacionJuezTCEArt248_1 0 6 4 = false ∧
    procedeRecusacionJuezTCEArt248_1 0 6 5 = true ∧
    procedeRecusacionJuezTCEArt248_1 1 3 5 = false ∧
    plazoResolucionCausaTCEArt248_2 .recursoSubjetivo ⟨2⟩ ⟨14⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .recursoSubjetivo ⟨2⟩ ⟨15⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .recursoSubjetivo ⟨2⟩ ⟨16⟩ = false ∧
    plazoResolucionCausaTCEArt248_2 .accionDeQueja ⟨2⟩ ⟨29⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .accionDeQueja ⟨2⟩ ⟨30⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .accionDeQueja ⟨2⟩ ⟨31⟩ = false ∧
    plazoResolucionCausaTCEArt248_2 .consultaRemocionGAD ⟨2⟩ ⟨9⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .consultaRemocionGAD ⟨2⟩ ⟨10⟩ = true ∧
    plazoResolucionCausaTCEArt248_2 .consultaRemocionGAD ⟨2⟩ ⟨11⟩ = false ∧
    suspensionPlazoTCELegitimaArt248_3 true true = true ∧
    suspensionPlazoTCELegitimaArt248_3 true false = false ∧
    requiereAudienciaOralUnicaArt249 .accionDeQueja false = true ∧
    requiereAudienciaOralUnicaArt249 .consultaRemocionGAD false = false ∧
    aperturaPaquetesEnVentanaArt250 ⟨7⟩ = false ∧
    aperturaPaquetesEnVentanaArt250 ⟨8⟩ = true ∧
    aperturaPaquetesEnVentanaArt250 ⟨9⟩ = true ∧
    aperturaPaquetesEnVentanaArt250 ⟨11⟩ = true ∧
    aperturaPaquetesEnVentanaArt250 ⟨12⟩ = true ∧
    aperturaPaquetesEnVentanaArt250 ⟨13⟩ = false ∧
    efectoInasistenciaAudienciaArt251 false true = .abandonoYArchivo ∧
    efectoInasistenciaAudienciaArt251 true false = .celebracionEnRebeldia ∧
    efectoInasistenciaAudienciaArt251 true true = .audienciaInstaladaConPartes ∧
    suspensionAudienciaValidaArt259 true true = true ∧
    suspensionAudienciaValidaArt259 true false = false ∧
    verificacionFirmasEnVentanaArt259_1 ⟨2⟩ true = false ∧
    verificacionFirmasEnVentanaArt259_1 ⟨3⟩ true = true ∧
    verificacionFirmasEnVentanaArt259_1 ⟨4⟩ true = true ∧
    verificacionFirmasEnVentanaArt259_1 ⟨7⟩ true = true ∧
    verificacionFirmasEnVentanaArt259_1 ⟨8⟩ true = true ∧
    verificacionFirmasEnVentanaArt259_1 ⟨9⟩ true = false ∧
    audienciaEstradosAdmisibleArt259_2 true true = true ∧
    audienciaEstradosAdmisibleArt259_2 false true = false := by
  decide

example :
    sentenciaTCEValidaArt262 true true true = true ∧
    sentenciaTCEValidaArt262 false true true = false ∧
    sentenciaEjecutoriadaArt263 ⟨2⟩ = false ∧
    sentenciaEjecutoriadaArt263 ⟨3⟩ = false ∧
    sentenciaEjecutoriadaArt263 ⟨4⟩ = true ∧
    debeRemitirAFiscaliaArt267 false false = false ∧
    debeRemitirAFiscaliaArt267 true false = true ∧
    competenciaMaterialTCEArt268 true = true ∧
    competenciaMaterialTCEArt268 false = false ∧
    legitimacionRecursoRegistroArt269_1 false true false = true ∧
    legitimacionRecursoRegistroArt269_1 true false true = true ∧
    legitimacionRecursoRegistroArt269_1 true true false = false ∧
    legitimacionDirectaCandidatoCPCCSArt269_2 true true = true ∧
    legitimacionDirectaCandidatoCPCCSArt269_2 true false = false ∧
    recursoNumericoPorErrorAritmeticoArt269_3 true true = true ∧
    recursoNumericoPorErrorAritmeticoArt269_3 false true = false ∧
    recursoConflictoInternoAdmisibleArt269_4 true false false ⟨3⟩ ⟨2⟩ = true ∧
    recursoConflictoInternoAdmisibleArt269_4 true false false ⟨4⟩ ⟨2⟩ = false ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨4⟩ ⟨2⟩ ⟨5⟩ = true ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨5⟩ ⟨2⟩ ⟨5⟩ = true ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨6⟩ ⟨2⟩ ⟨5⟩ = false ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨5⟩ ⟨1⟩ ⟨5⟩ = true ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨5⟩ ⟨3⟩ ⟨5⟩ = false ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨5⟩ ⟨2⟩ ⟨4⟩ = true ∧
    accionDeQuejaAdmisibleYEnPlazoArt270 false ⟨5⟩ ⟨2⟩ ⟨6⟩ = false ∧
    sancionQuejaValidaArt270 false ⟨0⟩ ⟨1⟩ false = false ∧
    sancionQuejaValidaArt270 false ⟨1⟩ ⟨1⟩ false = true ∧
    sancionQuejaValidaArt270 false ⟨2⟩ ⟨2⟩ false = true ∧
    sancionQuejaValidaArt270 false ⟨29⟩ ⟨2⟩ false = true ∧
    sancionQuejaValidaArt270 false ⟨30⟩ ⟨2⟩ false = true ∧
    sancionQuejaValidaArt270 false ⟨31⟩ ⟨2⟩ false = false ∧
    sancionQuejaValidaArt270 false ⟨10⟩ ⟨3⟩ false = false ∧
    recursoRevisionCuentasAdmisibleArt272 true true ⟨4⟩ = true ∧
    recursoRevisionCuentasAdmisibleArt272 true true ⟨5⟩ = true ∧
    recursoRevisionCuentasAdmisibleArt272 true true ⟨6⟩ = false ∧
    pronunciamientoAclaracionEnPlazoArt274 ⟨1⟩ = true ∧
    pronunciamientoAclaracionEnPlazoArt274 ⟨2⟩ = true ∧
    pronunciamientoAclaracionEnPlazoArt274 ⟨3⟩ = false := by
  decide

example :
    sancionInfraccionLeveValidaArt277 false ⟨0⟩ = false ∧
    sancionInfraccionLeveValidaArt277 false ⟨1⟩ = true ∧
    sancionInfraccionLeveValidaArt277 false ⟨2⟩ = true ∧
    sancionInfraccionLeveValidaArt277 false ⟨4⟩ = true ∧
    sancionInfraccionLeveValidaArt277 false ⟨5⟩ = true ∧
    sancionInfraccionLeveValidaArt277 false ⟨6⟩ = false ∧
    sancionInfraccionGraveValidaArt278 ⟨5⟩ ⟨6⟩ = false ∧
    sancionInfraccionGraveValidaArt278 ⟨6⟩ ⟨6⟩ = true ∧
    sancionInfraccionGraveValidaArt278 ⟨7⟩ ⟨5⟩ = true ∧
    sancionInfraccionGraveValidaArt278 ⟨9⟩ ⟨6⟩ = true ∧
    sancionInfraccionGraveValidaArt278 ⟨10⟩ ⟨6⟩ = true ∧
    sancionInfraccionGraveValidaArt278 ⟨11⟩ ⟨6⟩ = false ∧
    sancionInfraccionGraveValidaArt278 ⟨8⟩ ⟨7⟩ = false ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨10⟩ ⟨12⟩ = false ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨11⟩ ⟨12⟩ = true ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨12⟩ ⟨11⟩ = true ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨49⟩ ⟨12⟩ = true ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨50⟩ ⟨12⟩ = true ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨51⟩ ⟨12⟩ = false ∧
    sancionInfraccionMuyGraveValidaArt279 false true ⟨30⟩ ⟨13⟩ = false ∧
    sancionFinanciamientoEnRangoArt281 ⟨19⟩ ⟨2⟩ = false ∧
    sancionFinanciamientoEnRangoArt281 ⟨20⟩ ⟨2⟩ = true ∧
    sancionFinanciamientoEnRangoArt281 ⟨21⟩ ⟨3⟩ = true ∧
    sancionFinanciamientoEnRangoArt281 ⟨69⟩ ⟨4⟩ = true ∧
    sancionFinanciamientoEnRangoArt281 ⟨70⟩ ⟨4⟩ = true ∧
    sancionFinanciamientoEnRangoArt281 ⟨71⟩ ⟨4⟩ = false ∧
    sancionFinanciamientoEnRangoArt281 ⟨40⟩ ⟨1⟩ = false ∧
    sancionFinanciamientoEnRangoArt281 ⟨40⟩ ⟨5⟩ = false ∧
    multaExcesoGastoCentavosArt281 ⟨3000⟩ ⟨10000⟩ = ⟨6000⟩ ∧
    multaExcesoGastoCentavosArt281 ⟨3001⟩ ⟨10000⟩ = ⟨12004⟩ ∧
    multaAporteProhibidoOIlicitoCentavosArt281 true ⟨1000⟩ = ⟨3000⟩ ∧
    multaAporteProhibidoOIlicitoCentavosArt281 false ⟨1000⟩ = ⟨2000⟩ := by
  decide

example :
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨9⟩ = false ∧
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨10⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨11⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨49⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨50⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .generalOEncuestaEnVeda ⟨51⟩ = false ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨10⟩ = false ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨11⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨12⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨19⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨20⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .denegacionReplica ⟨21⟩ = false ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨24⟩ = false ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨25⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨26⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨254⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨255⟩ = true ∧
    sancionMedioComunicacionValidaArt282 .desigualdadSegundaVuelta ⟨256⟩ = false ∧
    encuestaEnPeriodoVedaMediosArt282 ⟨9⟩ = true ∧
    encuestaEnPeriodoVedaMediosArt282 ⟨10⟩ = true ∧
    encuestaEnPeriodoVedaMediosArt282 ⟨11⟩ = false ∧
    sancionEncuestadoraValidaArt283 ⟨24⟩ true ⟨6⟩ = false ∧
    sancionEncuestadoraValidaArt283 ⟨25⟩ true ⟨6⟩ = true ∧
    sancionEncuestadoraValidaArt283 ⟨26⟩ true ⟨6⟩ = true ∧
    sancionEncuestadoraValidaArt283 ⟨99⟩ true ⟨6⟩ = true ∧
    sancionEncuestadoraValidaArt283 ⟨100⟩ true ⟨6⟩ = true ∧
    sancionEncuestadoraValidaArt283 ⟨101⟩ true ⟨6⟩ = false ∧
    sancionEncuestadoraValidaArt283 ⟨50⟩ true ⟨5⟩ = false ∧
    sancionEncuestadoraValidaArt283 ⟨50⟩ true ⟨7⟩ = false := by
  decide

example :
    resolucionInfraccionEnPlazoArt284 ⟨29⟩ = true ∧
    resolucionInfraccionEnPlazoArt284 ⟨30⟩ = true ∧
    resolucionInfraccionEnPlazoArt284 ⟨31⟩ = false ∧
    procesoViolenciaGeneroCumpleGarantiasArt284_1 true true true true = true ∧
    procesoViolenciaGeneroCumpleGarantiasArt284_1 false true true true = false ∧
    sentenciaViolenciaGeneroCompletaArt284_2 true true = true ∧
    sentenciaViolenciaGeneroCompletaArt284_2 true false = false ∧
    medidaPreventivaCNEProcedenteArt286 true = true ∧
    medidaPreventivaCNEProcedenteArt286 false = false ∧
    multaInfraccionArt290 true = ⟨3⟩ ∧
    multaInfraccionArt290 false = ⟨0⟩ ∧
    multaPropagandaAlcoholOArmasCentavosArt291 ⟨46000⟩ = ⟨23000⟩ ∧
    multaOmisionSufragioOJRVArt292 .noSufragar ⟨46000⟩ false false false ⟨0⟩ = ⟨4600⟩ ∧
    multaOmisionSufragioOJRVArt292 .noIntegrarJRV ⟨46000⟩ false false false ⟨0⟩ = ⟨6900⟩ ∧
    multaOmisionSufragioOJRVArt292 .noSufragar ⟨46000⟩ false false true ⟨7⟩ = ⟨0⟩ ∧
    multaOmisionSufragioOJRVArt292 .noSufragar ⟨46000⟩ false false true ⟨8⟩ = ⟨0⟩ ∧
    multaOmisionSufragioOJRVArt292 .noSufragar ⟨46000⟩ false false true ⟨9⟩ = ⟨4600⟩ ∧
    procedeInmovilizacionCuentaArt295 true = true ∧
    procedeInmovilizacionCuentaArt295 false = false ∧
    cobroMultaYDebitoEstatalArt299 false false = true ∧
    cobroMultaYDebitoEstatalArt299 false true = false ∧
    habilitadoRecibirFranjasPublicitariasArt300 true = true ∧
    habilitadoRecibirFranjasPublicitariasArt300 false = false ∧
    estadoPorNegativaCuentasArt301 0 = .sinNegativa ∧
    estadoPorNegativaCuentasArt301 1 = .suspendidaUnPeriodoElectoral ∧
    estadoPorNegativaCuentasArt301 2 = .eliminadaDefinitivamenteRegistro ∧
    accionProcesoOSancionPrescritaArt304 ⟨1⟩ ⟨1⟩ ⟨3⟩ = (false, false, false) ∧
    accionProcesoOSancionPrescritaArt304 ⟨2⟩ ⟨2⟩ ⟨4⟩ = (true, true, true) ∧
    accionProcesoOSancionPrescritaArt304 ⟨3⟩ ⟨3⟩ ⟨5⟩ = (true, true, true) ∧
    puedeParticiparEnOrganizacionPoliticaArt309 false = true ∧
    puedeParticiparEnOrganizacionPoliticaArt309 true = false ∧
    candidaturaPermitidaPorAmbitoArt310 .partidoNacional false = true ∧
    candidaturaPermitidaPorAmbitoArt310 .movimientoLocal false = false ∧
    usoDenominacionReservadaValidoArt311 true = true ∧
    usoDenominacionReservadaValidoArt311 false = false ∧
    inscripcionOrganizacionAdmitidaArt313 true true = true ∧
    inscripcionOrganizacionAdmitidaArt313 false true = false ∧
    habilitadaParaPresentarCandidaturasArt314 ⟨89⟩ = false ∧
    habilitadaParaPresentarCandidaturasArt314 ⟨90⟩ = true ∧
    habilitadaParaPresentarCandidaturasArt314 ⟨91⟩ = true ∧
    solicitudInscripcionCompletaArt315 6 = false ∧
    solicitudInscripcionCompletaArt315 7 = true ∧
    solicitudInscripcionCompletaArt315 8 = false ∧
    nombreYSimbolosOrganizacionLicitosArt316 false false false false false = true ∧
    nombreYSimbolosOrganizacionLicitosArt316 true false false false false = false ∧
    programaGobiernoValidoArt317 true = true ∧
    programaGobiernoValidoArt317 false = false := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque03
