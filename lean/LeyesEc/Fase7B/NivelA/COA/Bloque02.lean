import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COA.Bloque02

Formalización granular integral de las 109 unidades del Bloque02 del
**Código Orgánico Administrativo (COA)**
(`codigo-organico-administrativo`):
- Libro II, Título I: Subsanación 10d, inadmisión 10d, expediente y copias públicas,
  persona interesada, terceros 5d, acreditación representación 10d, términos en días y plazos
  en meses/años (prohibición de horas), ampliación máx. mitad, suspensión 10d / 3m,
  notificación por boletas (2/1), prensa/radio (2 fechas, 3 veces/día 06h–22h, efecto 10d),
  comunidades (3 dirigentes), sede 3d, término notificación 3d (Arts. 140–174)
- Libro II, Título II: Actuaciones previas (10d + prórroga 5d; caducidad 6m), medidas provisionales
  (autorización judicial 48h, confirmación en inicio 10d) (Arts. 175–182)
- Libro II, Título III: Inicio, medidas cautelares (48h), prueba (5d no anunciada, período máx. 30d),
  resolución 1m / ampliación 2m, silencio positivo, desistimiento, caducidad de oficio 2m (Arts. 183–216)
- Libro II, Título IV: Impugnación, subsanación 5d, nuevos hechos 5d, suspensión 3d/3d, contratación
  pública 3d/7d, recurso extraordinario de revisión 1 año / 20d, admisibilidad 20d, resolución 1m (Arts. 217–234)
- Libro II, Títulos V y VI: Ejecución forzosa, ejecución sustitutoria recargo 20 % (`2000` bps),
  multa compulsoria y provisión de bienes y servicios (Arts. 235–243)
- Libro III, Título I: Procedimiento sancionador, reanudación prescripción > 1m, garantías,
  acto de inicio 10d, instrucción 10d y prueba 10d (Arts. 244–256).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COA.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-administrativo"
def codigoPadre : String := "COA"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147"
  , "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155"
  , "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-164"
  , "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172"
  , "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-205", "art-208", "art-209", "art-210", "art-211", "art-213", "art-214", "art-215"
  , "art-216", "art-217", "art-218", "art-219", "art-220", "art-221", "art-222", "art-223"
  , "art-225", "art-226", "art-227", "art-228", "art-229", "art-231", "art-232", "art-233"
  , "art-234", "art-235", "art-237", "art-238", "art-239", "art-240", "art-241", "art-242"
  , "art-243", "art-244", "art-246", "art-247", "art-248", "art-249", "art-250", "art-251"
  , "art-252", "art-253", "art-254", "art-255", "art-256"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive UnidadTiempoProcedimentalArt158 where
  | diasTermino
  | mesesPlazo
  | aniosPlazo
  | horasProhibidas
  deriving DecidableEq, Repr, BEq

inductive MedioNotificacionArt172 where
  | correoElectronicoHabilitado
  | casillaJudicial
  | casillaPostalCertificada
  | sedeAdministracionPublica
  deriving DecidableEq, Repr, BEq

inductive TipoFormaInicioArt183 where
  | solicitudInteresado
  | iniciativaPropia
  | ordenSuperior
  | peticionRazonada
  | denuncia
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionProcedimientoArt201 where
  | actoAdministrativo
  | silencioAdministrativo
  | desistimiento
  | abandono
  | caducidadProcedimientoOPotestad
  | imposibilidadMaterialImprevista
  | terminacionConvencional
  deriving DecidableEq, Repr, BEq

inductive EfectoFaltaResolucionOficioArt208 where
  | estimacionSilencioPositivo
  | caducidadYArchivo
  deriving DecidableEq, Repr, BEq

inductive EstadoImpugnabilidadActoArt218 where
  | impugnableApelacion
  | causoEstadoViaAdmin
  | firmeEnTodaVia
  deriving DecidableEq, Repr, BEq

inductive CausalRevisionExtraordinariaArt232 where
  | errorHechoManifiestoEnDocumentos
  | errorDerechoManifiesto
  | nuevosDocumentosValorEsencial
  | actosNulosODocumentosFalsos
  | sentenciaPenalConductaPunible
  deriving DecidableEq, Repr, BEq

inductive MedioEjecucionForzosaArt237 where
  | ejecucionSobrePatrimonio
  | ejecucionSustitutoria
  | multaCompulsoria
  | coaccionSobrePersonas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 140 COA: término de `10` días para subsanar omisión; su incumplimiento se entiende como
    desistimiento; prohibido archivar o restituir sin requerir subsanación. -/
def terminoSubsanacionDiasArt140 : Dias := ⟨10⟩

def evaluarSubsanacionArt140
    (notificoSubsanacionConInstrucciones cumpleEnTermino : Bool) (diasRespuesta : Dias) :
    Bool × Bool :=
  let valida := notificoSubsanacionConInstrucciones &&
    cumpleEnTermino && decide (diasRespuesta.valor ≤ terminoSubsanacionDiasArt140.valor)
  let desistimiento := notificoSubsanacionConInstrucciones &&
    (!cumpleEnTermino || decide (diasRespuesta.valor > terminoSubsanacionDiasArt140.valor))
  (valida, desistimiento)

/-- Art. 141 COA: prohibición de subsanación sobre documentos en poder de la administración, requisitos no
    previstos, hechos ya probados o ya enmendados; inadmisión motivada en plazo de `10` días. -/
def plazoInadmisionDiasArt141 : Dias := ⟨10⟩

def requerimientoSubsanacionValidoArt141
    (enArchivosPropios requisitoNoPrevisto yaAcreditadoOtroMedio yaEnmendadoConformeInstruccion : Bool) : Bool :=
  !enArchivosPropios && !requisitoNoPrevisto && !yaAcreditadoOtroMedio && !yaEnmendadoConformeInstruccion

def inadmisionEnPlazoArt141 (derechoNoPrevistoOManifiestamenteInfundado motivada : Bool) (dias : Dias) : Bool :=
  derechoNoPrevistoOManifiestamenteInfundado && motivada &&
  decide (dias.valor ≤ plazoInadmisionDiasArt141.valor)

/-- Art. 142 COA: orden cronológico de recepción salvo razones justificadas del titular del órgano. -/
def ordenDespachoValidoArt142 (respetaOrdenCronologico razonJustificadaTitular : Bool) : Bool :=
  respetaOrdenCronologico || razonJustificadaTitular

/-- Art. 143 COA: acumulación subjetiva cuando pluralidad de personas tiene contenido y fundamento idéntico o similar. -/
def procedeAcumulacionSubjetivaArt143 (contenidoYFundamentoSimilar : Bool) : Bool :=
  contenidoYFundamentoSimilar

/-- Art. 144 COA: acumulación objetiva o disgregación irrecurribles por identidad o íntima conexión. -/
def acumulacionODisgregacionValidaArt144 (identidadOIntimaConexion interponeRecurso : Bool) : Bool :=
  identidadOIntimaConexion && !interponeRecurso

/-- Art. 145 COA: orden cronológico, numeración secuencial y nomenclatura correcta de actuaciones. -/
def expedienteAdministrativoValidoArt145
    (ordenCronologico hojasNumeradasSecuencialmente nomenclaturaCorrecta : Bool) : Bool :=
  ordenCronologico && hojasNumeradasSecuencialmente && nomenclaturaCorrecta

/-- Art. 146 COA: digitalizaciones en expediente electrónico tienen fuerza probatoria del original con seguridad e integridad. -/
def expedienteElectronicoValidoArt146 (seguridadAcceso integridadPreservada : Bool) : Bool :=
  seguridadAcceso && integridadPreservada

/-- Art. 147 COA: prohibidas enmendaduras tras incorporación al expediente salvo constancia expresa de fecha y autor. -/
def modificacionExpedienteValidaArt147 (sinEnmendaduras constanciaFechaYAutor : Bool) : Bool :=
  sinEnmendaduras || constanciaFechaYAutor

/-- Art. 148 COA: prohibido exigir certificación o autorización de copias obtenidas de archivos públicos. -/
def requerirCertificacionCopiaPublicaArt148 (_esCopiaArchivoPublico : Bool) : Bool :=
  false

/-- Art. 149 COA: persona interesada exige derecho o interés legítimo actual (no hipotético, potencial ni futuro). -/
def esPersonaInteresadaArt149
    (destinatarioOCompareciente interesLegitimoActual interesHipoteticoOFuturo : Bool) : Bool :=
  destinatarioOCompareciente && interesLegitimoActual && !interesHipoteticoOFuturo

/-- Art. 150 COA: capacidad de ejercicio en procedimiento administrativo (incluye intereses colectivos). -/
def tieneCapacidadComparecerArt150
    (capazLegalmente reconocidoPorObjeto defiendeInteresColectivo : Bool) : Bool :=
  capazLegalmente || reconocidoPorObjeto || defiendeInteresColectivo

/-- Art. 151 COA: llamamiento a terceros interesados en término de `5` días. -/
def terminoTerceroInteresadoDiasArt151 : Dias := ⟨5⟩

def terceroLlamadoEnTerminoArt151 (fueLlamado : Bool) (diasComparecencia : Dias) : Bool :=
  fueLlamado && decide (diasComparecencia.valor ≤ terminoTerceroInteresadoDiasArt151.valor)

/-- Art. 152 COA: actuación por representante habilitado no impide intervención del propio interesado. -/
def representacionProcedimentalValidaArt152 (habilitadoLegalmente acreditada : Bool) : Bool :=
  habilitadoLegalmente && acreditada

/-- Art. 153 COA: subsanación de acreditación dentro del término de `10` días; subsisten actos de trámite
    que no requieren intervención personal. -/
def terminoAcreditarRepresentacionDiasArt153 : Dias := ⟨10⟩

def actuacionSinAcreditacionValidaArt153
    (diasSubsanacion : Dias) (esActoTramiteSinIntervencionPersonal : Bool) : Bool :=
  decide (diasSubsanacion.valor ≤ terminoAcreditarRepresentacionDiasArt153.valor) ||
  esActoTramiteSinIntervencionPersonal

/-- Art. 154 COA: revocatoria de representación eficaz desde su recepción o comparecencia personal. -/
def revocatoriaRepresentacionEficazArt154 (recibidaOComparecio : Bool) : Bool :=
  recibidaOComparecio

/-- Art. 155 COA: administración designa representante a falta de este en casos de indefensión o incapacidad. -/
def procedeDesignarRepresentanteOficioArt155
    (tieneRepresentante noIdentificableSeOcultaEnExtranjero incapazOCapacidadRestringida : Bool) : Bool :=
  !tieneRepresentante && (noIdentificableSeOcultaEnExtranjero || incapazOCapacidadRestringida)

/-- Art. 156 COA: renuncia del representante surte efecto procedimental solo tras sustitución formal o
    comparecencia personal fijando domicilio. -/
def renunciaRepresentanteSurteEfectosArt156
    (notificoRepresentadoYAdmin constanciaSustitucionOComparecencia : Bool) : Bool :=
  notificoRepresentadoYAdmin && constanciaSustitucionOComparecencia

/-- Art. 157 COA: representante común designado expresamente o quien figure en primer término. -/
def representanteComunValidoArt157 (designadoExpresamente primeroEnSolicitud : Bool) : Bool :=
  designadoExpresamente || primeroEnSolicitud

/-- Art. 158 COA: términos se fijan en días, plazos en meses o años; prohibido fijarlos en horas. -/
def unidadTiempoPermitidaArt158 (u : UnidadTiempoProcedimentalArt158) : Bool :=
  match u with
  | .diasTermino => true
  | .mesesPlazo => true
  | .aniosPlazo => true
  | .horasProhibidas => false

/-- Art. 159 COA: cómputo de términos excluye sábados, domingos y feriados en sede o jurisdicción del interesado. -/
def diaComputableEnTerminoArt159
    (esSabadoODomingo esFeriadoSede esFeriadoJurisdiccionInteresado : Bool) : Bool :=
  !esSabadoODomingo && !esFeriadoSede && !esFeriadoJurisdiccionInteresado

/-- Art. 160 COA: cómputo de plazos de fecha a fecha; si no hay día equivalente, expira el último día del mes. -/
def diaVencimientoPlazoMesArt160 (diaInicio diasDelMesVencimiento : Nat) : Nat :=
  if diaInicio ≤ diasDelMesVencimiento then diaInicio else diasDelMesVencimiento

/-- Art. 161 COA: ampliación de términos o plazos no excede de la mitad (`ampliacion * 2 ≤ original`), antes del
    vencimiento, sin perjudicar terceros y prohibida para el plazo máximo de emisión y notificación del acto. -/
def ampliacionPlazoValidaArt161
    (plazoOriginal diasAmpliacion : Nat)
    (solicitadaAntesVencimiento perjudicaTerceros esPlazoEmisionActo : Bool) : Bool :=
  solicitadaAntesVencimiento && !perjudicaTerceros && !esPlazoEmisionActo &&
  decide (diasAmpliacion * 2 ≤ plazoOriginal)

/-- Art. 162 COA: suspensión por subsanación máx. `10` días; sin plazo expreso en informes/pruebas/negociación
    máx. `3` meses; incidentes no suspenden salvo excusa y recusación. -/
def maxSuspensionSubsanacionDiasArt162 : Dias := ⟨10⟩
def maxSuspensionSinPlazoExpresoMesesArt162 : Meses := ⟨3⟩

def suspensionPorSubsanacionEnTerminoArt162 (diasSuspension : Dias) : Bool :=
  decide (diasSuspension.valor ≤ maxSuspensionSubsanacionDiasArt162.valor)

def suspensionSinPlazoExpresoValidaArt162 (mesesSuspension : Meses) (esIncidenteNoExcusaNiRecusacion : Bool) : Bool :=
  !esIncidenteNoExcusaNiRecusacion &&
  decide (mesesSuspension.valor ≤ maxSuspensionSinPlazoExpresoMesesArt162.valor)

/-- Art. 165 COA: notificación personal física (recepción o negativa con testigo) o electrónica válida. -/
def notificacionPersonalValidaArt165
    (esElectronica constanciaRecepcionONegativaConTestigo constanciaCompletaEIdentificacion : Bool) : Bool :=
  if esElectronica then constanciaCompletaEIdentificacion
  else constanciaRecepcionONegativaConTestigo

/-- Art. 166 COA: notificación por `2` boletas en días distintos en primera actuación y `1` boleta en
    actuaciones posteriores si fijó domicilio. -/
def numBoletasPrimeraNotificacionArt166 : Nat := 2
def numBoletasPosteriorArt166 : Nat := 1

def notificacionBoletasValidaArt166
    (esPrimeraActuacion diasDistintos boletasEntregadas : Nat) (fijoDomicilio : Bool) : Bool :=
  if esPrimeraActuacion == 1 then
    decide (boletasEntregadas ≥ numBoletasPrimeraNotificacionArt166 &&
      diasDistintos ≥ numBoletasPrimeraNotificacionArt166)
  else
    fijoDomicilio && decide (boletasEntregadas ≥ numBoletasPosteriorArt166)

/-- Art. 167 COA: notificación por medios de comunicación es nula si administración tiene o puede acceder al domicilio. -/
def notificacionMedioComunicacionValidaArt167
    (enSupuestoLegal puedeAccederADomicilio : Bool) : Bool :=
  enSupuestoLegal && !puedeAccederADomicilio

/-- Art. 168 COA: prensa (`2` fechas distintas, texto íntegro, no extracto) o radio (`2` fechas, ≥ `3` veces/día
    entre `6` y `22` horas); surte efecto transcurridos `10` días después de publicación. -/
def numFechasPublicacionArt168 : Nat := 2
def minMensajesRadioPorDiaArt168 : Nat := 3
def horaInicioRadioArt168 : Horas := ⟨6⟩
def horaFinRadioArt168 : Horas := ⟨22⟩
def diasEfectoNotificacionPrensaArt168 : Dias := ⟨10⟩

def notificacionPrensaRadioValidaArt168
    (esRadio esExtracto fechasDistintas mensajesPorDia : Nat) (horaTransmision : Horas) : Bool :=
  esExtracto == 0 &&
  decide (fechasDistintas ≥ numFechasPublicacionArt168) &&
  (esRadio == 0 ||
    (decide (mensajesPorDia ≥ minMensajesRadioPorDiaArt168) &&
     decide (horaTransmision.valor ≥ horaInicioRadioArt168.valor &&
             horaTransmision.valor ≤ horaFinRadioArt168.valor)))

def notificacionPrensaSurteEfectosArt168 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≥ diasEfectoNotificacionPrensaArt168.valor)

/-- Art. 169 COA: notificación en extranjero por carteles consulares y certificación del MREM. -/
def notificacionExtranjeroValidaArt169 (cartelesConsulado certificacionMREM : Bool) : Bool :=
  cartelesConsulado && certificacionMREM

/-- Art. 170 COA: comunidades indígenas/afro/montubias/campesinas: al menos `3` dirigentes, carteles y copias en su idioma. -/
def minDirigentesComunidadNotificadosArt170 : Nat := 3

def notificacionComunidadValidaArt170
    (dirigentesNotificados : Nat) (carteles copiasCastellanoEIdiomaComunidad : Bool) : Bool :=
  decide (dirigentesNotificados ≥ minDirigentesComunidadNotificadosArt170) &&
  carteles && copiasCastellanoEIdiomaComunidad

/-- Art. 171 COA: constancia de lugar, día, hora y forma bajo responsabilidad del servidor. -/
def constanciaNotificacionCompletaArt171 (lugar dia hora forma : Bool) : Bool :=
  lugar && dia && hora && forma

/-- Art. 172 COA: medios idóneos de notificación; en sede se entiende notificado a los `3` días de puesta a disposición. -/
def diasNotificacionEnSedeArt172 : Dias := ⟨3⟩

def notificadoEnSedeArt172 (m : MedioNotificacionArt172) (diasDisponible : Dias) : Bool :=
  match m with
  | .sedeAdministracionPublica => decide (diasDisponible.valor ≥ diasNotificacionEnSedeArt172.valor)
  | _ => true

/-- Art. 173 COA: orden de notificación en término máximo de `3` días; su incumplimiento no invalida la notificación. -/
def terminoOrdenNotificacionDiasArt173 : Dias := ⟨3⟩

def notificacionOrdenadaEnTerminoArt173 (diasDesdeActo : Dias) : Bool × Bool :=
  (decide (diasDesdeActo.valor ≤ terminoOrdenNotificacionDiasArt173.valor), true)

/-- Art. 174 COA: comunicación directa interorgánica surte efectos desde fecha de razón de recepción. -/
def comunicacionInterorganicaEficazArt174 (sinIntermediarios constaRecepcion : Bool) : Bool :=
  sinIntermediarios && constaRecepcion

/-- Art. 176 COA: actuaciones previas para responsabilidades determinan hechos, responsables y circunstancias. -/
def alcanceActuacionPreviaResponsabilidadArt176
    (determinaHechos identificaResponsables : Bool) : Bool :=
  determinaHechos && identificaResponsables

/-- Art. 177 COA: únicamente órganos competentes pueden disponer actuaciones previas. -/
def actuacionPreviaCompetenteArt177 (dispuestaPorOrganoCompetente : Bool) : Bool :=
  dispuestaPorOrganoCompetente

/-- Art. 178 COA: informe de actuaciones previas en conocimiento del interesado por `10` días, prorrogables
    hasta por `5` días más. -/
def terminoCriterioActuacionPreviaDiasArt178 : Dias := ⟨10⟩
def prorrogaActuacionPreviaDiasArt178 : Dias := ⟨5⟩

def criterioEnTerminoActuacionPreviaArt178 (dias : Dias) (conProrroga : Bool) : Bool :=
  let limite := if conProrroga then
    terminoCriterioActuacionPreviaDiasArt178.valor + prorrogaActuacionPreviaDiasArt178.valor
  else
    terminoCriterioActuacionPreviaDiasArt178.valor
  decide (dias.valor ≤ limite)

/-- Art. 179 COA: caducidad de actuaciones previas a los `6` meses sin notificación de inicio del procedimiento. -/
def plazoCaducidadActuacionesPreviasMesesArt179 : Meses := ⟨6⟩

def potestadCaducadaPorActuacionPreviaArt179 (mesesDesdeOrden : Meses) (notificadoInicio : Bool) : Bool :=
  !notificadoInicio && decide (mesesDesdeOrden.valor ≥ plazoCaducidadActuacionesPreviasMesesArt179.valor)

/-- Art. 180 COA: juzgador de contravenciones emite orden judicial en término de hasta `48` horas. -/
def terminoAutorizacionJudicialHorasArt180 : Horas := ⟨48⟩

def autorizacionJudicialProvisionalEnTerminoArt180
    (requiereOrdenJudicial : Bool) (horasJuez : Horas) : Bool :=
  !requiereOrdenJudicial || decide (horasJuez.valor ≤ terminoAutorizacionJudicialHorasArt180.valor)

/-- Art. 181 COA: medidas provisionales previas deben confirmarse en inicio dentro de `10` días desde adopción. -/
def terminoConfirmacionMedidaDiasArt181 : Dias := ⟨10⟩

def medidaProvisionalVigenteArt181
    (urgenteNecesariaYProporcionada pronunciamientoEnInicio : Bool) (diasHastaInicio : Dias) : Bool :=
  urgenteNecesariaYProporcionada && pronunciamientoEnInicio &&
  decide (diasHastaInicio.valor ≤ terminoConfirmacionMedidaDiasArt181.valor)

/-- Art. 182 COA: prohibido adoptar medidas provisionales que violen derechos constitucionales o causen
    perjuicio de difícil o imposible reparación. -/
def medidaProvisionalLicitaArt182
    (violaDerechosConstitucionales perjuicioDificilOImposibleReparacion : Bool) : Bool :=
  !violaDerechosConstitucionales && !perjuicioDificilOImposibleReparacion

/-- Art. 185 COA: objeción escrita a orden superior; insistencia escrita traslada responsabilidad al superior. -/
def responsabilidadRecaeEnSuperiorArt185 (objetoPorEscrito superiorInsistioPorEscrito : Bool) : Bool :=
  objetoPorEscrito && superiorInsistioPorEscrito

/-- Art. 186 COA: órgano competente puede abstenerse motivadamente por escrito frente a petición razonada. -/
def abstencionPeticionRazonadaValidaArt186 (comunicoMotivosPorEscrito : Bool) : Bool :=
  comunicoMotivosPorEscrito

/-- Art. 187 COA: denuncia no es vinculante y la decisión de iniciar o no debe comunicarse al denunciante. -/
def tramiteDenunciaValidoArt187 (identidadYRelato comunicoDecisionADenunciante : Bool) : Bool :=
  identidadYRelato && comunicoDecisionADenunciante

/-- Art. 188 COA: inicio y tramitación electrónica con instrucciones claras y precisas. -/
def inicioElectronicoValidoArt188 (mediosImplementados instruccionesClarasYPrecisas : Bool) : Bool :=
  mediosImplementados && instruccionesClarasYPrecisas

/-- Art. 189 COA: medidas cautelares en procedimiento; autorización judicial por juzgador de contravenciones
    en término de hasta `48` horas. -/
def terminoOrdenCautelarHorasArt189 : Horas := ⟨48⟩

def medidaCautelarConAutorizacionEnTerminoArt189
    (requiereAutorizacionJudicial : Bool) (horasJuez : Horas) : Bool :=
  !requiereAutorizacionJudicial || decide (horasJuez.valor ≤ terminoOrdenCautelarHorasArt189.valor)

/-- Art. 190 COA: medidas cautelares proceden con procedimiento iniciado, elementos suficientes y proporcionalidad. -/
def medidaCautelarProcedenteArt190 (procedimientoIniciado elementosSuficientes proporcional : Bool) : Bool :=
  procedimientoIniciado && elementosSuficientes && proporcional

/-- Art. 191 COA: caducidad del procedimiento extingue medida cautelar previamente adoptada. -/
def medidaCautelarSubsisteArt191 (procedimientoCaducado revocada : Bool) : Bool :=
  !procedimientoCaducado && !revocada

/-- Art. 192 COA: medidas cautelares pueden ejecutarse sin notificación previa para asegurar eficacia. -/
def ejecucionCautelarSinNotificacionPermitidaArt192 (aseguraEficaciaResolucion : Bool) : Bool :=
  aseguraEficaciaResolucion

/-- Art. 194 COA: prueba no anunciada aceptada se practica en término de `5` días; período específico de
    prueba no excede de `30` días. -/
def terminoPruebaNoAnunciadaDiasArt194 : Dias := ⟨5⟩
def plazoMaximoPeriodoPruebaDiasArt194 : Dias := ⟨30⟩

def practicaPruebaEnTerminoArt194 (diasPruebaNoAnunciada diasPeriodoPrueba : Dias) : Bool :=
  decide (diasPruebaNoAnunciada.valor ≤ terminoPruebaNoAnunciadaDiasArt194.valor) &&
  decide (diasPeriodoPrueba.valor ≤ plazoMaximoPeriodoPruebaDiasArt194.valor)

/-- Art. 195 COA: carga de la prueba en administración si puede agravar o es sancionador; prohibido exigir
    prueba de hechos negativos o inocencia. -/
def cargaPruebaCorrespondeAdminArt195 (puedeAgravarSituacion esSancionadorOResponsabilidad : Bool) : Bool :=
  puedeAgravarSituacion || esSancionadorOResponsabilidad

def exigenciaPruebaLicitaArt195 (exigeHechoNegativoOInocencia : Bool) : Bool :=
  !exigeHechoNegativoOInocencia

/-- Art. 196 COA: prueba aportada por administración solo tiene valor si interesado tuvo oportunidad de contradecir. -/
def pruebaAdminConValorArt196 (notificadaYConOportunidadContradiccion : Bool) : Bool :=
  notificadaYConOportunidadContradiccion

/-- Art. 197 COA: contrainterrogatorio de peritos y testigos en audiencia registrada con declaración jurada previa. -/
def contrainterrogatorioValidoArt197 (declaracionJuradaProtocolizada audienciaRegistrada : Bool) : Bool :=
  declaracionJuradaProtocolizada && audienciaRegistrada

/-- Art. 198 COA: administración puede disponer prueba oficiosa necesaria para hechos controvertidos. -/
def pruebaOficiosaProcedenteArt198 (hechosControvertidos necesaria : Bool) : Bool :=
  hechosControvertidos && necesaria

/-- Art. 199 COA: cualquier medio admisible en Derecho excepto declaración de parte de servidores públicos. -/
def medioPruebaAdmisibleArt199 (esDeclaracionParteServidorPublico admisibleEnDerecho : Bool) : Bool :=
  !esDeclaracionParteServidorPublico && admisibleEnDerecho

/-- Art. 200 COA: gastos de prueba a cargo del solicitante salvo pruebas en poder de la misma administración. -/
def gastoPruebaACargoSolicitanteArt200 (enPoderMismaAdministracion : Bool) : Bool :=
  !enPoderMismaAdministracion

/-- Art. 202 COA: obligación de resolver subsiste aun vencidos los plazos o ante falta/oscuridad de la ley. -/
def subsisteObligacionResolverArt202 (_plazoVencido _leyOscura : Bool) : Bool :=
  true

/-- Art. 203 COA: plazo máximo de `1` mes para expedir y notificar resolución contado desde fin de prueba. -/
def plazoMaximoResolucionMesesArt203 : Meses := ⟨1⟩

def resolucionEnPlazoOrdinarioArt203 (mesesDesdeFinPrueba : Meses) : Bool :=
  decide (mesesDesdeFinPrueba.valor ≤ plazoMaximoResolucionMesesArt203.valor)

/-- Art. 204 COA: ampliación extraordinaria de plazo para resolver hasta `2` meses; irrecurrible. -/
def plazoAmpliadoResolucionMesesArt204 : Meses := ⟨2⟩

def ampliacionResolucionValidaArt204
    (complejidadONumInteresados notificada : Bool) (mesesTotales : Meses) : Bool :=
  complejidadONumInteresados && notificada &&
  decide (mesesTotales.valor ≤ plazoAmpliadoResolucionMesesArt204.valor)

/-- Art. 205 COA: contenido mínimo del acto administrativo (decisión, recursos, órgano y plazo). -/
def contenidoResolucionCompletoArt205
    (pronunciaPretension indicaRecursos organoYPlazo : Bool) : Bool :=
  pronunciaPretension && indicaRecursos && organoYPlazo

/-- Art. 208 COA: en procedimientos de oficio, silencio positivo si reconoce derechos vs caducidad si es gravoso. -/
def efectoFaltaResolucionOficioArt208 (potestadSancionadoraOGravamen : Bool) : EfectoFaltaResolucionOficioArt208 :=
  if potestadSancionadoraOGravamen then .caducidadYArchivo else .estimacionSilencioPositivo

/-- Art. 209 COA: silencio positivo en solicitudes de autorizaciones y apelación contra silencio positivo,
    salvo nulidad inconvalidable. -/
def silencioPositivoSolicitudValidoArt209
    (autorizacionExpresaOApelacionSilencio plazoVencidoSinNotificacion causalNulidadInconvalidable : Bool) : Bool :=
  autorizacionExpresaOApelacionSilencio && plazoVencidoSinNotificacion && !causalNulidadInconvalidable

/-- Art. 210 COA: resolución expresa posterior al silencio positivo solo puede ser confirmatoria. -/
def resolucionPosteriorSilencioValidaArt210 (esConfirmatoria : Bool) : Bool :=
  esConfirmatoria

/-- Art. 211 COA: desistimiento válido si no está prohibido por ley y antes de notificación del acto. -/
def desistimientoProcedimentalValidoArt211
    (prohibidoPorLey antesDeNotificacionActo : Bool) : Bool :=
  !prohibidoPorLey && antesDeNotificacionActo

/-- Art. 213 COA: caducidad del procedimiento de oficio en `2` meses desde expiración del plazo máximo. -/
def plazoCaducidadOficioMesesArt213 : Meses := ⟨2⟩

def procedimientoOficioCaducadoArt213 (mesesTrasExpiracionPlazoMaximo : Meses) : Bool :=
  decide (mesesTrasExpiracionPlazoMaximo.valor ≥ plazoCaducidadOficioMesesArt213.valor)

/-- Art. 214 COA: contra la resolución que declare la caducidad proceden los recursos pertinentes. -/
def resolucionCaducidadImpugnableArt214 (esResolucionCaducidad : Bool) : Bool :=
  esResolucionCaducidad

/-- Art. 215 COA: imposibilidad material de continuar por causa imprevista produce terminación. -/
def terminacionCausaImprevistaArt215 (imposibilidadMaterialImprevista : Bool) : Bool :=
  imposibilidadMaterialImprevista

/-- Art. 216 COA: terminación convencional por convenio lícito sobre materia transigible. -/
def terminacionConvencionalValidaArt216 (conformeLey materiaTransigible hayAcuerdo : Bool) : Bool :=
  conformeLey && materiaTransigible && hayAcuerdo

/-- Art. 217 COA: impugnabilidad en vía administrativa; elección judicial excluye vía administrativa. -/
def impugnacionEnViaAdminAdmisibleArt217
    (esActoAdmin eligeViaJudicial esRevisionDeActoCausoEstado esSimpleAdminOmitido : Bool) : Bool :=
  !eligeViaJudicial && (esActoAdmin || esRevisionDeActoCausoEstado || esSimpleAdminOmitido)

/-- Art. 218 COA: determinación de si acto administrativo es apelable, causó estado o es firme. -/
def estadoImpugnabilidadActoArt218
    (resueltoApelacionOFenecioOAccionJudicial admiteImpugnacionEnAlgunaVia : Bool) :
    EstadoImpugnabilidadActoArt218 :=
  if !admiteImpugnacionEnAlgunaVia then .firmeEnTodaVia
  else if resueltoApelacionOFenecioOAccionJudicial then .causoEstadoViaAdmin
  else .impugnableApelacion

/-- Art. 219 COA: recursos resueltos por máxima autoridad; acto de máxima autoridad solo vía judicial. -/
def procedenciaRecursoAdminArt219 (expedidoPorMaximaAutoridad : Bool) : Bool :=
  !expedidoPorMaximaAutoridad

/-- Art. 220 COA: requisitos formales mínimos de la impugnación administrativa. -/
def impugnacionFormalmenteCompletaArt220
    (datosIdentidad hechosYPrueba fundamentosDerecho actoYOrgano firmaOHuella : Bool) : Bool :=
  datosIdentidad && hechosYPrueba && fundamentosDerecho && actoYOrgano && firmaOHuella

/-- Art. 221 COA: subsanación de impugnación en término de `5` días sin modificar fundamento ni pretensión. -/
def terminoSubsanacionImpugnacionDiasArt221 : Dias := ⟨5⟩

def subsanacionImpugnacionEnTerminoArt221
    (dias : Dias) (modificaFundamentoOPretension : Bool) : Bool :=
  !modificaFundamentoOPretension && decide (dias.valor ≤ terminoSubsanacionImpugnacionDiasArt221.valor)

/-- Art. 222 COA: alegación de defectos de tramitación subsanables antes de resolución definitiva. -/
def alegacionDefectoTramiteProcedeArt222 (antesResolucionDefinitiva : Bool) : Bool :=
  antesResolucionDefinitiva

/-- Art. 223 COA: prohibición de reformatio in peius al resolver impugnación. -/
def resolucionRecursoNoAgravaArt223 (agravaSituacionInicial : Bool) : Bool :=
  !agravaSituacionInicial

/-- Art. 225 COA: traslado de nuevos hechos o documentos en apelación por término de `5` días. -/
def terminoNuevosHechosApelacionDiasArt225 : Dias := ⟨5⟩

def alegacionNuevosHechosEnTerminoArt225 (dias : Dias) : Bool :=
  decide (dias.valor ≤ terminoNuevosHechosApelacionDiasArt225.valor)

/-- Art. 226 COA: en recurso de apelación procede alegar nulidad del procedimiento o del acto. -/
def alegacionNulidadEnApelacionAdmisibleArt226 (esRecursoApelacion : Bool) : Bool :=
  esRecursoApelacion

/-- Art. 227 COA: nulidad del procedimiento en apelación solo si la causa influye en la decisión. -/
def procedeNulidadProcedimientoApelacionArt227 (tieneInfluenciaEnDecision : Bool) : Bool :=
  tieneInfluenciaEnDecision

/-- Art. 228 COA: resolución de nulidad del acto en apelación (fondo o sustitución sin servidores previos). -/
def sustitucionNulidadActoValidaArt228
    (requiereActuacionesAdicionales intervienenServidoresAnteriores : Bool) : Bool :=
  !requiereActuacionesAdicionales || !intervienenServidoresAnteriores

/-- Art. 229 COA: solicitud de suspensión en término de `3` días y resolución en `3` días; negativa tácita irrecurrible. -/
def terminoSolicitudSuspensionDiasArt229 : Dias := ⟨3⟩
def terminoResolucionSuspensionDiasArt229 : Dias := ⟨3⟩

def suspensionActoImpugnadoValidaArt229
    (diasSolicitud diasResolucion : Dias)
    (perjuicioIrreparable causalNulidadPlenoDerecho ponderado : Bool) : Bool :=
  decide (diasSolicitud.valor ≤ terminoSolicitudSuspensionDiasArt229.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionSuspensionDiasArt229.valor) &&
  perjuicioIrreparable && causalNulidadPlenoDerecho && ponderado

/-- Art. 231 COA: apelación en contratación pública: `3` días para interponer, `7` días para resolver (sino SERCOP suspende). -/
def terminoApelacionContratacionDiasArt231 : Dias := ⟨3⟩
def terminoResolucionContratacionDiasArt231 : Dias := ⟨7⟩

def apelacionContratacionPublicaArt231
    (diasInterposicion diasResolucion : Dias) : Bool × Bool :=
  let interpuestaEnTermino := decide (diasInterposicion.valor ≤ terminoApelacionContratacionDiasArt231.valor)
  let debeSuspenderSERCOP := interpuestaEnTermino &&
    decide (diasResolucion.valor > terminoResolucionContratacionDiasArt231.valor)
  (interpuestaEnTermino, debeSuspenderSERCOP)

/-- Art. 232 COA: recurso extraordinario de revisión: `1` año para causal 1 (error de hecho) y `20` días
    para causales 2–5; improcedente si fue resuelto en vía judicial. -/
def plazoRevisionCausal1AniosArt232 : Anios := ⟨1⟩
def terminoRevisionOtrasCausalesDiasArt232 : Dias := ⟨20⟩

def recursoRevisionEnPlazoArt232
    (c : CausalRevisionExtraordinariaArt232) (aniosDesdeNotif : Anios) (diasDesdeConocOEjec : Dias)
    (resueltoEnViaJudicial : Bool) : Bool :=
  !resueltoEnViaJudicial &&
  match c with
  | .errorHechoManifiestoEnDocumentos =>
      decide (aniosDesdeNotif.valor ≤ plazoRevisionCausal1AniosArt232.valor)
  | _ =>
      decide (diasDesdeConocOEjec.valor ≤ terminoRevisionOtrasCausalesDiasArt232.valor)

/-- Art. 233 COA: transcurridos `20` días desde interposición sin admisión notificada, se entiende desestimado. -/
def terminoAdmisionRevisionDiasArt233 : Dias := ⟨20⟩

def revisionAdmitidaEnTerminoArt233 (diasDesdeInterposicion : Dias) (notificadaAdmision : Bool) : Bool :=
  notificadaAdmision && decide (diasDesdeInterposicion.valor ≤ terminoAdmisionRevisionDiasArt233.valor)

/-- Art. 234 COA: admitida la revisión extraordinaria, debe resolverse en plazo de `1` mes (sino desestimado). -/
def plazoResolucionRevisionMesesArt234 : Meses := ⟨1⟩

def revisionResueltaEnTerminoMesArt234 (mesesDesdeAdmision : Meses) (pronunciamientoExpreso : Bool) : Bool :=
  pronunciamientoExpreso && decide (mesesDesdeAdmision.valor ≤ plazoResolucionRevisionMesesArt234.valor)

/-- Art. 235 COA: ejecución forzosa procede únicamente ante incumplimiento voluntario. -/
def procedeEjecucionForzosaArt235 (cumplioVoluntariamente : Bool) : Bool :=
  !cumplioVoluntariamente

/-- Art. 238 COA: ejecución sobre patrimonio por dinero sigue procedimiento de ejecución coactiva. -/
def ejecucionPatrimonialViaCoactivaArt238 (obligacionDineraria : Bool) : Bool :=
  obligacionDineraria

/-- Art. 239 COA: ejecución sustitutoria genera recargo del `20 %` (`2000` bps) sobre gastos más interés legal e indemnización. -/
def recargoEjecucionSustitutoriaBpsArt239 : PuntosBase := ⟨2000⟩

def recargoSustitutorioCentavosArt239 (gastos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase gastos.valor recargoEjecucionSustitutoriaBpsArt239⟩

def totalEjecucionSustitutoriaCentavosArt239
    (gastos interesLegal indemnizacion : CentavosUSD) : CentavosUSD :=
  ⟨gastos.valor + (recargoSustitutorioCentavosArt239 gastos).valor +
   interesLegal.valor + indemnizacion.valor⟩

/-- Art. 240 COA: multa compulsoria y clausura son proporcionales, progresivas y compatibles con sanciones. -/
def multaCompulsoriaValidaArt240 (proporcionalYProgresiva sustituyeActoPrincipal : Bool) : Bool :=
  proporcionalYProgresiva && !sustituyeActoPrincipal

/-- Art. 241 COA: compulsión directa sobre personas solo en no hacer/soportar autorizados por ley y respetando dignidad. -/
def compulsionPersonalPermitidaArt241
    (esNoHacerOSoportar autorizadaPorLey respetaDignidadYCRE : Bool) : Bool :=
  esNoHacerOSoportar && autorizadaPorLey && respetaDignidadYCRE

/-- Art. 242 COA: provisión de bienes y servicios organizada por acto normativo de máxima autoridad sujeto al COA. -/
def provisionBienesServiciosValidaArt242 (mejoresMetodos talentoYAdecuacion mejoraContinua : Bool) : Bool :=
  mejoresMetodos && talentoYAdecuacion && mejoraContinua

/-- Art. 243 COA: potestad de reestructuración de procedimientos corresponde al Presidente (central) o máxima autoridad. -/
def autoridadReestructuraProvisionArt243 (esAdminCentral esPresidente esMaximaAutoridadEntidad : Bool) : Bool :=
  if esAdminCentral then esPresidente else esMaximaAutoridadEntidad

/-- Art. 244 COA: caducidad sancionadora no impide nuevo procedimiento mientras no opere prescripción. -/
def nuevoProcedimientoTrasCaducidadPermitidoArt244 (prescripcionOperada : Bool) : Bool :=
  !prescripcionOperada

/-- Art. 246 COA: prescripción de sanciones opera por caducidad sin resolución o transcurso desde causar estado. -/
def sancionPrescritaArt246 (caducadaSinResolucion plazoTranscurridoDesdeEstado : Bool) : Bool :=
  caducadaSinResolucion || plazoTranscurridoDesdeEstado

/-- Art. 247 COA: paralización de ejecución > `1` mes no imputable al infractor reanuda prescripción. -/
def plazoReanudacionPrescripcionMesesArt247 : Meses := ⟨1⟩

def prescripcionReanudadaArt247 (mesesParalizEjecucion : Meses) (imputableAlInfractor : Bool) : Bool :=
  !imputableAlInfractor && decide (mesesParalizEjecucion.valor > plazoReanudacionPrescripcionMesesArt247.valor)

/-- Art. 248 COA: garantías del procedimiento sancionador (separación instrucción/sanción, procedimiento previo,
    notificación de cargos/autoridad, presunción de inocencia). -/
def garantiasSancionadorCumplidasArt248
    (instructorYSancionadorDistintos procedimientoPrevio notificadoImputacionYCompetencia respetaInocencia : Bool) : Bool :=
  instructorYSancionadorDistintos && procedimientoPrevio &&
  notificadoImputacionYCompetencia && respetaInocencia

/-- Art. 249 COA: advertencia escrita del inspector ante negativa de acceso, documentación o comparecencia. -/
def procedeAdvertenciaInspeccionArt249 (niegaAccesoDocumentacionOComparecencia : Bool) : Bool :=
  niegaAccesoDocumentacionOComparecencia

/-- Art. 250 COA: procedimiento sancionador siempre se inicia de oficio por acto administrativo del instructor. -/
def inicioSancionadorValidoArt250 (deOficio formalizadoPorInstructor : Bool) : Bool :=
  deOficio && formalizadoPorInstructor

/-- Art. 251 COA: contenido mínimo del acto de inicio del procedimiento sancionador. -/
def contenidoInicioSancionadorValidoArt251
    (identificacionResponsable relacionHechosYCalificacion detalleInformes organoCompetente : Bool) : Bool :=
  identificacionResponsable && relacionHechosYCalificacion && detalleInformes && organoCompetente

/-- Art. 252 COA: término de `10` días para contestar inicio; si no contesta y tiene pronunciamiento preciso
    sobre responsabilidad, equivale a dictamen. -/
def terminoContestacionInicioDiasArt252 : Dias := ⟨10⟩

def inicioEquivaleADictamenArt252
    (diasSinContestar : Dias) (contesto pronunciamientoPrecisoResponsabilidad : Bool) : Bool :=
  !contesto && pronunciamientoPrecisoResponsabilidad &&
  decide (diasSinContestar.valor > terminoContestacionInicioDiasArt252.valor)

/-- Art. 253 COA: cumplimiento voluntario previo a la resolución implica terminación del procedimiento. -/
def terminaSancionadorPorPagoVoluntarioArt253 (pagoVoluntarioAntesResolucion : Bool) : Bool :=
  pagoVoluntarioAntesResolucion

/-- Art. 254 COA: obligación de comunicar indicios de otra infracción al órgano competente. -/
def deberComunicarOtraInfraccionArt254 (indicioOtraInfraccion fueraDeCompetencia : Bool) : Bool :=
  indicioOtraInfraccion && fueraDeCompetencia

/-- Art. 255 COA: inculpado dispone de término de `10` días para alegar, aportar y solicitar pruebas. -/
def terminoAlegacionesInstruccionDiasArt255 : Dias := ⟨10⟩

def alegacionInstruccionEnTerminoArt255 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoAlegacionesInstruccionDiasArt255.valor)

/-- Art. 256 COA: transcurrido el término de `10` días se evacúa la prueba; carga en administración salvo
    eximentes; solo improcedentes pruebas que no puedan alterar la resolución a favor del presunto responsable. -/
def terminoEvacuacionPruebaSancionDiasArt256 : Dias := ⟨10⟩

def habilitadoCierrePruebaSancionArt256 (alegacionesRecibidas : Bool) (diasTranscurridos : Dias) : Bool :=
  alegacionesRecibidas || decide (diasTranscurridos.valor > terminoEvacuacionPruebaSancionDiasArt256.valor)

def pruebaSancionadorAdmisibleArt256 (puedeAlterarResolucionAFavor : Bool) : Bool :=
  puedeAlterarResolucionAFavor

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-140", categoria := .regla_determinista, resumen := "Subsanaciones en término de 10 días y prohibición de archivo o restitución previa.", funcionesAsociadas := ["terminoSubsanacionDiasArt140", "evaluarSubsanacionArt140"] }
  , { unidadId := "art-141", categoria := .regla_derrotable, resumen := "Prohibición de exigir subsanaciones improcedentes e inadmisión en plazo de 10 días.", funcionesAsociadas := ["plazoInadmisionDiasArt141", "requerimientoSubsanacionValidoArt141", "inadmisionEnPlazoArt141"] }
  , { unidadId := "art-142", categoria := .regla_derrotable, resumen := "Orden cronológico de despacho de expedientes salvo razón justificada del titular.", funcionesAsociadas := ["ordenDespachoValidoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Acumulación subjetiva de pretensiones de contenido y fundamento idéntico o similar.", funcionesAsociadas := ["procedeAcumulacionSubjetivaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Acumulación objetiva y disgregación de asuntos irrecurribles.", funcionesAsociadas := ["acumulacionODisgregacionValidaArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Conformación cronológica, foliado secuencial y nomenclatura del expediente administrativo.", funcionesAsociadas := ["expedienteAdministrativoValidoArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Equivalencia probatoria y seguridad del expediente electrónico.", funcionesAsociadas := ["expedienteElectronicoValidoArt146"] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Prohibición de enmendaduras en expediente salvo constancia expresa de fecha y autor.", funcionesAsociadas := ["modificacionExpedienteValidaArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Inexigibilidad de certificación para copias obtenidas de archivos públicos.", funcionesAsociadas := ["requerirCertificacionCopiaPublicaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Requisitos de persona interesada y exigencia de interés legítimo actual no hipotético.", funcionesAsociadas := ["esPersonaInteresadaArt149"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Capacidad de ejercicio para comparecer incluyendo defensa de intereses colectivos.", funcionesAsociadas := ["tieneCapacidadComparecerArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Llamamiento a terceros interesados para ejercicio de derechos en término de 5 días.", funcionesAsociadas := ["terminoTerceroInteresadoDiasArt151", "terceroLlamadoEnTerminoArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Actuación mediante representante habilitado sin excluir intervención personal.", funcionesAsociadas := ["representacionProcedimentalValidaArt152"] }
  , { unidadId := "art-153", categoria := .regla_derrotable, resumen := "Subsanación de representación en término de 10 días y conservación de actos de trámite.", funcionesAsociadas := ["terminoAcreditarRepresentacionDiasArt153", "actuacionSinAcreditacionValidaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Revocatoria de la representación eficaz desde recepción o comparecencia.", funcionesAsociadas := ["revocatoriaRepresentacionEficazArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Designación de oficio de representante para tutela administrativa en seis supuestos.", funcionesAsociadas := ["procedeDesignarRepresentanteOficioArt155"] }
  , { unidadId := "art-156", categoria := .regla_derrotable, resumen := "Renuncia del representante y su eficacia condicionada a sustitución o comparecencia.", funcionesAsociadas := ["renunciaRepresentanteSurteEfectosArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Regla de representante común y revocación motivada a petición de parte.", funcionesAsociadas := ["representanteComunValidoArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Términos en días, plazos en meses o años y prohibición expresa de fijarlos en horas.", funcionesAsociadas := ["UnidadTiempoProcedimentalArt158", "unidadTiempoPermitidaArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Cómputo de términos excluyendo fines de semana y feriados de sede o jurisdicción.", funcionesAsociadas := ["diaComputableEnTerminoArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Cómputo de plazos de fecha a fecha y expiración el último día del mes equivalente.", funcionesAsociadas := ["diaVencimientoPlazoMesArt160"] }
  , { unidadId := "art-161", categoria := .regla_derrotable, resumen := "Ampliación de términos o plazos hasta la mitad antes de su vencimiento.", funcionesAsociadas := ["ampliacionPlazoValidaArt161"] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Suspensión de plazos y términos: máx. 10 días subsanación, máx. 3 meses sin plazo expreso.", funcionesAsociadas := ["maxSuspensionSubsanacionDiasArt162", "maxSuspensionSinPlazoExpresoMesesArt162", "suspensionPorSubsanacionEnTerminoArt162", "suspensionSinPlazoExpresoValidaArt162"] }
  , { unidadId := "art-164", categoria := .definicion, resumen := "Definición general de notificación administrativa y modalidades de primera actuación.", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Requisitos de validez de notificación personal física o electrónica.", funcionesAsociadas := ["notificacionPersonalValidaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Notificación por 2 boletas en días distintos en primera actuación y 1 en posteriores.", funcionesAsociadas := ["numBoletasPrimeraNotificacionArt166", "numBoletasPosteriorArt166", "notificacionBoletasValidaArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Notificación por medios de comunicación y nulidad cuando consta domicilio accesible.", funcionesAsociadas := ["notificacionMedioComunicacionValidaArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Prensa y radio (2 fechas, 3 veces/día 06h–22h, prohibición extracto, efecto a los 10 días).", funcionesAsociadas := ["numFechasPublicacionArt168", "minMensajesRadioPorDiaArt168", "horaInicioRadioArt168", "horaFinRadioArt168", "diasEfectoNotificacionPrensaArt168", "notificacionPrensaRadioValidaArt168", "notificacionPrensaSurteEfectosArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Notificación en el extranjero mediante carteles consulares y certificación MREM.", funcionesAsociadas := ["notificacionExtranjeroValidaArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Notificación a pluralidad de interesados y 3 dirigentes de comunidades con idioma propio.", funcionesAsociadas := ["minDirigentesComunidadNotificadosArt170", "notificacionComunidadValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Responsabilidad personal y constancia de lugar, día, hora y forma de notificación.", funcionesAsociadas := ["constanciaNotificacionCompletaArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Medios idóneos de notificación y regla de 3 días cuando se señala la sede administrativa.", funcionesAsociadas := ["MedioNotificacionArt172", "diasNotificacionEnSedeArt172", "notificadoEnSedeArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Orden de notificación en término máximo de 3 días sin invalidez por retraso.", funcionesAsociadas := ["terminoOrdenNotificacionDiasArt173", "notificacionOrdenadaEnTerminoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Comunicación directa entre órganos y eficacia desde razón de recepción.", funcionesAsociadas := ["comunicacionInterorganicaEficazArt174"] }
  , { unidadId := "art-175", categoria := .definicion, resumen := "Definición y carácter facultativo de las actuaciones previas.", funcionesAsociadas := [] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Orientación de actuaciones previas en determinación de responsabilidades y sancionador.", funcionesAsociadas := ["alcanceActuacionPreviaResponsabilidadArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Competencia exclusiva de órganos competentes para disponer actuaciones previas.", funcionesAsociadas := ["actuacionPreviaCompetenteArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Informe de actuaciones previas: término de 10 días prorrogable hasta por 5 días más.", funcionesAsociadas := ["terminoCriterioActuacionPreviaDiasArt178", "prorrogaActuacionPreviaDiasArt178", "criterioEnTerminoActuacionPreviaArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Caducidad de potestad sancionadora o gravosa a los 6 meses sin notificación de inicio.", funcionesAsociadas := ["plazoCaducidadActuacionesPreviasMesesArt179", "potestadCaducadaPorActuacionPreviaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Medidas provisionales de protección y autorización judicial en hasta 48 horas.", funcionesAsociadas := ["terminoAutorizacionJudicialHorasArt180", "autorizacionJudicialProvisionalEnTerminoArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Procedencia de medidas provisionales y confirmación en inicio máximo en 10 días.", funcionesAsociadas := ["terminoConfirmacionMedidaDiasArt181", "medidaProvisionalVigenteArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Prohibición de medidas provisionales violatorias de derechos o de difícil reparación.", funcionesAsociadas := ["medidaProvisionalLicitaArt182"] }
  , { unidadId := "art-183", categoria := .definicion, resumen := "Formas de iniciación del procedimiento administrativo de oficio o a solicitud.", funcionesAsociadas := ["TipoFormaInicioArt183"] }
  , { unidadId := "art-184", categoria := .definicion, resumen := "Definición de iniciativa propia del órgano competente por conocimiento directo o indirecto.", funcionesAsociadas := [] }
  , { unidadId := "art-185", categoria := .regla_derrotable, resumen := "Contenido de la orden superior, objeción escrita e insistencia que traslada responsabilidad.", funcionesAsociadas := ["responsabilidadRecaeEnSuperiorArt185"] }
  , { unidadId := "art-186", categoria := .regla_derrotable, resumen := "Petición razonada de órgano incompetente y abstención motivada por escrito.", funcionesAsociadas := ["abstencionPeticionRazonadaValidaArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Requisitos de la denuncia administrativa no vinculante y comunicación al denunciante.", funcionesAsociadas := ["tramiteDenunciaValidoArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Inicio y sustanciación del procedimiento administrativo por medios electrónicos.", funcionesAsociadas := ["inicioElectronicoValidoArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Medidas cautelares procedimentales y autorización del juzgador de contravenciones en 48 horas.", funcionesAsociadas := ["terminoOrdenCautelarHorasArt189", "medidaCautelarConAutorizacionEnTerminoArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Procedencia de medidas cautelares proporcionales con elementos de juicio suficientes.", funcionesAsociadas := ["medidaCautelarProcedenteArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Modificación, revocatoria y extinción de medidas cautelares por caducidad del procedimiento.", funcionesAsociadas := ["medidaCautelarSubsisteArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Ejecución de medidas cautelares sin notificación previa para asegurar eficacia.", funcionesAsociadas := ["ejecucionCautelarSinNotificacionPermitidaArt192"] }
  , { unidadId := "art-193", categoria := .no_operativa, resumen := "Cláusula de finalidad y supletoriedad probatoria hacia el régimen común.", funcionesAsociadas := [] }
  , { unidadId := "art-194", categoria := .regla_derrotable, resumen := "Oportunidad de prueba: 5 días para prueba no anunciada y máximo 30 días de período probatorio.", funcionesAsociadas := ["terminoPruebaNoAnunciadaDiasArt194", "plazoMaximoPeriodoPruebaDiasArt194", "practicaPruebaEnTerminoArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Distribución de cargas probatorias y prohibición de exigir prueba de hechos negativos.", funcionesAsociadas := ["cargaPruebaCorrespondeAdminArt195", "exigenciaPruebaLicitaArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Regla de contradicción como condición de validez de prueba aportada por administración.", funcionesAsociadas := ["pruebaAdminConValorArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Prueba pericial y testimonial mediante declaración protocolizada y contrainterrogatorio.", funcionesAsociadas := ["contrainterrogatorioValidoArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Potestad oficiosa de disponer pruebas necesarias para hechos controvertidos.", funcionesAsociadas := ["pruebaOficiosaProcedenteArt198"] }
  , { unidadId := "art-199", categoria := .regla_derrotable, resumen := "Medios de prueba admisibles con exclusión de declaración de parte de servidores públicos.", funcionesAsociadas := ["medioPruebaAdmisibleArt199"] }
  , { unidadId := "art-200", categoria := .regla_derrotable, resumen := "Gastos de prueba a cargo del solicitante salvo documentos en poder de la administración.", funcionesAsociadas := ["gastoPruebaACargoSolicitanteArt200"] }
  , { unidadId := "art-201", categoria := .definicion, resumen := "Enumera las siete causales de terminación del procedimiento administrativo.", funcionesAsociadas := ["CausalTerminacionProcedimientoArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Obligación inexcusable de resolver aun con plazos vencidos o falta u oscuridad de ley.", funcionesAsociadas := ["subsisteObligacionResolverArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Plazo máximo de resolución de un mes contado desde terminado el plazo de prueba.", funcionesAsociadas := ["plazoMaximoResolucionMesesArt203", "resolucionEnPlazoOrdinarioArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Ampliación extraordinaria e irrecurrible del plazo para resolver hasta dos meses.", funcionesAsociadas := ["plazoAmpliadoResolucionMesesArt204", "ampliacionResolucionValidaArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Contenido mínimo del acto administrativo respecto de pretensión, recursos, órgano y plazo.", funcionesAsociadas := ["contenidoResolucionCompletoArt205"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Falta de resolución en procedimientos de oficio: silencio positivo vs caducidad gravosa.", funcionesAsociadas := ["EfectoFaltaResolucionOficioArt208", "efectoFaltaResolucionOficioArt208"] }
  , { unidadId := "art-209", categoria := .regla_derrotable, resumen := "Silencio administrativo positivo en autorizaciones y apelación salvo nulidad inconvalidable.", funcionesAsociadas := ["silencioPositivoSolicitudValidoArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Resolución expresa posterior al silencio positivo únicamente confirmatoria.", funcionesAsociadas := ["resolucionPosteriorSilencioValidaArt210"] }
  , { unidadId := "art-211", categoria := .regla_derrotable, resumen := "Reglas y efectos del desistimiento antes de la notificación del acto administrativo.", funcionesAsociadas := ["desistimientoProcedimentalValidoArt211"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Caducidad del procedimiento iniciado de oficio a los 2 meses tras expirar plazo máximo.", funcionesAsociadas := ["plazoCaducidadOficioMesesArt213", "procedimientoOficioCaducadoArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Procedencia de recursos contra la resolución que declara la caducidad.", funcionesAsociadas := ["resolucionCaducidadImpugnableArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Terminación del procedimiento por imposibilidad material debida a causa imprevista.", funcionesAsociadas := ["terminacionCausaImprevistaArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Terminación convencional mediante acuerdo lícito sobre materia susceptible de transacción.", funcionesAsociadas := ["terminacionConvencionalValidaArt216"] }
  , { unidadId := "art-217", categoria := .regla_derrotable, resumen := "Reglas generales de impugnación y exclusión por elección de la vía judicial.", funcionesAsociadas := ["impugnacionEnViaAdminAdmisibleArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Acto administrativo que causa estado en vía administrativa y acto administrativo firme.", funcionesAsociadas := ["EstadoImpugnabilidadActoArt218", "estadoImpugnabilidadActoArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Clases de recursos, competencia de máxima autoridad y vía judicial directa frente a ella.", funcionesAsociadas := ["procedenciaRecursoAdminArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Siete requisitos formales mínimos del escrito de impugnación.", funcionesAsociadas := ["impugnacionFormalmenteCompletaArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Subsanación de impugnación en término de 5 días sin alterar fundamento ni pretensión.", funcionesAsociadas := ["terminoSubsanacionImpugnacionDiasArt221", "subsanacionImpugnacionEnTerminoArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Alegación de defectos de tramitación subsanables antes de resolución definitiva.", funcionesAsociadas := ["alegacionDefectoTramiteProcedeArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Prohibición absoluta de agravar la situación inicial del impugnante.", funcionesAsociadas := ["resolucionRecursoNoAgravaArt223"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Traslado por término de 5 días de hechos nuevos o documentos en apelación.", funcionesAsociadas := ["terminoNuevosHechosApelacionDiasArt225", "alegacionNuevosHechosEnTerminoArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Alegación de nulidad del procedimiento o del acto en recurso de apelación.", funcionesAsociadas := ["alegacionNulidadEnApelacionAdmisibleArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Declaratoria de nulidad procedimental en apelación solo si influye en la decisión.", funcionesAsociadas := ["procedeNulidadProcedimientoApelacionArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Resolución de fondo o emisión sustitutiva tras nulidad del acto en apelación.", funcionesAsociadas := ["sustitucionNulidadActoValidaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Suspensión de ejecución del acto impugnado: términos de 3 días para solicitar y resolver.", funcionesAsociadas := ["terminoSolicitudSuspensionDiasArt229", "terminoResolucionSuspensionDiasArt229", "suspensionActoImpugnadoValidaArt229"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Apelación en contratación pública: 3 días para apelar, 7 días para resolver o suspende SERCOP.", funcionesAsociadas := ["terminoApelacionContratacionDiasArt231", "terminoResolucionContratacionDiasArt231", "apelacionContratacionPublicaArt231"] }
  , { unidadId := "art-232", categoria := .regla_derrotable, resumen := "Causales y plazos del recurso extraordinario de revisión: 1 año causal 1 y 20 días causales 2–5.", funcionesAsociadas := ["CausalRevisionExtraordinariaArt232", "plazoRevisionCausal1AniosArt232", "terminoRevisionOtrasCausalesDiasArt232", "recursoRevisionEnPlazoArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Admisibilidad de revisión extraordinaria en término de 20 días o desestimación presunta.", funcionesAsociadas := ["terminoAdmisionRevisionDiasArt233", "revisionAdmitidaEnTerminoArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Resolución de revisión extraordinaria admitida en plazo de 1 mes o desestimación presunta.", funcionesAsociadas := ["plazoResolucionRevisionMesesArt234", "revisionResueltaEnTerminoMesArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Ejecución forzosa subsidiaria únicamente frente a incumplimiento voluntario.", funcionesAsociadas := ["procedeEjecucionForzosaArt235"] }
  , { unidadId := "art-237", categoria := .definicion, resumen := "Enumera los cuatro medios taxativos de ejecución forzosa del acto administrativo.", funcionesAsociadas := ["MedioEjecucionForzosaArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Ejecución sobre el patrimonio por deudas dinerarias mediante procedimiento coactivo.", funcionesAsociadas := ["ejecucionPatrimonialViaCoactivaArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Ejecución sustitutoria con recargo del 20 % (2000 bps) sobre gastos más interés e indemnización.", funcionesAsociadas := ["recargoEjecucionSustitutoriaBpsArt239", "recargoSustitutorioCentavosArt239", "totalEjecucionSustitutoriaCentavosArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Multa compulsoria y clausura proporcionales y progresivas sin sustituir obligación.", funcionesAsociadas := ["multaCompulsoriaValidaArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Compulsión directa sobre personas solo en obligaciones de no hacer o soportar autorizadas.", funcionesAsociadas := ["compulsionPersonalPermitidaArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Requisitos organizativos de procedimientos para provisión de bienes y servicios públicos.", funcionesAsociadas := ["provisionBienesServiciosValidaArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Potestad de reestructuración de provisión de bienes y servicios según nivel institucional.", funcionesAsociadas := ["autoridadReestructuraProvisionArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Caducidad de potestad sancionadora y posibilidad de nuevo procedimiento si no prescribió.", funcionesAsociadas := ["nuevoProcedimientoTrasCaducidadPermitidoArt244"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Prescripción de sanciones administrativas por caducidad sin resolución o tras causar estado.", funcionesAsociadas := ["sancionPrescritaArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Cómputo desde día siguiente a causar estado y reanudación tras más de 1 mes de paralización.", funcionesAsociadas := ["plazoReanudacionPrescripcionMesesArt247", "prescripcionReanudadaArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Garantías del procedimiento sancionador: separación instrucción/sanción e inocencia.", funcionesAsociadas := ["garantiasSancionadorCumplidasArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Deber de colaboración con inspección y advertencia escrita ante negativa.", funcionesAsociadas := ["procedeAdvertenciaInspeccionArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Inicio siempre de oficio del procedimiento sancionador por acto del órgano instructor.", funcionesAsociadas := ["inicioSancionadorValidoArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Contenido mínimo del acto administrativo de iniciación sancionadora.", funcionesAsociadas := ["contenidoInicioSancionadorValidoArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Notificación de inicio sancionador y conversión en dictamen tras 10 días sin contestación.", funcionesAsociadas := ["terminoContestacionInicioDiasArt252", "inicioEquivaleADictamenArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Reconocimiento de responsabilidad, corrección y terminación por pago voluntario.", funcionesAsociadas := ["terminaSancionadorPorPagoVoluntarioArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Obligación de comunicar indicios de otras infracciones al órgano competente.", funcionesAsociadas := ["deberComunicarOtraInfraccionArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Actuaciones de instrucción y término de 10 días para alegaciones y solicitud probatoria.", funcionesAsociadas := ["terminoAlegacionesInstruccionDiasArt255", "alegacionInstruccionEnTerminoArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Evacuación probatoria tras 10 días, carga estatal y criterio estricto de admisibilidad.", funcionesAsociadas := ["terminoEvacuacionPruebaSancionDiasArt256", "habilitadoCierrePruebaSancionArt256", "pruebaSancionadorAdmisibleArt256"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coa_b2_prohibicion_fijar_terminos_en_horas_art158 :
    unidadTiempoPermitidaArt158 .horasProhibidas = false := by
  rfl

theorem thm_coa_b2_ampliacion_no_supera_mitad_art161 :
    ∀ (orig amp : Nat) (s p e : Bool),
      amp * 2 > orig →
      ampliacionPlazoValidaArt161 orig amp s p e = false := by
  intro orig amp s p e h
  unfold ampliacionPlazoValidaArt161
  have hf : decide (amp * 2 ≤ orig) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_coa_b2_prohibicion_reformatio_in_peius_art223 :
    resolucionRecursoNoAgravaArt223 true = false := by
  rfl

theorem thm_coa_b2_recargo_sustitutorio_monotono_art239 :
    ∀ (g1 g2 : CentavosUSD),
      g1.valor ≤ g2.valor →
      (recargoSustitutorioCentavosArt239 g1).valor ≤ (recargoSustitutorioCentavosArt239 g2).valor := by
  intro g1 g2 h
  unfold recargoSustitutorioCentavosArt239
  exact aplicarPuntosBase_monotono g1.valor g2.valor recargoEjecucionSustitutoriaBpsArt239 h

theorem thm_coa_b2_garantias_sancionador_exige_separacion_art248 :
    ∀ (p n i : Bool),
      garantiasSancionadorCumplidasArt248 false p n i = false := by
  intro p n i
  rfl

theorem thm_coa_b2_actuacion_previa_caduca_a_los_6_meses_art179 :
    ∀ (m : Meses),
      m.valor ≥ 6 →
      potestadCaducadaPorActuacionPreviaArt179 m false = true := by
  intro m hm
  unfold potestadCaducadaPorActuacionPreviaArt179 plazoCaducidadActuacionesPreviasMesesArt179
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact hm

theorem thm_coa_b2_obligacion_resolver_subsiste_siempre_art202 :
    ∀ (v o : Bool), subsisteObligacionResolverArt202 v o = true := by
  intro v o
  rfl

theorem thm_coa_b2_caducidad_extingue_medida_cautelar_art191 :
    ∀ (rev : Bool), medidaCautelarSubsisteArt191 true rev = false := by
  intro rev
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    evaluarSubsanacionArt140 true true ⟨9⟩ = (true, false) ∧
    evaluarSubsanacionArt140 true true ⟨10⟩ = (true, false) ∧
    evaluarSubsanacionArt140 true true ⟨11⟩ = (false, true) ∧
    requerimientoSubsanacionValidoArt141 false false false false = true ∧
    requerimientoSubsanacionValidoArt141 true false false false = false ∧
    inadmisionEnPlazoArt141 true true ⟨9⟩ = true ∧
    inadmisionEnPlazoArt141 true true ⟨10⟩ = true ∧
    inadmisionEnPlazoArt141 true true ⟨11⟩ = false ∧
    ordenDespachoValidoArt142 false true = true ∧
    ordenDespachoValidoArt142 false false = false ∧
    procedeAcumulacionSubjetivaArt143 true = true ∧
    procedeAcumulacionSubjetivaArt143 false = false ∧
    acumulacionODisgregacionValidaArt144 true false = true ∧
    acumulacionODisgregacionValidaArt144 true true = false ∧
    expedienteAdministrativoValidoArt145 true true true = true ∧
    expedienteAdministrativoValidoArt145 true false true = false ∧
    expedienteElectronicoValidoArt146 true true = true ∧
    expedienteElectronicoValidoArt146 false true = false ∧
    modificacionExpedienteValidaArt147 false true = true ∧
    modificacionExpedienteValidaArt147 false false = false ∧
    requerirCertificacionCopiaPublicaArt148 true = false ∧
    esPersonaInteresadaArt149 true true false = true ∧
    esPersonaInteresadaArt149 true true true = false ∧
    tieneCapacidadComparecerArt150 false false true = true ∧
    tieneCapacidadComparecerArt150 false false false = false ∧
    terceroLlamadoEnTerminoArt151 true ⟨4⟩ = true ∧
    terceroLlamadoEnTerminoArt151 true ⟨5⟩ = true ∧
    terceroLlamadoEnTerminoArt151 true ⟨6⟩ = false ∧
    representacionProcedimentalValidaArt152 true true = true ∧
    representacionProcedimentalValidaArt152 true false = false ∧
    actuacionSinAcreditacionValidaArt153 ⟨9⟩ false = true ∧
    actuacionSinAcreditacionValidaArt153 ⟨10⟩ false = true ∧
    actuacionSinAcreditacionValidaArt153 ⟨11⟩ false = false ∧
    actuacionSinAcreditacionValidaArt153 ⟨15⟩ true = true ∧
    revocatoriaRepresentacionEficazArt154 true = true ∧
    revocatoriaRepresentacionEficazArt154 false = false ∧
    procedeDesignarRepresentanteOficioArt155 false true false = true ∧
    procedeDesignarRepresentanteOficioArt155 true true false = false ∧
    renunciaRepresentanteSurteEfectosArt156 true true = true ∧
    renunciaRepresentanteSurteEfectosArt156 true false = false ∧
    representanteComunValidoArt157 false true = true ∧
    representanteComunValidoArt157 false false = false := by
  decide

example :
    unidadTiempoPermitidaArt158 .diasTermino = true ∧
    unidadTiempoPermitidaArt158 .horasProhibidas = false ∧
    diaComputableEnTerminoArt159 false false false = true ∧
    diaComputableEnTerminoArt159 false false true = false ∧
    diaVencimientoPlazoMesArt160 31 28 = 28 ∧
    diaVencimientoPlazoMesArt160 15 30 = 15 ∧
    ampliacionPlazoValidaArt161 10 5 true false false = true ∧
    ampliacionPlazoValidaArt161 10 6 true false false = false ∧
    ampliacionPlazoValidaArt161 10 5 true false true = false ∧
    suspensionPorSubsanacionEnTerminoArt162 ⟨9⟩ = true ∧
    suspensionPorSubsanacionEnTerminoArt162 ⟨10⟩ = true ∧
    suspensionPorSubsanacionEnTerminoArt162 ⟨11⟩ = false ∧
    suspensionSinPlazoExpresoValidaArt162 ⟨2⟩ false = true ∧
    suspensionSinPlazoExpresoValidaArt162 ⟨3⟩ false = true ∧
    suspensionSinPlazoExpresoValidaArt162 ⟨4⟩ false = false ∧
    suspensionSinPlazoExpresoValidaArt162 ⟨1⟩ true = false ∧
    notificacionPersonalValidaArt165 true false true = true ∧
    notificacionPersonalValidaArt165 false false true = false ∧
    notificacionBoletasValidaArt166 0 0 1 true = true ∧
    notificacionBoletasValidaArt166 0 0 0 true = false ∧
    notificacionBoletasValidaArt166 1 2 2 false = true ∧
    notificacionBoletasValidaArt166 1 2 1 false = false ∧
    notificacionBoletasValidaArt166 1 1 2 false = false ∧
    notificacionBoletasValidaArt166 2 0 1 true = true ∧
    notificacionMedioComunicacionValidaArt167 true false = true ∧
    notificacionMedioComunicacionValidaArt167 true true = false ∧
    notificacionPrensaRadioValidaArt168 0 0 2 0 ⟨12⟩ = true ∧
    notificacionPrensaRadioValidaArt168 0 1 2 0 ⟨12⟩ = false ∧
    notificacionPrensaRadioValidaArt168 0 0 1 0 ⟨12⟩ = false ∧
    notificacionPrensaRadioValidaArt168 1 0 2 2 ⟨12⟩ = false ∧
    notificacionPrensaRadioValidaArt168 1 0 2 3 ⟨5⟩ = false ∧
    notificacionPrensaRadioValidaArt168 1 0 2 3 ⟨6⟩ = true ∧
    notificacionPrensaRadioValidaArt168 1 0 2 3 ⟨22⟩ = true ∧
    notificacionPrensaRadioValidaArt168 1 0 2 3 ⟨23⟩ = false ∧
    notificacionPrensaRadioValidaArt168 2 0 2 3 ⟨12⟩ = true ∧
    notificacionPrensaSurteEfectosArt168 ⟨9⟩ = false ∧
    notificacionPrensaSurteEfectosArt168 ⟨10⟩ = true ∧
    notificacionPrensaSurteEfectosArt168 ⟨11⟩ = true ∧
    notificacionExtranjeroValidaArt169 true true = true ∧
    notificacionExtranjeroValidaArt169 true false = false ∧
    notificacionComunidadValidaArt170 2 true true = false ∧
    notificacionComunidadValidaArt170 3 true true = true ∧
    notificacionComunidadValidaArt170 4 true true = true ∧
    constanciaNotificacionCompletaArt171 true true true true = true ∧
    constanciaNotificacionCompletaArt171 true true false true = false ∧
    notificadoEnSedeArt172 .sedeAdministracionPublica ⟨2⟩ = false ∧
    notificadoEnSedeArt172 .sedeAdministracionPublica ⟨3⟩ = true ∧
    notificadoEnSedeArt172 .sedeAdministracionPublica ⟨4⟩ = true ∧
    notificacionOrdenadaEnTerminoArt173 ⟨2⟩ = (true, true) ∧
    notificacionOrdenadaEnTerminoArt173 ⟨3⟩ = (true, true) ∧
    notificacionOrdenadaEnTerminoArt173 ⟨4⟩ = (false, true) ∧
    comunicacionInterorganicaEficazArt174 true true = true ∧
    comunicacionInterorganicaEficazArt174 false true = false := by
  decide

example :
    alcanceActuacionPreviaResponsabilidadArt176 true true = true ∧
    alcanceActuacionPreviaResponsabilidadArt176 true false = false ∧
    actuacionPreviaCompetenteArt177 true = true ∧
    actuacionPreviaCompetenteArt177 false = false ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨9⟩ false = true ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨10⟩ false = true ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨11⟩ false = false ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨14⟩ true = true ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨15⟩ true = true ∧
    criterioEnTerminoActuacionPreviaArt178 ⟨16⟩ true = false ∧
    potestadCaducadaPorActuacionPreviaArt179 ⟨5⟩ false = false ∧
    potestadCaducadaPorActuacionPreviaArt179 ⟨6⟩ false = true ∧
    potestadCaducadaPorActuacionPreviaArt179 ⟨7⟩ false = true ∧
    autorizacionJudicialProvisionalEnTerminoArt180 true ⟨47⟩ = true ∧
    autorizacionJudicialProvisionalEnTerminoArt180 true ⟨48⟩ = true ∧
    autorizacionJudicialProvisionalEnTerminoArt180 true ⟨49⟩ = false ∧
    medidaProvisionalVigenteArt181 true true ⟨9⟩ = true ∧
    medidaProvisionalVigenteArt181 true true ⟨10⟩ = true ∧
    medidaProvisionalVigenteArt181 true true ⟨11⟩ = false ∧
    medidaProvisionalLicitaArt182 false false = true ∧
    medidaProvisionalLicitaArt182 true false = false ∧
    responsabilidadRecaeEnSuperiorArt185 true true = true ∧
    responsabilidadRecaeEnSuperiorArt185 true false = false ∧
    abstencionPeticionRazonadaValidaArt186 true = true ∧
    abstencionPeticionRazonadaValidaArt186 false = false ∧
    tramiteDenunciaValidoArt187 true true = true ∧
    tramiteDenunciaValidoArt187 true false = false ∧
    inicioElectronicoValidoArt188 true true = true ∧
    inicioElectronicoValidoArt188 false true = false ∧
    medidaCautelarConAutorizacionEnTerminoArt189 true ⟨47⟩ = true ∧
    medidaCautelarConAutorizacionEnTerminoArt189 true ⟨48⟩ = true ∧
    medidaCautelarConAutorizacionEnTerminoArt189 true ⟨49⟩ = false ∧
    medidaCautelarProcedenteArt190 true true true = true ∧
    medidaCautelarProcedenteArt190 true false true = false ∧
    medidaCautelarSubsisteArt191 false false = true ∧
    medidaCautelarSubsisteArt191 true false = false ∧
    ejecucionCautelarSinNotificacionPermitidaArt192 true = true ∧
    ejecucionCautelarSinNotificacionPermitidaArt192 false = false ∧
    practicaPruebaEnTerminoArt194 ⟨4⟩ ⟨30⟩ = true ∧
    practicaPruebaEnTerminoArt194 ⟨5⟩ ⟨30⟩ = true ∧
    practicaPruebaEnTerminoArt194 ⟨6⟩ ⟨30⟩ = false ∧
    practicaPruebaEnTerminoArt194 ⟨5⟩ ⟨29⟩ = true ∧
    practicaPruebaEnTerminoArt194 ⟨5⟩ ⟨31⟩ = false ∧
    cargaPruebaCorrespondeAdminArt195 false true = true ∧
    cargaPruebaCorrespondeAdminArt195 false false = false ∧
    exigenciaPruebaLicitaArt195 false = true ∧
    exigenciaPruebaLicitaArt195 true = false ∧
    pruebaAdminConValorArt196 true = true ∧
    pruebaAdminConValorArt196 false = false ∧
    contrainterrogatorioValidoArt197 true true = true ∧
    contrainterrogatorioValidoArt197 false true = false ∧
    pruebaOficiosaProcedenteArt198 true true = true ∧
    pruebaOficiosaProcedenteArt198 true false = false ∧
    medioPruebaAdmisibleArt199 false true = true ∧
    medioPruebaAdmisibleArt199 true true = false ∧
    gastoPruebaACargoSolicitanteArt200 false = true ∧
    gastoPruebaACargoSolicitanteArt200 true = false := by
  decide

example :
    subsisteObligacionResolverArt202 true true = true ∧
    resolucionEnPlazoOrdinarioArt203 ⟨0⟩ = true ∧
    resolucionEnPlazoOrdinarioArt203 ⟨1⟩ = true ∧
    resolucionEnPlazoOrdinarioArt203 ⟨2⟩ = false ∧
    ampliacionResolucionValidaArt204 true true ⟨1⟩ = true ∧
    ampliacionResolucionValidaArt204 true true ⟨2⟩ = true ∧
    ampliacionResolucionValidaArt204 true true ⟨3⟩ = false ∧
    contenidoResolucionCompletoArt205 true true true = true ∧
    contenidoResolucionCompletoArt205 true false true = false ∧
    efectoFaltaResolucionOficioArt208 true = .caducidadYArchivo ∧
    efectoFaltaResolucionOficioArt208 false = .estimacionSilencioPositivo ∧
    silencioPositivoSolicitudValidoArt209 true true false = true ∧
    silencioPositivoSolicitudValidoArt209 true true true = false ∧
    resolucionPosteriorSilencioValidaArt210 true = true ∧
    resolucionPosteriorSilencioValidaArt210 false = false ∧
    desistimientoProcedimentalValidoArt211 false true = true ∧
    desistimientoProcedimentalValidoArt211 true true = false ∧
    procedimientoOficioCaducadoArt213 ⟨1⟩ = false ∧
    procedimientoOficioCaducadoArt213 ⟨2⟩ = true ∧
    procedimientoOficioCaducadoArt213 ⟨3⟩ = true ∧
    resolucionCaducidadImpugnableArt214 true = true ∧
    resolucionCaducidadImpugnableArt214 false = false ∧
    terminacionCausaImprevistaArt215 true = true ∧
    terminacionCausaImprevistaArt215 false = false ∧
    terminacionConvencionalValidaArt216 true true true = true ∧
    terminacionConvencionalValidaArt216 true false true = false ∧
    impugnacionEnViaAdminAdmisibleArt217 true false false false = true ∧
    impugnacionEnViaAdminAdmisibleArt217 true true false false = false ∧
    estadoImpugnabilidadActoArt218 false true = .impugnableApelacion ∧
    estadoImpugnabilidadActoArt218 true true = .causoEstadoViaAdmin ∧
    estadoImpugnabilidadActoArt218 true false = .firmeEnTodaVia ∧
    procedenciaRecursoAdminArt219 false = true ∧
    procedenciaRecursoAdminArt219 true = false ∧
    impugnacionFormalmenteCompletaArt220 true true true true true = true ∧
    impugnacionFormalmenteCompletaArt220 true true true false true = false ∧
    subsanacionImpugnacionEnTerminoArt221 ⟨4⟩ false = true ∧
    subsanacionImpugnacionEnTerminoArt221 ⟨5⟩ false = true ∧
    subsanacionImpugnacionEnTerminoArt221 ⟨6⟩ false = false ∧
    alegacionDefectoTramiteProcedeArt222 true = true ∧
    alegacionDefectoTramiteProcedeArt222 false = false ∧
    resolucionRecursoNoAgravaArt223 false = true ∧
    resolucionRecursoNoAgravaArt223 true = false ∧
    alegacionNuevosHechosEnTerminoArt225 ⟨4⟩ = true ∧
    alegacionNuevosHechosEnTerminoArt225 ⟨5⟩ = true ∧
    alegacionNuevosHechosEnTerminoArt225 ⟨6⟩ = false ∧
    alegacionNulidadEnApelacionAdmisibleArt226 true = true ∧
    alegacionNulidadEnApelacionAdmisibleArt226 false = false ∧
    procedeNulidadProcedimientoApelacionArt227 true = true ∧
    procedeNulidadProcedimientoApelacionArt227 false = false ∧
    sustitucionNulidadActoValidaArt228 true false = true ∧
    sustitucionNulidadActoValidaArt228 true true = false := by
  decide

example :
    suspensionActoImpugnadoValidaArt229 ⟨2⟩ ⟨3⟩ true true true = true ∧
    suspensionActoImpugnadoValidaArt229 ⟨3⟩ ⟨3⟩ true true true = true ∧
    suspensionActoImpugnadoValidaArt229 ⟨4⟩ ⟨3⟩ true true true = false ∧
    suspensionActoImpugnadoValidaArt229 ⟨3⟩ ⟨2⟩ true true true = true ∧
    suspensionActoImpugnadoValidaArt229 ⟨3⟩ ⟨4⟩ true true true = false ∧
    apelacionContratacionPublicaArt231 ⟨2⟩ ⟨7⟩ = (true, false) ∧
    apelacionContratacionPublicaArt231 ⟨3⟩ ⟨7⟩ = (true, false) ∧
    apelacionContratacionPublicaArt231 ⟨4⟩ ⟨7⟩ = (false, false) ∧
    apelacionContratacionPublicaArt231 ⟨3⟩ ⟨8⟩ = (true, true) ∧
    recursoRevisionEnPlazoArt232 .errorHechoManifiestoEnDocumentos ⟨0⟩ ⟨0⟩ false = true ∧
    recursoRevisionEnPlazoArt232 .errorHechoManifiestoEnDocumentos ⟨1⟩ ⟨0⟩ false = true ∧
    recursoRevisionEnPlazoArt232 .errorHechoManifiestoEnDocumentos ⟨2⟩ ⟨0⟩ false = false ∧
    recursoRevisionEnPlazoArt232 .errorDerechoManifiesto ⟨0⟩ ⟨19⟩ false = true ∧
    recursoRevisionEnPlazoArt232 .errorDerechoManifiesto ⟨0⟩ ⟨20⟩ false = true ∧
    recursoRevisionEnPlazoArt232 .errorDerechoManifiesto ⟨0⟩ ⟨21⟩ false = false ∧
    revisionAdmitidaEnTerminoArt233 ⟨19⟩ true = true ∧
    revisionAdmitidaEnTerminoArt233 ⟨20⟩ true = true ∧
    revisionAdmitidaEnTerminoArt233 ⟨21⟩ true = false ∧
    revisionResueltaEnTerminoMesArt234 ⟨0⟩ true = true ∧
    revisionResueltaEnTerminoMesArt234 ⟨1⟩ true = true ∧
    revisionResueltaEnTerminoMesArt234 ⟨2⟩ true = false ∧
    procedeEjecucionForzosaArt235 false = true ∧
    procedeEjecucionForzosaArt235 true = false ∧
    ejecucionPatrimonialViaCoactivaArt238 true = true ∧
    ejecucionPatrimonialViaCoactivaArt238 false = false ∧
    recargoSustitutorioCentavosArt239 ⟨10000⟩ = ⟨2000⟩ ∧
    totalEjecucionSustitutoriaCentavosArt239 ⟨10000⟩ ⟨500⟩ ⟨1000⟩ = ⟨13500⟩ ∧
    multaCompulsoriaValidaArt240 true false = true ∧
    multaCompulsoriaValidaArt240 true true = false ∧
    compulsionPersonalPermitidaArt241 true true true = true ∧
    compulsionPersonalPermitidaArt241 false true true = false := by
  decide

example :
    provisionBienesServiciosValidaArt242 true true true = true ∧
    provisionBienesServiciosValidaArt242 true false true = false ∧
    autoridadReestructuraProvisionArt243 true true false = true ∧
    autoridadReestructuraProvisionArt243 true false true = false ∧
    nuevoProcedimientoTrasCaducidadPermitidoArt244 false = true ∧
    nuevoProcedimientoTrasCaducidadPermitidoArt244 true = false ∧
    sancionPrescritaArt246 false true = true ∧
    sancionPrescritaArt246 false false = false ∧
    prescripcionReanudadaArt247 ⟨0⟩ false = false ∧
    prescripcionReanudadaArt247 ⟨1⟩ false = false ∧
    prescripcionReanudadaArt247 ⟨2⟩ false = true ∧
    garantiasSancionadorCumplidasArt248 true true true true = true ∧
    garantiasSancionadorCumplidasArt248 false true true true = false ∧
    procedeAdvertenciaInspeccionArt249 true = true ∧
    procedeAdvertenciaInspeccionArt249 false = false ∧
    inicioSancionadorValidoArt250 true true = true ∧
    inicioSancionadorValidoArt250 false true = false ∧
    contenidoInicioSancionadorValidoArt251 true true true true = true ∧
    contenidoInicioSancionadorValidoArt251 true true false true = false ∧
    inicioEquivaleADictamenArt252 ⟨9⟩ false true = false ∧
    inicioEquivaleADictamenArt252 ⟨10⟩ false true = false ∧
    inicioEquivaleADictamenArt252 ⟨11⟩ false true = true ∧
    terminaSancionadorPorPagoVoluntarioArt253 true = true ∧
    terminaSancionadorPorPagoVoluntarioArt253 false = false ∧
    deberComunicarOtraInfraccionArt254 true true = true ∧
    deberComunicarOtraInfraccionArt254 true false = false ∧
    alegacionInstruccionEnTerminoArt255 ⟨9⟩ = true ∧
    alegacionInstruccionEnTerminoArt255 ⟨10⟩ = true ∧
    alegacionInstruccionEnTerminoArt255 ⟨11⟩ = false ∧
    habilitadoCierrePruebaSancionArt256 false ⟨9⟩ = false ∧
    habilitadoCierrePruebaSancionArt256 false ⟨10⟩ = false ∧
    habilitadoCierrePruebaSancionArt256 false ⟨11⟩ = true ∧
    pruebaSancionadorAdmisibleArt256 true = true ∧
    pruebaSancionadorAdmisibleArt256 false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COA.Bloque02
