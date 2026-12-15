import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02

Formalización granular integral de las 109 unidades del Bloque02 de la
**Ley Orgánica Electoral y de Organizaciones Políticas de la República del Ecuador
(Código de la Democracia)**
(`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador`):
- Título I, Cap. VII–IX: Calificación e inmunidad de candidaturas (Art. 108), papeletas,
  voto electrónico, horarios `06h30`/`07h00`/`17h00` nacional y `08h30`/`09h00`/`19h00` exterior,
  ley seca `36h`/`12h`, escrutinios JRV y juntas, inconsistencia `> 1%`, suspensión `> 12h`,
  escrutinio nacional `3`–`7` días, nulidades `30%`, circunscripciones, escaños regionales/distritales
  y municipales (incluyendo vacíos literales en Arts. 152 y 156), elección presidencial `40% + > 10%`
  y segunda vuelta `45` días, credenciales y sucesión paritaria (Arts. 108–167.1)
- Título II: Participación, observación electoral nacional e internacional, democracia directa,
  enmienda `8%`, reforma `1%` (`1` año), iniciativa normativa `0.25%` (`180` días), consulta
  popular `5%`/`10%`, Constituyente `12%`, revocatoria del mandato (Arts. 168–201)
- Título III: Campaña de revocatoria, límites de gasto electoral (Arts. 209–210), sistema
  contable `15` días, requerimiento `8` días, aportes (`5%`, `10%`, `30%`, `50%`, `20%`),
  prohibiciones y reintegro `50%` si `< 4%` de votos válidos en `90` días (Arts. 202.1–224).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador"
def codigoPadre : String := "CodigoDemocracia"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115"
  , "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123"
  , "art-124", "art-125", "art-126", "art-127", "art-132", "art-133", "art-134", "art-135"
  , "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-143", "art-144"
  , "art-145", "art-146", "art-147", "art-148", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-159", "art-161", "art-162", "art-163"
  , "art-166", "art-167", "art-167-1", "art-168", "art-169", "art-170", "art-171", "art-172"
  , "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202-1", "art-204", "art-205"
  , "art-206", "art-208", "art-209", "art-210", "art-211", "art-211-1", "art-211-2", "art-212"
  , "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-223-1", "art-224"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EstadoCandidaturaArt108 where
  | valida
  | anuladasAmbasPorMultiplicidad
  deriving DecidableEq, Repr, BEq

inductive RegimenFueroArt108 where
  | inmunidadProcesoYDetencion
  | procesablePorExcepcion
  | fueroCorteNacionalOProvincial
  | sinFueroPorViolenciaIntrafamiliar
  | sinFueroOrdinario
  deriving DecidableEq, Repr, BEq

inductive ModalidadReemplazoArt112 where
  | improcedente
  | reimprimirPapeletas
  | usarPapeletasImpresasParaReemplazante
  deriving DecidableEq, Repr, BEq

structure HoraElectoral where
  hora : Nat
  minuto : Nat
  deriving DecidableEq, Repr, BEq

inductive DocumentoElectorArt115 where
  | cedulaIdentidad
  | pasaporte
  | documentoConsular
  deriving DecidableEq, Repr, BEq

inductive ClasificacionVotoArt126 where
  | valido
  | blanco
  | nulo
  deriving DecidableEq, Repr, BEq

inductive AjustePapeletasArt125 where
  | conformeSinAjuste
  | excluirExcedentesPorSorteo (cantidad : Nat)
  | continuarConConstanciaFaltantes (faltantes : Nat)
  deriving DecidableEq, Repr, BEq

inductive EstadoActaEscrutinioArt134 where
  | validada
  | suspensaPorInconsistenciaOFirmas
  deriving DecidableEq, Repr, BEq

inductive ResultadoEscrutinioNacionalArt141 where
  | dentroDeVentana
  | antesDelMinimoTresDias
  | fueraDePlazoSieteDias
  deriving DecidableEq, Repr, BEq

inductive OrigenPresupuestarioConsultaArt185 where
  | presupuestoGAD
  | presupuestoGeneralEstado
  deriving DecidableEq, Repr, BEq

inductive DignidadGastoArt209 where
  | binomioPresidencialPrimeraVuelta
  | binomioPresidencialSegundaVuelta
  | parlamentoAndino
  | asambleistaOProvincialORegional
  | asambleistaExterior
  | alcalde
  | consejeroRegional
  | concejal
  | vocalJuntaParroquial
  deriving DecidableEq, Repr, BEq

inductive NivelParticipacionArt195 where
  | nacional
  | local
  | exterior
  deriving DecidableEq, Repr, BEq

inductive EstadoIniciativaNormativaArt194 where
  | enTramiteLegislativo
  | vigentePorSilencioLegislativo
  | enmendadaParcialmente
  | vetoTotalProhibido
  deriving DecidableEq, Repr, BEq

inductive TipoObservacionInternacionalArt176 where
  | independiente
  | conducida
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes de dominio jurídico (todas conectadas a funciones ejecutables)
-- ============================================================================

def horasVedaAlcoholAntesArt123 : Horas := ⟨36⟩
def horasVedaAlcoholDespuesArt123 : Horas := ⟨12⟩
def diasMaxEscrutinioJuntaArt132 : Dias := ⟨10⟩
def horasMaxSuspensionEscrutinioArt140 : Horas := ⟨12⟩
def diasNotificacionResultadosArt137 : Dias := ⟨1⟩
def diasRecursoAdjudicacionArt137 : Dias := ⟨3⟩
def umbralInconsistenciaBpsArt138 : PuntosBase := ⟨100⟩
def diasMinEscrutinioNacionalArt141 : Dias := ⟨3⟩
def diasMaxEscrutinioNacionalArt141 : Dias := ⟨7⟩
def umbralNulidadEleccionBpsArt147 : PuntosBase := ⟨3000⟩
def diasRepeticionEleccionesArt148 : Dias := ⟨10⟩
def diasSegundaVueltaArt161 : Dias := ⟨45⟩
def bpsPrimeraVueltaUmbralArt161 : PuntosBase := ⟨4000⟩
def bpsDiferenciaPrimeraVueltaArt161 : PuntosBase := ⟨1000⟩
def diasCertificacionAsambleaArt183 : Dias := ⟨3⟩
def diasConvocatoriaConsultaArt184 : Dias := ⟨15⟩
def diasRealizacionConsultaArt184 : Dias := ⟨60⟩
def bpsEnmiendaConstitucionalArt187 : PuntosBase := ⟨800⟩
def bpsReformaParcialArt188 : PuntosBase := ⟨100⟩
def diasRemisionReformaArt189 : Dias := ⟨3⟩
def diasVerificacionReformaArt189 : Dias := ⟨15⟩
def aniosTratoReformaArt190 : Anios := ⟨1⟩
def diasConvocatoriaReformaArt192 : Dias := ⟨7⟩
def diasRealizacionReformaArt192 : Dias := ⟨60⟩
def bpsIniciativaNormativaArt193 : PuntosBase := ⟨25⟩
def diasTratoIniciativaNormativaArt194 : Dias := ⟨180⟩
def bpsConsultaNacionalArt195 : PuntosBase := ⟨500⟩
def bpsConsultaLocalArt195 : PuntosBase := ⟨1000⟩
def bpsAsambleaConstituyenteArt197 : PuntosBase := ⟨1200⟩
def diasPublicacionConsultaArt198 : Dias := ⟨7⟩
def diasVerificacionRevocatoriaArt200 : Dias := ⟨15⟩
def diasRealizacionRevocatoriaArt200 : Dias := ⟨60⟩
def diasReporteSistemaContableArt211_1 : Dias := ⟨15⟩
def diasEntregaInformacionArt213 : Dias := ⟨8⟩
def bpsLimiteAportePersonaNaturalArt221 : PuntosBase := ⟨500⟩
def bpsLimiteAporteCandidatoArt221 : PuntosBase := ⟨1000⟩
def bpsLimiteIngresoAnualAportanteArt221 : PuntosBase := ⟨3000⟩
def bpsLimiteRentasFinancierasArt222 : PuntosBase := ⟨5000⟩
def bpsLimiteCreditosArt223 : PuntosBase := ⟨2000⟩
def bpsReintegroFondoPromocionArt223_1 : PuntosBase := ⟨5000⟩
def bpsUmbralVotosReintegroArt223_1 : PuntosBase := ⟨400⟩
def diasReintegroFondoArt223_1 : Dias := ⟨90⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

-- Art. 108
def evaluarMultiplicidadCandidaturaArt108 (cantidadDignidades : Nat) :
    EstadoCandidaturaArt108 :=
  if cantidadDignidades > 1 then .anuladasAmbasPorMultiplicidad else .valida

def renunciaCandidaturaAdmisibleArt108 (calificadaEInscrita : Bool) : Bool :=
  !calificadaEInscrita

def evaluarFueroCandidatoArt108
    (calificada proclamadaResult ganadora flagrante delitoSexual violenciaGenero violenciaIntrafam : Bool) :
    RegimenFueroArt108 :=
  if !proclamadaResult then
    if !calificada then .sinFueroOrdinario
    else if flagrante || delitoSexual || violenciaGenero || violenciaIntrafam then .procesablePorExcepcion
    else .inmunidadProcesoYDetencion
  else if !ganadora then .sinFueroOrdinario
  else if violenciaIntrafam then .sinFueroPorViolenciaIntrafamiliar
  else .fueroCorteNacionalOProvincial

-- Art. 109
def votacionDirectaValidaArt109 (usaPapeletaCNE usaVotoElectronicoSeguro registroPaquetes : Bool) : Bool :=
  (usaPapeletaCNE || usaVotoElectronicoSeguro) && registroPaquetes

-- Art. 110
def papeletaOficialValidaArt110
    (disenoPrivativoCNE eleccionPersonalizada incluyeFotoYNombre controlYCadenaCustodia : Bool) : Bool :=
  disenoPrivativoCNE && (!eleccionPersonalizada || incluyeFotoYNombre) && controlYCadenaCustodia

-- Art. 112
def evaluarReemplazoCandidatoArt112
    (falleceOInhabilitado antesElecciones mismaOrganizacionOAlianza antesImpresionPapeletas : Bool) :
    ModalidadReemplazoArt112 :=
  if !(falleceOInhabilitado && antesElecciones && mismaOrganizacionOAlianza) then .improcedente
  else if antesImpresionPapeletas then .reimprimirPapeletas
  else .usarPapeletasImpresasParaReemplazante

-- Art. 113
def modalidadVotacionElectronicaValidaArt113
    (autorizadaPorCNE enExterior metodoTelematicoOCorrespondencia votoSecreto escrutinioPublico : Bool) : Bool :=
  autorizadaPorCNE && (!enExterior || (metodoTelematicoOCorrespondencia && votoSecreto && escrutinioPublico))

-- Art. 114
def horaInstalacionJRVEnPuntoArt114 (enExterior : Bool) (h : HoraElectoral) : Bool :=
  if enExterior then h.hora == 8 && h.minuto == 30
  else h.hora == 6 && h.minuto == 30

-- Art. 115
def horaInicioRecepcionVotoArt115 (enExterior : Bool) (h : HoraElectoral) : Bool :=
  if enExterior then h.hora == 9 && h.minuto == 0
  else h.hora == 7 && h.minuto == 0

def electorHabilitadoRecepcionVotoArt115
    (doc : DocumentoElectorArt115) (constaEnPadron urnasExhibidasVacias : Bool) : Bool :=
  match doc with
  | .cedulaIdentidad | .pasaporte | .documentoConsular => constaEnPadron && urnasExhibidasVacias

-- Art. 117
def reclamoDelegadoResueltoEnJRVArt117 (resueltoInmediato constaEnActa : Bool) : Bool :=
  resueltoInmediato && constaEnActa

-- Art. 118
def sufragioEnHorarioAbiertoArt118 (enExterior : Bool) (h : HoraElectoral) : Bool :=
  let totalMin := h.hora * 60 + h.minuto
  if enExterior then totalMin < 19 * 60
  else totalMin < 17 * 60

def efectoCierreEnFilaArt118 (llegoDespuesCierre : Bool) : Bool × Bool :=
  -- (puedeVotar, recibeCertificadoProvisionalPresentacion)
  if llegoDespuesCierre then (false, true) else (true, false)

-- Art. 119
def marcaValidaUnipersonalArt119 (marcasCasilleros : Nat) : Bool :=
  marcasCasilleros == 1

-- Art. 120
def votoListaCerradaBloqueadaValidoArt120 (listasMarcadas : Nat) (votoCruzadoEntreListas : Bool) : Bool :=
  listasMarcadas == 1 && !votoCruzadoEntreListas

-- Art. 121
def esGanadorConcejalUninominalArt121 (votosPropios maxOtros : Nat) : Bool :=
  votosPropios > maxOtros

-- Art. 122
def resultadoVerificacionPadronArt122 (identidadComprobada constaEnPadron : Bool) : Bool × Bool :=
  -- (puedeSufragar, recibeCertificadoPresentacion)
  if !identidadComprobada then (false, false)
  else if constaEnPadron then (true, false)
  else (false, true)

-- Art. 123
def ventaOConsumoAlcoholProhibidoArt123 (esDiaElecciones : Bool) (horasAntes horasDespues : Horas) : Bool :=
  esDiaElecciones ||
  (horasAntes.valor > 0 && horasAntes.valor ≤ horasVedaAlcoholAntesArt123.valor) ||
  (horasDespues.valor > 0 && horasDespues.valor ≤ horasVedaAlcoholDespuesArt123.valor)

-- Art. 124
def ordenEscrutinioJRVValidoArt124 (iniciadoInmediato unipersonalesAntesQuePluripersonales : Bool) : Bool :=
  iniciadoInmediato && unipersonalesAntesQuePluripersonales

-- Art. 125
def conciliarPapeletasYSufragantesArt125 (papeletas sufragantes : Nat) : AjustePapeletasArt125 :=
  if papeletas == sufragantes then .conformeSinAjuste
  else if papeletas > sufragantes then .excluirExcedentesPorSorteo (papeletas - sufragantes)
  else .continuarConConstanciaFaltantes (sufragantes - papeletas)

def actaJRVCompletaArt125 (ejemplares : Nat) (voluntadInteligible : Bool) : Bool :=
  ejemplares == 3 && voluntadInteligible

-- Art. 126
def clasificarVotoArt126
    (esUnipersonal : Bool) (marcasUnipersonal listasMarcadas : Nat)
    (preferenciaEntreListas palabrasNuloOTachaduras : Bool) : ClasificacionVotoArt126 :=
  if palabrasNuloOTachaduras then .nulo
  else if esUnipersonal then
    if marcasUnipersonal == 0 then .blanco
    else if marcasUnipersonal > 1 then .nulo
    else .valido
  else
    if listasMarcadas == 0 && !preferenciaEntreListas then .blanco
    else if listasMarcadas > 1 || preferenciaEntreListas then .nulo
    else .valido

-- Art. 127
def entregaYPublicacionActaJRVArt127
    (ejemplares : Nat) (firmaPresidente firmaSecretario : Bool) (casoFortuitoOFuerzaMayor difusionIninterrumpida : Bool) : Bool :=
  ejemplares == 3 && firmaPresidente && firmaSecretario && (difusionIninterrumpida || casoFortuitoOFuerzaMayor)

-- Art. 132
def escrutinioJuntaEnPlazoArt132 (enExterior : Bool) (horaInicio : HoraElectoral) (diasDuracion : Dias) (ampliacionCNE : Bool) : Bool :=
  let minHora := if enExterior then 19 else 17
  horaInicio.hora ≥ minHora &&
  (diasDuracion.valor ≤ diasMaxEscrutinioJuntaArt132.valor || ampliacionCNE)

-- Art. 134
def estadoActaExamenJuntaArt134 (inconsistenciaNumerica firmaPresidente firmaSecretario : Bool) :
    EstadoActaEscrutinioArt134 :=
  if inconsistenciaNumerica || !(firmaPresidente && firmaSecretario) then
    .suspensaPorInconsistenciaOFirmas
  else
    .validada

-- Art. 135
def computoTotalVotosActaArt135 (validos nulos blancos : Nat) : Nat :=
  validos + nulos + blancos

-- Art. 136
def actaGeneralJuntaValidaArt136 (ejemplares : Nat) (firmaPresidente firmaSecretario : Bool) : Bool :=
  ejemplares == 2 && firmaPresidente && firmaSecretario

-- Art. 137
def notificacionResultadosEnPlazoArt137 (diasDesdeCierre : Dias) : Bool :=
  diasDesdeCierre.valor ≤ diasNotificacionResultadosArt137.valor

def recursoAdjudicacionAdmisibleArt137
    (esPluripersonal versaSoloSobreCalculoMatematico impugnaResultadoEscrutinio : Bool) (diasDesdeNotif : Dias) : Bool :=
  esPluripersonal && versaSoloSobreCalculoMatematico && !impugnaResultadoEscrutinio &&
  diasDesdeNotif.valor ≤ diasRecursoAdjudicacionArt137.valor

-- Art. 138
def verificarSufragiosUrnaArt138
    (sufragantes sufragios : Nat) (faltaFirmaPresidente faltaFirmaSecretario copiaDiscrepanteSuscrita : Bool) : Bool :=
  let diff := if sufragantes ≥ sufragios then sufragantes - sufragios else sufragios - sufragantes
  let inconsistencia := sufragantes > 0 && diff * 10000 > sufragantes * umbralInconsistenciaBpsArt138.valor
  let faltanAmbasFirmas := faltaFirmaPresidente && faltaFirmaSecretario
  inconsistencia || faltanAmbasFirmas || copiaDiscrepanteSuscrita

-- Art. 139
def puedeEscrutarSinActaEnPaqueteArt139 (copiasValidasPresentadas : Nat) : Bool :=
  copiasValidasPresentadas ≥ 2

-- Art. 140
def procedeDestitucionJuntaPorSuspensionArt140 (horasSuspension : Horas) (justificada : Bool) : Bool :=
  !justificada && horasSuspension.valor > horasMaxSuspensionEscrutinioArt140.valor

-- Art. 141
def evaluarVentanaEscrutinioNacionalArt141 (diasDesdeEleccion : Dias) : ResultadoEscrutinioNacionalArt141 :=
  if diasDesdeEleccion.valor < diasMinEscrutinioNacionalArt141.valor then .antesDelMinimoTresDias
  else if diasDesdeEleccion.valor > diasMaxEscrutinioNacionalArt141.valor then .fueraDePlazoSieteDias
  else .dentroDeVentana

-- Art. 143
def esNulaVotacionArt143
    (diaOHoraDistinto sinConcurrenciaPresYSec lugarDistintoNoPermitido suplantacionOAlteracion
     sinFirmaPresNiSec papeletasNoOficiales : Bool) : Bool :=
  diaOHoraDistinto || sinConcurrenciaPresYSec || lugarDistintoNoPermitido ||
  suplantacionOAlteracion || sinFirmaPresNiSec || papeletasNoOficiales

-- Art. 144
def esNuloEscrutinioArt144 (sinQuorumLegal sinFirmasPresYSec falsedadActa : Bool) : Bool :=
  sinQuorumLegal || sinFirmasPresYSec || falsedadActa

-- Art. 145
def debeRealizarNuevoEscrutinioCNEArt145 (escrutinioDeclaradoNulo : Bool) : Bool :=
  escrutinioDeclaradoNulo

-- Art. 146
def produceNulidadPorVicioFormalArt146
    (faltaSoloUnaFirma errorCalculoRectificable inhabilidadVocal errorNombreVocal dudaSobreValidez : Bool) : Bool :=
  -- Art. 146: ninguna de estas causales ni la duda producen nulidad (*in dubio pro validez*)
  if faltaSoloUnaFirma || errorCalculoRectificable || inhabilidadVocal || errorNombreVocal || dudaSobreValidez then
    false
  else
    false

-- Art. 147
def esNulaEleccionArt147
    (totalJRV jrvAnuladas jrvNoInstaladasOSuspendidas : Nat) (afectaResultadoDefinitivo : Bool)
    (votosNulos votosTotalesCandidatosOListas : Nat) : Bool :=
  let nulidadPorJRV :=
    totalJRV > 0 && afectaResultadoDefinitivo &&
    (jrvAnuladas * 10000 ≥ totalJRV * umbralNulidadEleccionBpsArt147.valor ||
     jrvNoInstaladasOSuspendidas * 10000 ≥ totalJRV * umbralNulidadEleccionBpsArt147.valor)
  let nulidadPorVotos := votosNulos > votosTotalesCandidatosOListas
  nulidadPorJRV || nulidadPorVotos

-- Art. 148
def repeticionEleccionesEnPlazoArt148 (afectaResultadoDefinitivo : Bool) (diasDesdeNulidad : Dias) : Bool :=
  afectaResultadoDefinitivo && diasDesdeNulidad.valor ≤ diasRepeticionEleccionesArt148.valor

-- Art. 151
def representantesParlamentoAndinoArt151 : Nat × Nat := (5, 5)
def representantesParlamentoLatinoamericanoArt151 : Nat × Nat := (6, 6)

def totalCurulesParlamentosRegionalesArt151 (andino : Bool) : Nat :=
  let p := if andino then representantesParlamentoAndinoArt151 else representantesParlamentoLatinoamericanoArt151
  p.1 + p.2

-- Art. 152 (incluye vacío literal exacto en poblacion = 1_000_000 y subcircunscripción = 13)
def escanosConsejoRegionalODistritalArt152 (poblacion : Nat) : Option Nat :=
  if poblacion < 1000000 then some 15
  else if poblacion > 3000000 then some 25
  else if poblacion > 2000000 then some 21
  else if poblacion > 1000000 then some 19
  else none

def subcircunscripcionesUrbanasRegionalArt152 (representantes : Nat) : Option Nat :=
  if representantes < 8 then some 1
  else if representantes ≤ 12 then some 2
  else if representantes > 18 then some 4
  else if representantes > 13 then some 3
  else none

-- Art. 153, 154, 155, 159, 162
def ganadorMayoriaSimpleUnipersonal (votosCandidato maxOtros : Nat) : Bool :=
  votosCandidato > maxOtros

-- Art. 156 (incluye vacío literal exacto en 50_000 y 50_001 por redacción "más de X mil un" / "menos de 50.000")
def concejalesMunicipalesArt156 (poblacion : Nat) : Option Nat :=
  if poblacion > 400001 then some 15
  else if poblacion > 300001 then some 13
  else if poblacion > 200001 then some 11
  else if poblacion > 100001 then some 9
  else if poblacion > 50001 then some 7
  else if poblacion < 50000 then some 5
  else none

-- Art. 157
def escanosCircunscripcionMunicipalArt157 (totalConcejales pctPoblacionBps : Nat) : Nat :=
  let producto := totalConcejales * pctPoblacionBps
  let entero := producto / 10000
  let resto := producto % 10000
  let redondeado := if resto ≥ 5000 then entero + 1 else entero
  if redondeado == 0 then 1 else redondeado

def subcircunscripcionesUrbanasMunicipalArt157 (representantes : Nat) : Nat :=
  if representantes ≥ 8 && representantes ≤ 12 then 2 else 1

-- Art. 158
def vocalesJuntaParroquialArt158 (poblacion : Nat) : Nat :=
  if poblacion > 50000 then 7 else 5

-- Art. 161
def ganaEnPrimeraVueltaPresidencialArt161 (votosPrimero votosSegundo votosValidosTotales : Nat) : Bool :=
  if votosValidosTotales == 0 then false
  else
    let mayoriaAbsoluta := votosPrimero > votosValidosTotales / 2
    let cuarentaPorCiento := votosPrimero * 10000 ≥ votosValidosTotales * bpsPrimeraVueltaUmbralArt161.valor
    let diferenciaDiezPuntos :=
      votosPrimero > votosSegundo &&
      (votosPrimero - votosSegundo) * 10000 > votosValidosTotales * bpsDiferenciaPrimeraVueltaArt161.valor
    mayoriaAbsoluta || (cuarentaPorCiento && diferenciaDiezPuntos)

def segundaVueltaEnPlazoArt161 (diasDesdeProclamacion : Dias) : Bool :=
  diasDesdeProclamacion.valor ≤ diasSegundaVueltaArt161.valor

-- Art. 163
def binomioPrefecturaParitarioValidoArt163 (esMujerPrimero esMujerSegundo : Bool) : Bool :=
  esMujerPrimero != esMujerSegundo

-- Art. 166
def habilitadoPosesionCredencialArt166 (adjudicacionFirme firmaPresidencia firmaSecretaria firmaElecto : Bool) : Bool :=
  adjudicacionFirme && firmaPresidencia && firmaSecretaria && firmaElecto

-- Art. 167
def paridadVicealcaldeValidaArt167 (alcaldeEsMujer vicealcaldeEsMujer : Bool) : Bool :=
  alcaldeEsMujer != vicealcaldeEsMujer

def sancionPosteriorPosesionPermitidaArt167 (posesionado : Bool) : Bool :=
  -- Posesionados no afecta competencia sancionadora
  posesionado || !posesionado

-- Art. 167.1
def existeSucesorEnListaOAsambleaArt167_1
    (haySuplenteEnLista hayPrincipalOSuplenteSiguiente esAsambleista hayEnListaNacional haySiguienteLista : Bool) : Bool :=
  haySuplenteEnLista || hayPrincipalOSuplenteSiguiente || (esAsambleista && hayEnListaNacional) || haySiguienteLista

-- Art. 169
def participacionCiudadanaAcreditadaArt169 (acreditadaPorCNE : Bool) : Bool :=
  acreditadaPorCNE

-- Art. 170
def conductaObservadorLicitaArt170
    (juicioValorEnInforme obstaculizaAutoridad proselitismo afiliadoOMilitante ofendeAutoridadOSujeto declaraTriunfo : Bool) : Bool :=
  !(juicioValorEnInforme || obstaculizaAutoridad || proselitismo || afiliadoOMilitante || ofendeAutoridadOSujeto || declaraTriunfo)

-- Art. 177
def facultadObservadorAcreditadoArt177 (acreditadoPorCNE : Bool) : Bool :=
  acreditadoPorCNE

-- Art. 178
def informeObservacionValidoArt178 (personaNaturalDesignada : Bool) : Bool :=
  personaNaturalDesignada

-- Art. 179
def obstaculizacionFuerzaPublicaJustificadaArt179
    (observadorAcreditado contravencionManifiestaDeLey violentaNormasProceso excedeAtribuciones : Bool) : Bool :=
  !observadorAcreditado || contravencionManifiestaDeLey || violentaNormasProceso || excedeAtribuciones

-- Art. 180
def actuacionObservadorEnRecintoLicitaArt180
    (compromisoObjetividad incideEnElectoresOVocales absuelveConsultas haceProselitismo : Bool) : Bool :=
  compromisoObjetividad && !incideEnElectoresOVocales && !absuelveConsultas && !haceProselitismo

-- Art. 182
def respaldoCiudadanoValidoArt182 (tieneNombreApellido tieneCedula tieneFirmaOHuella : Bool) : Bool :=
  tieneNombreApellido && tieneCedula && tieneFirmaOHuella

-- Art. 183
def certificacionAsambleaEnPlazoArt183 (diasTranscurridos : Dias) : Bool :=
  diasTranscurridos.valor ≤ diasCertificacionAsambleaArt183.valor

-- Art. 184
def convocatoriaYConsultaEnPlazoArt184 (diasParaConvocar diasParaRealizar : Dias) : Bool :=
  diasParaConvocar.valor ≤ diasConvocatoriaConsultaArt184.valor &&
  diasParaRealizar.valor ≤ diasRealizacionConsultaArt184.valor

-- Art. 185
def imputacionPresupuestariaConsultaArt185 (convocadaPorGAD : Bool) : OrigenPresupuestarioConsultaArt185 :=
  if convocadaPorGAD then .presupuestoGAD else .presupuestoGeneralEstado

-- Art. 187
def iniciativaEnmiendaAdmisibleArt187
    (respaldos totalRegistro : Nat)
    (alteraEstructuraOEstado restringeDerechos modificaProcedimientoReforma : Bool) : Bool :=
  totalRegistro > 0 &&
  respaldos * 10000 ≥ totalRegistro * bpsEnmiendaConstitucionalArt187.valor &&
  !alteraEstructuraOEstado && !restringeDerechos && !modificaProcedimientoReforma

-- Art. 188
def iniciativaReformaParcialAdmisibleArt188
    (respaldos totalRegistro : Nat) (restringeDerechos modificaProcedimientoReforma : Bool) : Bool :=
  totalRegistro > 0 &&
  respaldos * 10000 ≥ totalRegistro * bpsReformaParcialArt188.valor &&
  !restringeDerechos && !modificaProcedimientoReforma

-- Art. 189
def tramiteVerificacionReformaEnPlazoArt189 (diasRemisionAsamblea diasVerificacionCNE : Dias) : Bool :=
  diasRemisionAsamblea.valor ≤ diasRemisionReformaArt189.valor &&
  diasVerificacionCNE.valor ≤ diasVerificacionReformaArt189.valor

-- Art. 190
def asambleaEnPlazoReformaArt190 (aniosTranscurridos : Anios) : Bool :=
  aniosTranscurridos.valor ≤ aniosTratoReformaArt190.valor

-- Art. 191
def participacionProponentesEnDebateArt191 (medianteRepresentantes : Bool) : Bool :=
  medianteRepresentantes

-- Art. 192
def procedeConsultaReformaPorOmisionArt192
    (asambleaTratoEnAnio dictamenCCConforme otraPropuestaEnTramite : Bool)
    (diasConvocatoria diasRealizacion : Dias) : Bool :=
  !asambleaTratoEnAnio && dictamenCCConforme && !otraPropuestaEnTramite &&
  diasConvocatoria.valor ≤ diasConvocatoriaReformaArt192.valor &&
  diasRealizacion.valor ≤ diasRealizacionReformaArt192.valor

-- Art. 193
def iniciativaNormativaRespaldoSuficienteArt193 (respaldos totalRegistro : Nat) : Bool :=
  totalRegistro > 0 &&
  respaldos * 10000 ≥ totalRegistro * bpsIniciativaNormativaArt193.valor

-- Art. 194
def evaluarIniciativaNormativaArt194
    (diasTranscurridos : Dias) (tratadaPorOrgano esProyectoDeLey enmiendaPresidencial vetoTotalPresidencial : Bool) :
    EstadoIniciativaNormativaArt194 :=
  if !tratadaPorOrgano && diasTranscurridos.valor > diasTratoIniciativaNormativaArt194.valor then
    .vigentePorSilencioLegislativo
  else if esProyectoDeLey && vetoTotalPresidencial then
    .vetoTotalProhibido
  else if esProyectoDeLey && enmiendaPresidencial then
    .enmendadaParcialmente
  else
    .enTramiteLegislativo

-- Art. 195
def consultaPopularCiudadanaValidaArt195
    (nivel : NivelParticipacionArt195) (respaldos totalRegistro : Nat)
    (sobreTributosUOrgPoliticoAdmin dictamenPrevioCC : Bool) : Bool :=
  if sobreTributosUOrgPoliticoAdmin || !dictamenPrevioCC || totalRegistro == 0 then false
  else
    let bpsReq := match nivel with
      | .nacional => bpsConsultaNacionalArt195.valor
      | .local => bpsConsultaLocalArt195.valor
      | .exterior => bpsConsultaNacionalArt195.valor
    respaldos * 10000 ≥ totalRegistro * bpsReq

def consultaGADValidaArt195
    (votosAFavor totalIntegrantes : Nat) (sobreTributosUOrgPoliticoAdmin : Bool) : Bool :=
  !sobreTributosUOrgPoliticoAdmin && totalIntegrantes > 0 && votosAFavor * 4 ≥ totalIntegrantes * 3

-- Art. 196
def eleccionesRegionODMQEnPlazoArt196
    (aprobadaEnCadaProvinciaOCanton esDMQ cantonesConurbanos : Nat) (diasEleccion : Dias) : Bool :=
  aprobadaEnCadaProvinciaOCanton > 0 &&
  (esDMQ == 0 || cantonesConurbanos ≥ 2) &&
  diasEleccion.valor ≤ 45

-- Art. 197
def convocatoriaAsambleaConstituyenteValidaArt197
    (porPresidente : Bool) (votosAsamblea totalAsamblea respaldosCiudadanos totalRegistro : Nat)
    (diasConvocatoria diasRealizacion : Dias) : Bool :=
  let iniciativaValida :=
    porPresidente ||
    (totalAsamblea > 0 && votosAsamblea * 3 ≥ totalAsamblea * 2) ||
    (totalRegistro > 0 && respaldosCiudadanos * 10000 ≥ totalRegistro * bpsAsambleaConstituyenteArt197.valor)
  iniciativaValida &&
  diasConvocatoria.valor ≤ diasConvocatoriaConsultaArt184.valor &&
  diasRealizacion.valor ≤ diasRealizacionConsultaArt184.valor

-- Art. 198
def aprobacionConsultaYPublicacionArt198 (votosAFavor votosValidosTotales : Nat) (diasPublicacionRO : Dias) : Bool :=
  votosValidosTotales > 0 &&
  votosAFavor > votosValidosTotales / 2 &&
  diasPublicacionRO.valor ≤ diasPublicacionConsultaArt198.valor

-- Art. 199
def revocatoriaMandatoOportunaArt199 (mesesCumplidos mesesDuracionPeriodo procesosPreviosEnPeriodo : Nat) : Bool :=
  procesosPreviosEnPeriodo == 0 &&
  mesesCumplidos ≥ 12 &&
  mesesCumplidos + 12 < mesesDuracionPeriodo

-- Art. 200
def tramiteRevocatoriaEnPlazoArt200 (respaldosCalificados cumpleLOPC : Bool) (diasVerificacion diasRealizacion : Dias) : Bool :=
  respaldosCalificados && cumpleLOPC &&
  diasVerificacion.valor ≤ diasVerificacionRevocatoriaArt200.valor &&
  diasRealizacion.valor ≤ diasRealizacionRevocatoriaArt200.valor

-- Art. 201
def revocatoriaAprobadaArt201 (esPresidente : Bool) (votosSi votosValidos sufragantes : Nat) : Bool :=
  if esPresidente then sufragantes > 0 && votosSi > sufragantes / 2
  else votosValidos > 0 && votosSi > votosValidos / 2

-- Art. 202.1
def campanaRevocatoriaValidaArt202_1 (financiamientoPublico usoBienesEstado : Bool) : Bool :=
  !financiamientoPublico && !usoBienesEstado

-- Art. 204
def entregaPromocionalLicitaArt204 (esDonacionDadivaORegalo esArticuloPromocionalReglamentado : Bool) : Bool :=
  !esDonacionDadivaORegalo || esArticuloPromocionalReglamentado

-- Art. 205
def publicidadElectoralPermitidaArt205 (despuesDeConvocatoria dispuestaPorCNE : Bool) : Bool :=
  !despuesDeConvocatoria || dispuestaPorCNE

-- Art. 206
def pronosticoElectoralHabilitadoArt206 (inscritaYRegistradaEnCNE : Bool) : Bool :=
  inscritaYRegistradaEnCNE

-- Art. 208
def difusionPreCampanaValidaArt208 (contrataMediosOVallas imputadaAGastoElectoral : Bool) : Bool :=
  !contrataMediosOVallas && imputadaAGastoElectoral

-- Art. 209 (Nota: en texto oficial "cero coma cuarenta centavos" etc. equivale a $0.40 = 40 centavos;
-- Num. 5 contempla excepción < 15.000 empadronados mín $5.000 sobre < 35.000 mín $20.000)
def calcularLimiteGastoBaseCentavosArt209 (dignidad : DignidadGastoArt209) (empadronados : Nat)
    (limiteGobernadorCentavos limiteAlcaldeCentavos limitePrimeraVueltaCentavos : CentavosUSD) : CentavosUSD :=
  match dignidad with
  | .binomioPresidencialPrimeraVuelta => ⟨empadronados * 40⟩
  | .binomioPresidencialSegundaVuelta => ⟨aplicarPuntosBase limitePrimeraVueltaCentavos.valor ⟨4000⟩⟩
  | .parlamentoAndino => ⟨empadronados * 1⟩
  | .asambleistaOProvincialORegional => ⟨max (empadronados * 30) 3000000⟩
  | .asambleistaExterior => ⟨empadronados * 60⟩
  | .alcalde =>
      if empadronados < 15000 then ⟨max (empadronados * 40) 500000⟩
      else if empadronados < 35000 then ⟨max (empadronados * 40) 2000000⟩
      else ⟨empadronados * 40⟩
  | .consejeroRegional => ⟨aplicarPuntosBase limiteGobernadorCentavos.valor ⟨6000⟩⟩
  | .concejal => ⟨aplicarPuntosBase limiteAlcaldeCentavos.valor ⟨6000⟩⟩
  | .vocalJuntaParroquial => ⟨max (empadronados * 60) 400000⟩

def calcularLimiteGastoTotalCentavosArt209
    (dignidad : DignidadGastoArt209) (empadronados : Nat)
    (limiteGobernadorCentavos limiteAlcaldeCentavos limitePrimeraVueltaCentavos : CentavosUSD)
    (amazoniaOGalapagos : Bool) : CentavosUSD :=
  let base := calcularLimiteGastoBaseCentavosArt209 dignidad empadronados
    limiteGobernadorCentavos limiteAlcaldeCentavos limitePrimeraVueltaCentavos
  if amazoniaOGalapagos then ⟨base.valor + aplicarPuntosBase base.valor ⟨3000⟩⟩
  else base

def gastoElectoralEnLimiteSinIVAArt209 (gastoSinIVA limiteAutorizado : CentavosUSD) : Bool :=
  gastoSinIVA.valor ≤ limiteAutorizado.valor

-- Art. 210
def gastoDemocraciaDirectaEnLimiteArt210 (gastoCampana limiteMaxAutoridadJurisdiccion : CentavosUSD) : Bool :=
  gastoCampana.valor ≤ limiteMaxAutoridadJurisdiccion.valor

-- Art. 211.1
def reporteSistemaContableValidoArt211_1 (diasEntreReportes : Dias) (usaSistemaCNE dobleContabilidad : Bool) : Bool :=
  usaSistemaCNE && !dobleContabilidad && diasEntreReportes.valor ≤ diasReporteSistemaContableArt211_1.valor

-- Art. 213
def entregaInfoRequeridaEnPlazoArt213 (diasDesdeNotificacion : Dias) (alegaSigiloBancario : Bool) : Bool :=
  !alegaSigiloBancario && diasDesdeNotificacion.valor ≤ diasEntregaInformacionArt213.valor

-- Art. 214
def inscripcionEquipoFinancieroValidaArt214
    (esSoloConcejalOJuntaParroquial tieneRespEconomico tieneContador tieneProcuradorAlianza tieneJefeCampana : Bool) : Bool :=
  tieneRespEconomico && tieneContador && tieneProcuradorAlianza &&
  (esSoloConcejalOJuntaParroquial || tieneJefeCampana)

-- Art. 215
def aporteEspecieRegistradoArt215 (licito valoradoEpocaContratacion reportadoMonetario : Bool) : Bool :=
  licito && valoradoEpocaContratacion && reportadoMonetario

-- Art. 216
def fuenteAporteLicitaArt216 (esPersonaNaturalEcuatorianaOResidente esCuotaAfiliadoOCandidato esRentaBienesPartido : Bool) : Bool :=
  esPersonaNaturalEcuatorianaOResidente || esCuotaAfiliadoOCandidato || esRentaBienesPartido

-- Art. 217
def aporteConComprobanteValidoArt217 (tieneComprobanteSecuencialSuscrito : Bool) : Bool :=
  tieneComprobanteSecuencialSuscrito

-- Art. 218
def aporteLibreDeCompromisoIlicitoArt218 (compromisoContrarioALey : Bool) : Bool :=
  !compromisoContrarioALey

-- Art. 219
def aportePermitidoSinProhibicionArt219
    (origenIlicito contratistaObraOServicio litigioConEstado bienesPublicos cuotaObligatoriaEstatal personaJuridicaPrivada : Bool) : Bool :=
  !(origenIlicito || contratistaObraOServicio || litigioConEstado || bienesPublicos || cuotaObligatoriaEstatal || personaJuridicaPrivada)

-- Art. 220
def registroAporteNominativoValidoArt220 (nominativo transferenciaBancaria formularioSuscrito : Bool) : Bool :=
  nominativo && (transferenciaBancaria || formularioSuscrito)

-- Art. 221
def aporteEnLimitesArt221
    (esCandidato : Bool) (montoAporte limiteGastoAutorizado ingresoAnualDeclarado : CentavosUSD) : Bool :=
  let topeGasto :=
    if esCandidato then aplicarPuntosBase limiteGastoAutorizado.valor bpsLimiteAporteCandidatoArt221
    else aplicarPuntosBase limiteGastoAutorizado.valor bpsLimiteAportePersonaNaturalArt221
  let topeIngreso := aplicarPuntosBase ingresoAnualDeclarado.valor bpsLimiteIngresoAnualAportanteArt221
  montoAporte.valor ≤ topeGasto && montoAporte.valor ≤ topeIngreso

-- Art. 222
def ingresosRentasPromocionalesEnLimiteArt222 (ingresosRentas limiteGastoAutorizado : CentavosUSD) : Bool :=
  ingresosRentas.valor ≤ aplicarPuntosBase limiteGastoAutorizado.valor bpsLimiteRentasFinancierasArt222

-- Art. 223
def creditoCampanaValidoArt223 (montoCreditos limiteGastoAutorizado : CentavosUSD) (existeCondonacion : Bool) : Bool :=
  !existeCondonacion && montoCreditos.valor ≤ aplicarPuntosBase limiteGastoAutorizado.valor bpsLimiteCreditosArt223

-- Art. 223.1
def debeReintegrarFondoPromocionArt223_1 (recibioFondoPromocion segundaEleccion votosValidosCandidato votosValidosTotales : Nat) : Bool :=
  recibioFondoPromocion > 0 && segundaEleccion > 0 && votosValidosTotales > 0 &&
  votosValidosCandidato * 10000 < votosValidosTotales * bpsUmbralVotosReintegroArt223_1.valor

def montoReintegroFondoCentavosArt223_1 (montoEntregado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoEntregado.valor bpsReintegroFondoPromocionArt223_1⟩

def reintegroEnPlazoArt223_1 (diasDesdeFirmeza : Dias) : Bool :=
  diasDesdeFirmeza.valor ≤ diasReintegroFondoArt223_1.valor

-- Art. 224
def contratacionCampanaValidaArt224 (suscritaPorRespEconomico tieneRUCPrevio reportaGastosPreConvocatoria : Bool) : Bool :=
  suscritaPorRespEconomico && tieneRUCPrevio && reportaGastosPreConvocatoria

-- Art. 133: La sesión de escrutinios es pública; delegados acreditados participan únicamente con voz (sin voto).
def participacionSesionEscrutiniosArt133 (sesionPublica esDelegadoAcreditado solicitaVoto : Bool) : Bool :=
  sesionPublica && esDelegadoAcreditado && !solicitaVoto

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque02 (109 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-108", categoria := .regla_derrotable, resumen := "Prohíbe candidatura múltiple (anulación de ambas), establece irrenunciabilidad e inmunidad hasta proclamación salvo flagrancia/delitos sexuales/violencia, y fuero sin violencia intrafamiliar.", funcionesAsociadas := ["evaluarMultiplicidadCandidaturaArt108", "renunciaCandidaturaAdmisibleArt108", "evaluarFueroCandidatoArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Votación directa mediante papeletas oficiales CNE o voto electrónico con seguridades y registro de paquetes.", funcionesAsociadas := ["votacionDirectaValidaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Potestad privativa del CNE sobre diseño de papeletas, inclusión de foto en elecciones personalizadas y cadena de custodia.", funcionesAsociadas := ["papeletaOficialValidaArt110"] }
  , { unidadId := "art-111", categoria := .estandar_abierto { unidadId := "art-111", conceptoIndeterminado := "Mecanismos idóneos para sufragio de personas con discapacidad", motivoAbstencion := "Estándar abierto remitido a reglamentación técnica accesible del CNE sin umbral determinista legal.", autoridadInterprete := "Consejo Nacional Electoral (CNE)" }, resumen := "Garantía reglamentaria de mecanismos idóneos para el sufragio de personas con discapacidad.", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Reemplazo de candidatura por fallecimiento o inhabilidad comprobada antes o después de impresión de papeletas.", funcionesAsociadas := ["evaluarReemplazoCandidatoArt112"] }
  , { unidadId := "art-113", categoria := .regla_mixta, resumen := "Uso de métodos electrónicos/telemáticos, priorización en el exterior y voto anticipado por correspondencia secreto y público.", funcionesAsociadas := ["modalidadVotacionElectronicaValidaArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Instalación de JRV a las 06h30 en territorio nacional y 08h30 en el exterior.", funcionesAsociadas := ["horaInstalacionJRVEnPuntoArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Inicio recepción del voto a las 07h00 nacional y 09h00 exterior previa exhibición de urna y verificación en padrón.", funcionesAsociadas := ["horaInicioRecepcionVotoArt115", "electorHabilitadoRecepcionVotoArt115"] }
  , { unidadId := "art-116", categoria := .definicion, resumen := "Define recinto electoral como lugar donde funciona la JRV con sujeción a autoridades electorales.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Resolución inmediata de observaciones y reclamos de delegados ante la JRV con constancia en acta.", funcionesAsociadas := ["reclamoDelegadoResueltoEnJRVArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Cierre del sufragio a las 17h00 nacional y 19h00 exterior; certificado provisional a personas en fila sin votar.", funcionesAsociadas := ["sufragioEnHorarioAbiertoArt118", "efectoCierreEnFilaArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Expresión del voto en elecciones unipersonales marcando un casillero.", funcionesAsociadas := ["marcaValidaUnipersonalArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Voto en listas cerradas y bloqueadas marcando una sola casilla de lista en pluripersonales.", funcionesAsociadas := ["votoListaCerradaBloqueadaValidoArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Regla de mayoría simple cuando se elige una sola concejala o concejal.", funcionesAsociadas := ["esGanadorConcejalUninominalArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable, resumen := "Imposibilidad de sufragar fuera del padrón con certificado de presentación; prohibición de trabas adicionales al elector empadronado.", funcionesAsociadas := ["resultadoVerificacionPadronArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Prohibición de venta, distribución y consumo de alcohol el día electoral, 36 horas antes y 12 horas después.", funcionesAsociadas := ["ventaOConsumoAlcoholProhibidoArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Inicio inmediato del escrutinio en JRV primero en unipersonales y luego en pluripersonales.", funcionesAsociadas := ["ordenEscrutinioJRVValidoArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Conciliación de papeletas vs sufragantes (exclusión por sorteo de excedentes), dos escrutadores y acta por triplicado.", funcionesAsociadas := ["conciliarPapeletasYSufragantesArt125", "actaJRVCompletaArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Causales taxativas de voto nulo y definición de voto en blanco.", funcionesAsociadas := ["clasificarVotoArt126"] }
  , { unidadId := "art-127", categoria := .regla_derrotable, resumen := "Suscripción por triplicado del acta, fuerza probatoria del segundo ejemplar y difusión ininterrumpida salvo fuerza mayor.", funcionesAsociadas := ["entregaYPublicacionActaJRVArt127"] }
  , { unidadId := "art-132", categoria := .regla_mixta, resumen := "Instalación de juntas de escrutinio desde 17h00/19h00 y duración máxima de 10 días ampliable justificadamente por CNE.", funcionesAsociadas := ["escrutinioJuntaEnPlazoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Publicidad de la sesión de escrutinios con participación de delegados acreditados únicamente con voz.", funcionesAsociadas := ["participacionSesionEscrutiniosArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Examen individualizado de actas y declaratoria de actas suspensas por inconsistencia o falta de firmas conjuntas.", funcionesAsociadas := ["estadoActaExamenJuntaArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Cómputo de votos válidos por candidatura/lista, nulos y blancos tras examen de actas.", funcionesAsociadas := ["computoTotalVotosActaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Elaboración por duplicado de acta de escrutinio y acta general firmadas por presidente y secretario.", funcionesAsociadas := ["actaGeneralJuntaValidaArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "Notificación en 1 día; improcedencia de recurso en unipersonales; recurso de 3 días en pluripersonales solo por cálculo matemático.", funcionesAsociadas := ["notificacionResultadosEnPlazoArt137", "recursoAdjudicacionAdmisibleArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Verificación de urna por inconsistencia mayor al 1% (100 bps), falta de firmas de presidente y secretario o discrepancia de copia.", funcionesAsociadas := ["verificarSufragiosUrnaArt138"] }
  , { unidadId := "art-139", categoria := .regla_mixta, resumen := "Resolución de reclamos en audiencia y escrutinio con al menos dos copias de actas/resúmenes si falta el acta en paquete.", funcionesAsociadas := ["puedeEscrutarSinActaEnPaqueteArt139"] }
  , { unidadId := "art-140", categoria := .regla_mixta, resumen := "Destitución, principalización de suplentes y reorganización por suspensión injustificada mayor a 12 horas.", funcionesAsociadas := ["procedeDestitucionJuntaPorSuspensionArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Ventana temporal del escrutinio nacional CNE entre 3 y 7 días desde las elecciones.", funcionesAsociadas := ["evaluarVentanaEscrutinioNacionalArt141"] }
  , { unidadId := "art-143", categoria := .regla_derrotable, resumen := "Causales taxativas de nulidad de las votaciones en JRV.", funcionesAsociadas := ["esNulaVotacionArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad de escrutinios por falta de quórum, falta de firmas conjuntas o falsedad.", funcionesAsociadas := ["esNuloEscrutinioArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Obligación del CNE de realizar nuevo escrutinio inmediato tras declarar nulidad.", funcionesAsociadas := ["debeRealizarNuevoEscrutinioCNEArt145"] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Reglas de exclusión de nulidades formales y principio in dubio pro validez de las votaciones.", funcionesAsociadas := ["produceNulidadPorVicioFormalArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Nulidad de elecciones por nulidad o suspensión en al menos 30% de JRV afectando resultado o votos nulos superiores.", funcionesAsociadas := ["esNulaEleccionArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Repetición de elecciones anuladas dentro de hasta 10 días cuando incidan en el resultado definitivo.", funcionesAsociadas := ["repeticionEleccionesEnPlazoArt148"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Circunscripción única nacional y exterior para Presidencia y Parlamento Andino (5+5) y Latinoamericano (6+6).", funcionesAsociadas := ["totalCurulesParlamentosRegionalesArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Escala de representantes de Consejos Regionales y Distritales (15/19/21/25) y subdivisión urbana (2/3/4) con vacíos literales en 1M y 13.", funcionesAsociadas := ["escanosConsejoRegionalODistritalArt152", "subcircunscripcionesUrbanasRegionalArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Elección de gobernadores regionales por mayor número de votos en la región.", funcionesAsociadas := ["ganadorMayoriaSimpleUnipersonal"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Elección de prefectos provinciales por mayor número de votos en cada provincia.", funcionesAsociadas := ["ganadorMayoriaSimpleUnipersonal"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Elección de alcaldes metropolitanos y cantonales por mayor número de votos.", funcionesAsociadas := ["ganadorMayoriaSimpleUnipersonal"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Escala de concejales municipales (5 a 15 según población) reflejando el vacío literal en 50.000 y 50.001 habitantes.", funcionesAsociadas := ["concejalesMunicipalesArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Distribución porcentual de concejales entre circunscripciones urbanas/rurales (mín. 1) y subdivisión urbana 8–12 en 2.", funcionesAsociadas := ["escanosCircunscripcionMunicipalArt157", "subcircunscripcionesUrbanasMunicipalArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Integración de Juntas Parroquiales Rurales con 5 vocales o 7 si población supera 50.000 habitantes.", funcionesAsociadas := ["vocalesJuntaParroquialArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Adjudicación por más alta votación en circunscripciones de un solo consejero o concejal.", funcionesAsociadas := ["ganadorMayoriaSimpleUnipersonal"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Adjudicación presidencial en primera vuelta (mayoría absoluta o ≥ 40% con > 10 puntos) y segunda vuelta dentro de 45 días.", funcionesAsociadas := ["ganaEnPrimeraVueltaPresidencialArt161", "segundaVueltaEnPlazoArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Proclamación de ganador para gobernación regional por mayor número de votos.", funcionesAsociadas := ["ganadorMayoriaSimpleUnipersonal"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Binomio paritario mujer-hombre para prefectura y viceprefectura y mayoría simple en alcaldías.", funcionesAsociadas := ["binomioPrefecturaParitarioValidoArt163"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Emisión, firma y entrega de credenciales firmes como requisito habilitante para posesión.", funcionesAsociadas := ["habilitadoPosesionCredencialArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Cierre electoral sin extinguir potestad sancionadora, reemplazo previo a posesión y paridad obligatoria de vicealcaldía.", funcionesAsociadas := ["paridadVicealcaldeValidaArt167", "sancionPosteriorPosesionPermitidaArt167"] }
  , { unidadId := "art-167-1", categoria := .regla_determinista, resumen := "Orden de sucesión de asambleístas, concejales y vocales parroquiales agotados suplentes.", funcionesAsociadas := ["existeSucesorEnListaOAsambleaArt167_1"] }
  , { unidadId := "art-168", categoria := .no_operativa, resumen := "Declaración programática de organización social y participación ciudadana en el ciclo electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Exigencia de acreditación ante el CNE para participación ciudadana y observación internacional.", funcionesAsociadas := ["participacionCiudadanaAcreditadaArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Deberes de imparcialidad y prohibiciones de observadores (juicios de valor, proselitismo, militancia, ofensas, declarar triunfo).", funcionesAsociadas := ["conductaObservadorLicitaArt170"] }
  , { unidadId := "art-171", categoria := .no_operativa, resumen := "Principio general de control social, veeduría y publicidad de sesiones y actos electorales.", funcionesAsociadas := [] }
  , { unidadId := "art-172", categoria := .no_operativa, resumen := "Principio de control social de afiliados y adherentes sobre sus organizaciones políticas.", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .definicion, resumen := "Fundamento constitucional y finalidad evaluativa de la observación electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-174", categoria := .definicion, resumen := "Distinción conceptual entre observación electoral nacional e internacional.", funcionesAsociadas := [] }
  , { unidadId := "art-175", categoria := .definicion, resumen := "Definición del ámbito de procesos políticos susceptibles de observación electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-176", categoria := .definicion, resumen := "Ámbito temporal de la observación y clasificación en modalidad internacional independiente y conducida.", funcionesAsociadas := ["TipoObservacionInternacionalArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Catálogo de once facultades y garantías operativas derivadas de la acreditación como observador.", funcionesAsociadas := ["facultadObservadorAcreditadoArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Obligación de designar persona natural responsable de presentar el informe posterior de observación.", funcionesAsociadas := ["informeObservacionValidoArt178"] }
  , { unidadId := "art-179", categoria := .regla_derrotable, resumen := "Prohibición de obstaculizar a observadores acreditados por FFAA y Policía Nacional salvo contravención manifiesta.", funcionesAsociadas := ["obstaculizacionFuerzaPublicaJustificadaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Compromiso de objetividad y prohibición a observadores de incidir en electores, absolver consultas o hacer proselitismo.", funcionesAsociadas := ["actuacionObservadorEnRecintoLicitaArt180"] }
  , { unidadId := "art-181", categoria := .estandar_abierto { unidadId := "art-181", conceptoIndeterminado := "Reglamentación que garantice orden sin coartar ni limitar la observación", motivoAbstencion := "Cláusula cualitativa de proporcionalidad reglamentaria sin umbral determinista legal.", autoridadInterprete := "Consejo Nacional Electoral (CNE) y Tribunal Contencioso Electoral (TCE)" }, resumen := "Potestad reglamentaria del CNE para ordenar la observación sin restringir ni anular el derecho.", funcionesAsociadas := [] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Requisitos formales de respaldos ciudadanos (nombres, apellidos, cédula y firma o huella).", funcionesAsociadas := ["respaldoCiudadanoValidoArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Plazo de 3 días para certificación de fecha por Secretaría de Asamblea Nacional y envío a Corte Constitucional.", funcionesAsociadas := ["certificacionAsambleaEnPlazoArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Convocatoria a referéndum o consulta popular en 15 días y realización dentro de 60 días.", funcionesAsociadas := ["convocatoriaYConsultaEnPlazoArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Imputación de gastos de consultas GAD al presupuesto del GAD y de las demás consultas y revocatorias al PGE.", funcionesAsociadas := ["imputacionPresupuestariaConsultaArt185"] }
  , { unidadId := "art-186", categoria := .no_operativa, resumen := "Remisión general a derechos administrativos y recursos judiciales electorales en democracia directa.", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Iniciativa ciudadana de enmienda constitucional con al menos 8% del registro electoral sin alterar estructura ni restringir derechos.", funcionesAsociadas := ["iniciativaEnmiendaAdmisibleArt187"] }
  , { unidadId := "art-188", categoria := .regla_derrotable, resumen := "Iniciativa ciudadana de reforma parcial constitucional con al menos 1% del registro electoral nacional.", funcionesAsociadas := ["iniciativaReformaParcialAdmisibleArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Remisión en 3 días y verificación de respaldos de reforma constitucional por el CNE en término de 15 días.", funcionesAsociadas := ["tramiteVerificacionReformaEnPlazoArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Plazo de 1 año para que la Asamblea Nacional trate el proyecto ciudadano de reforma constitucional.", funcionesAsociadas := ["asambleaEnPlazoReformaArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Participación de proponentes mediante representantes en el debate legislativo.", funcionesAsociadas := ["participacionProponentesEnDebateArt191"] }
  , { unidadId := "art-192", categoria := .regla_derrotable, resumen := "Consulta popular directa tras omisión de 1 año sin requerir 8%, convocatoria en 7 días y realización en 60 días.", funcionesAsociadas := ["procedeConsultaReformaPorOmisionArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Iniciativa popular normativa con respaldo no inferior al 0.25% (25 bps) del registro de la jurisdicción.", funcionesAsociadas := ["iniciativaNormativaRespaldoSuficienteArt193"] }
  , { unidadId := "art-194", categoria := .regla_derrotable, resumen := "Plazo de 180 días para tratar iniciativa normativa, vigencia por silencio y prohibición de veto total presidencial.", funcionesAsociadas := ["evaluarIniciativaNormativaArt194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Umbrales de consulta popular (5% nacional/exterior, 10% local, 3/4 GAD) y exclusión de tributos y organización territorial.", funcionesAsociadas := ["consultaPopularCiudadanaValidaArt195", "consultaGADValidaArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Aprobación regional/DMQ por mayoría absoluta por provincia/cantón y elecciones en 45 días.", funcionesAsociadas := ["eleccionesRegionODMQEnPlazoArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Convocatoria de Asamblea Constituyente por consulta (Presidente, 2/3 Asamblea o 12% registro) en 15/60 días.", funcionesAsociadas := ["convocatoriaAsambleaConstituyenteValidaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Aprobación por mitad más uno de votos válidos y publicación en Registro Oficial dentro de 7 días.", funcionesAsociadas := ["aprobacionConsultaYPublicacionArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Ventana temporal de revocatoria del mandato (después del primer año y antes del último) y límite de un proceso por período.", funcionesAsociadas := ["revocatoriaMandatoOportunaArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Verificación de respaldos de revocatoria en 15 días y realización máxima en 60 días.", funcionesAsociadas := ["tramiteRevocatoriaEnPlazoArt200"] }
  , { unidadId := "art-201", categoria := .regla_derrotable, resumen := "Aprobación de revocatoria por mayoría absoluta de votos válidos, salvo Presidencia que exige mayoría absoluta de sufragantes.", funcionesAsociadas := ["revocatoriaAprobadaArt201"] }
  , { unidadId := "art-202-1", categoria := .regla_determinista, resumen := "Ausencia de financiamiento público en revocatoria y prohibición de uso de recursos públicos en campañas.", funcionesAsociadas := ["campanaRevocatoriaValidaArt202_1"] }
  , { unidadId := "art-204", categoria := .regla_derrotable, resumen := "Prohibición de donaciones, dádivas o regalos por sujetos políticos salvo artículos promocionales reglamentados.", funcionesAsociadas := ["entregaPromocionalLicitaArt204"] }
  , { unidadId := "art-205", categoria := .regla_derrotable, resumen := "Prohibición de publicidad electoral desde la convocatoria salvo la dispuesta por el CNE.", funcionesAsociadas := ["publicidadElectoralPermitidaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Inscripción y registro previo obligatorio en el CNE para empresas de pronósticos electorales.", funcionesAsociadas := ["pronosticoElectoralHabilitadoArt206"] }
  , { unidadId := "art-208", categoria := .regla_derrotable, resumen := "Difusión pre-campaña permitida sin contratación en prensa, radio, TV, medios digitales o vallas e imputable al gasto.", funcionesAsociadas := ["difusionPreCampanaValidaArt208"] }
  , { unidadId := "art-209", categoria := .regla_derrotable, resumen := "Fórmulas exactas de límites máximos de gasto electoral por dignidad, pisos en alcaldías/juntas, +30% Amazonía/Galápagos y exclusión de IVA.", funcionesAsociadas := ["calcularLimiteGastoBaseCentavosArt209", "calcularLimiteGastoTotalCentavosArt209", "gastoElectoralEnLimiteSinIVAArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Tope de gasto en procesos de democracia directa igual al límite de la máxima autoridad de la jurisdicción.", funcionesAsociadas := ["gastoDemocraciaDirectaEnLimiteArt210"] }
  , { unidadId := "art-211", categoria := .no_operativa, resumen := "Potestad general de control y publicación del CNE sin limitar atribuciones de SRI, CGE y TCE.", funcionesAsociadas := [] }
  , { unidadId := "art-211-1", categoria := .regla_determinista, resumen := "Registro obligatorio en Sistema Contable de Financiamiento a la Política con reportes continuos cada 15 días.", funcionesAsociadas := ["reporteSistemaContableValidoArt211_1"] }
  , { unidadId := "art-211-2", categoria := .no_operativa, resumen := "Disposición institucional de interconexión de datos financieros entre el CNE y órganos de control.", funcionesAsociadas := [] }
  , { unidadId := "art-212", categoria := .no_operativa, resumen := "Declaración de publicidad de la información sobre rendición de cuentas electorales.", funcionesAsociadas := [] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Entrega obligatoria de información financiera electoral en 8 días sin oposición de sigilo o reserva bancaria.", funcionesAsociadas := ["entregaInfoRequeridaEnPlazoArt213"] }
  , { unidadId := "art-214", categoria := .regla_derrotable, resumen := "Inscripción de responsable económico, contador, procurador común y jefe de campaña (exento en concejales y JPR).", funcionesAsociadas := ["inscripcionEquipoFinancieroValidaArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Valoración monetaria real de aportaciones lícitas en numerario o especie a la época de contratación.", funcionesAsociadas := ["aporteEspecieRegistradoArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Fuentes lícitas de aportes de campaña (afiliados/candidatos, personas naturales nacionales/residentes y rentas propias).", funcionesAsociadas := ["fuenteAporteLicitaArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Emisión obligatoria de comprobante secuencial y nulidad de aportes o donaciones sin comprobante.", funcionesAsociadas := ["aporteConComprobanteValidoArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Prohibición de contraer compromisos contrarios a la ley o servicio público como contraprestación de aportes.", funcionesAsociadas := ["aporteLibreDeCompromisoIlicitoArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Prohibición de aportes de origen ilícito, contratistas o litigantes con el Estado, bienes públicos y personas jurídicas privadas.", funcionesAsociadas := ["aportePermitidoSinProhibicionArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Carácter nominativo de las aportaciones y respaldo por transferencia bancaria o formulario suscrito.", funcionesAsociadas := ["registroAporteNominativoValidoArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Topes de aportación: 5% personas naturales, 10% candidatos sobre límite de gasto y 30% de ingresos declarados.", funcionesAsociadas := ["aporteEnLimitesArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Tope del 50% del gasto autorizado para ingresos por rentas financieras y actividades promocionales.", funcionesAsociadas := ["ingresosRentasPromocionalesEnLimiteArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Tope del 20% del límite de gasto para créditos financieros de campaña y prohibición de condonación.", funcionesAsociadas := ["creditoCampanaValidoArt223"] }
  , { unidadId := "art-223-1", categoria := .regla_determinista, resumen := "Reintegro del 50% del Fondo de Promoción Electoral si no obtiene al menos 4% de votos válidos tras segunda elección en 90 días.", funcionesAsociadas := ["debeReintegrarFondoPromocionArt223_1", "montoReintegroFondoCentavosArt223_1", "reintegroEnPlazoArt223_1"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Facultad exclusiva contractual del responsable económico, RUC previo, reporte pre-convocatoria y responsabilidad solidaria.", funcionesAsociadas := ["contratacionCampanaValidaArt224"] }
  ]

-- ============================================================================
-- 5. Teoremas universales de cobertura y propiedades jurídicas sustantivas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_democracia_b2_multiplicidad_anula_ambas_art108 :
    ∀ (n : Nat), n > 1 →
      evaluarMultiplicidadCandidaturaArt108 n = .anuladasAmbasPorMultiplicidad := by
  intro n hn
  unfold evaluarMultiplicidadCandidaturaArt108
  simp only [hn, ↓reduceIte]

theorem thm_democracia_b2_violencia_intrafamiliar_sin_fuero_art108 :
    ∀ (c g fl ds vg : Bool),
      evaluarFueroCandidatoArt108 c true g fl ds vg true =
        if g then .sinFueroPorViolenciaIntrafamiliar else .sinFueroOrdinario := by
  intro c g fl ds vg
  cases g <;> rfl

theorem thm_democracia_b2_mayoria_absoluta_gana_primera_vuelta_art161 :
    ∀ (v1 v2 vt : Nat),
      vt > 0 → v1 > vt / 2 →
      ganaEnPrimeraVueltaPresidencialArt161 v1 v2 vt = true := by
  intro v1 v2 vt hvt hmaj
  unfold ganaEnPrimeraVueltaPresidencialArt161
  have hne : (vt == 0) = false := by
    cases vt with
    | zero => omega
    | succ _ => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  have hb : decide (v1 > vt / 2) = true := decide_eq_true hmaj
  simp [hb]

theorem thm_democracia_b2_amazonia_incrementa_limite_art209 :
    ∀ (d : DignidadGastoArt209) (emp : Nat) (lg la l1 : CentavosUSD),
      (calcularLimiteGastoTotalCentavosArt209 d emp lg la l1 false).valor ≤
      (calcularLimiteGastoTotalCentavosArt209 d emp lg la l1 true).valor := by
  intro d emp lg la l1
  unfold calcularLimiteGastoTotalCentavosArt209
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.le_add_right _ _

theorem thm_democracia_b2_reintegro_50pct_monotono_art223_1 :
    ∀ (m1 m2 : CentavosUSD),
      m1.valor ≤ m2.valor →
      (montoReintegroFondoCentavosArt223_1 m1).valor ≤
      (montoReintegroFondoCentavosArt223_1 m2).valor := by
  intro m1 m2 hm
  unfold montoReintegroFondoCentavosArt223_1
  exact aplicarPuntosBase_monotono m1.valor m2.valor bpsReintegroFondoPromocionArt223_1 hm

theorem thm_democracia_b2_persona_juridica_privada_prohibida_art219 :
    ∀ (o c l b q : Bool),
      aportePermitidoSinProhibicionArt219 o c l b q true = false := by
  intro o c l b q
  simp [aportePermitidoSinProhibicionArt219]

theorem thm_democracia_b2_vicio_formal_no_anula_art146 :
    ∀ (f e i n d : Bool),
      produceNulidadPorVicioFormalArt146 f e i n d = false := by
  intro f e i n d
  cases f <;> cases e <;> cases i <;> cases n <;> cases d <;> rfl

theorem thm_democracia_b2_reforma_veto_total_prohibido_art194 :
    ∀ (dias : Dias) (enm : Bool),
      evaluarIniciativaNormativaArt194 dias true true enm true = .vetoTotalProhibido := by
  intro dias enm
  rfl

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura total
-- ============================================================================

example :
    evaluarMultiplicidadCandidaturaArt108 0 = .valida ∧
    evaluarMultiplicidadCandidaturaArt108 1 = .valida ∧
    evaluarMultiplicidadCandidaturaArt108 2 = .anuladasAmbasPorMultiplicidad ∧
    renunciaCandidaturaAdmisibleArt108 true = false ∧
    renunciaCandidaturaAdmisibleArt108 false = true ∧
    evaluarFueroCandidatoArt108 true false false false false false false = .inmunidadProcesoYDetencion ∧
    evaluarFueroCandidatoArt108 true false false true false false false = .procesablePorExcepcion ∧
    evaluarFueroCandidatoArt108 true true true false false false false = .fueroCorteNacionalOProvincial ∧
    evaluarFueroCandidatoArt108 true true true false false false true = .sinFueroPorViolenciaIntrafamiliar ∧
    votacionDirectaValidaArt109 true false true = true ∧
    votacionDirectaValidaArt109 false false true = false ∧
    papeletaOficialValidaArt110 true true true true = true ∧
    papeletaOficialValidaArt110 true true false true = false ∧
    evaluarReemplazoCandidatoArt112 true true true true = .reimprimirPapeletas ∧
    evaluarReemplazoCandidatoArt112 true true true false = .usarPapeletasImpresasParaReemplazante ∧
    evaluarReemplazoCandidatoArt112 false true true true = .improcedente ∧
    modalidadVotacionElectronicaValidaArt113 true true true true true = true ∧
    modalidadVotacionElectronicaValidaArt113 true true true false true = false ∧
    horaInstalacionJRVEnPuntoArt114 false ⟨5, 30⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 false ⟨6, 30⟩ = true ∧
    horaInstalacionJRVEnPuntoArt114 false ⟨7, 30⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 false ⟨6, 29⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 false ⟨6, 31⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 true ⟨7, 30⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 true ⟨8, 30⟩ = true ∧
    horaInstalacionJRVEnPuntoArt114 true ⟨9, 30⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 true ⟨8, 29⟩ = false ∧
    horaInstalacionJRVEnPuntoArt114 true ⟨8, 31⟩ = false := by
  decide

example :
    horaInicioRecepcionVotoArt115 false ⟨6, 0⟩ = false ∧
    horaInicioRecepcionVotoArt115 false ⟨7, 0⟩ = true ∧
    horaInicioRecepcionVotoArt115 false ⟨8, 0⟩ = false ∧
    horaInicioRecepcionVotoArt115 true ⟨8, 0⟩ = false ∧
    horaInicioRecepcionVotoArt115 true ⟨9, 0⟩ = true ∧
    horaInicioRecepcionVotoArt115 true ⟨10, 0⟩ = false ∧
    electorHabilitadoRecepcionVotoArt115 .cedulaIdentidad true true = true ∧
    electorHabilitadoRecepcionVotoArt115 .documentoConsular false true = false ∧
    reclamoDelegadoResueltoEnJRVArt117 true true = true ∧
    reclamoDelegadoResueltoEnJRVArt117 true false = false ∧
    sufragioEnHorarioAbiertoArt118 false ⟨16, 59⟩ = true ∧
    sufragioEnHorarioAbiertoArt118 false ⟨17, 0⟩ = false ∧
    sufragioEnHorarioAbiertoArt118 false ⟨17, 1⟩ = false ∧
    sufragioEnHorarioAbiertoArt118 true ⟨18, 59⟩ = true ∧
    sufragioEnHorarioAbiertoArt118 true ⟨19, 0⟩ = false ∧
    sufragioEnHorarioAbiertoArt118 true ⟨19, 1⟩ = false ∧
    efectoCierreEnFilaArt118 true = (false, true) ∧
    efectoCierreEnFilaArt118 false = (true, false) ∧
    marcaValidaUnipersonalArt119 0 = false ∧
    marcaValidaUnipersonalArt119 1 = true ∧
    marcaValidaUnipersonalArt119 2 = false ∧
    votoListaCerradaBloqueadaValidoArt120 0 false = false ∧
    votoListaCerradaBloqueadaValidoArt120 1 false = true ∧
    votoListaCerradaBloqueadaValidoArt120 2 false = false ∧
    votoListaCerradaBloqueadaValidoArt120 1 true = false ∧
    esGanadorConcejalUninominalArt121 10 9 = true ∧
    esGanadorConcejalUninominalArt121 10 10 = false ∧
    resultadoVerificacionPadronArt122 true true = (true, false) ∧
    resultadoVerificacionPadronArt122 true false = (false, true) ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨35⟩ ⟨0⟩ = true ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨36⟩ ⟨0⟩ = true ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨37⟩ ⟨0⟩ = false ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨0⟩ ⟨11⟩ = true ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨0⟩ ⟨12⟩ = true ∧
    ventaOConsumoAlcoholProhibidoArt123 false ⟨0⟩ ⟨13⟩ = false ∧
    ordenEscrutinioJRVValidoArt124 true true = true ∧
    ordenEscrutinioJRVValidoArt124 true false = false := by
  decide

example :
    conciliarPapeletasYSufragantesArt125 100 100 = .conformeSinAjuste ∧
    conciliarPapeletasYSufragantesArt125 103 100 = .excluirExcedentesPorSorteo 3 ∧
    conciliarPapeletasYSufragantesArt125 98 100 = .continuarConConstanciaFaltantes 2 ∧
    actaJRVCompletaArt125 2 true = false ∧
    actaJRVCompletaArt125 3 true = true ∧
    actaJRVCompletaArt125 4 true = false ∧
    clasificarVotoArt126 true 0 0 false false = .blanco ∧
    clasificarVotoArt126 true 1 0 false false = .valido ∧
    clasificarVotoArt126 true 2 0 false false = .nulo ∧
    clasificarVotoArt126 false 0 0 false false = .blanco ∧
    clasificarVotoArt126 false 0 1 false false = .valido ∧
    clasificarVotoArt126 false 0 2 false false = .nulo ∧
    clasificarVotoArt126 false 0 1 true false = .nulo ∧
    clasificarVotoArt126 true 1 0 false true = .nulo ∧
    entregaYPublicacionActaJRVArt127 2 true true false true = false ∧
    entregaYPublicacionActaJRVArt127 3 true true false true = true ∧
    entregaYPublicacionActaJRVArt127 4 true true false true = false ∧
    escrutinioJuntaEnPlazoArt132 false ⟨16, 0⟩ ⟨10⟩ false = false ∧
    escrutinioJuntaEnPlazoArt132 false ⟨17, 0⟩ ⟨9⟩ false = true ∧
    escrutinioJuntaEnPlazoArt132 false ⟨18, 0⟩ ⟨10⟩ false = true ∧
    escrutinioJuntaEnPlazoArt132 false ⟨17, 0⟩ ⟨11⟩ false = false ∧
    escrutinioJuntaEnPlazoArt132 true ⟨18, 0⟩ ⟨10⟩ false = false ∧
    escrutinioJuntaEnPlazoArt132 true ⟨19, 0⟩ ⟨10⟩ false = true ∧
    escrutinioJuntaEnPlazoArt132 true ⟨20, 0⟩ ⟨10⟩ false = true ∧
    estadoActaExamenJuntaArt134 false true true = .validada ∧
    estadoActaExamenJuntaArt134 false true false = .suspensaPorInconsistenciaOFirmas ∧
    computoTotalVotosActaArt135 50 3 2 = 55 ∧
    actaGeneralJuntaValidaArt136 1 true true = false ∧
    actaGeneralJuntaValidaArt136 2 true true = true ∧
    actaGeneralJuntaValidaArt136 3 true true = false := by
  decide

example :
    notificacionResultadosEnPlazoArt137 ⟨0⟩ = true ∧
    notificacionResultadosEnPlazoArt137 ⟨1⟩ = true ∧
    notificacionResultadosEnPlazoArt137 ⟨2⟩ = false ∧
    recursoAdjudicacionAdmisibleArt137 true true false ⟨2⟩ = true ∧
    recursoAdjudicacionAdmisibleArt137 true true false ⟨3⟩ = true ∧
    recursoAdjudicacionAdmisibleArt137 true true false ⟨4⟩ = false ∧
    recursoAdjudicacionAdmisibleArt137 false true false ⟨2⟩ = false ∧
    verificarSufragiosUrnaArt138 100 101 false false false = false ∧
    verificarSufragiosUrnaArt138 100 102 false false false = true ∧
    verificarSufragiosUrnaArt138 10000 10100 false false false = false ∧
    verificarSufragiosUrnaArt138 10000 10101 false false false = true ∧
    verificarSufragiosUrnaArt138 100 100 true true false = true ∧
    puedeEscrutarSinActaEnPaqueteArt139 1 = false ∧
    puedeEscrutarSinActaEnPaqueteArt139 2 = true ∧
    puedeEscrutarSinActaEnPaqueteArt139 3 = true ∧
    procedeDestitucionJuntaPorSuspensionArt140 ⟨11⟩ false = false ∧
    procedeDestitucionJuntaPorSuspensionArt140 ⟨12⟩ false = false ∧
    procedeDestitucionJuntaPorSuspensionArt140 ⟨13⟩ false = true ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨2⟩ = .antesDelMinimoTresDias ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨3⟩ = .dentroDeVentana ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨4⟩ = .dentroDeVentana ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨6⟩ = .dentroDeVentana ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨7⟩ = .dentroDeVentana ∧
    evaluarVentanaEscrutinioNacionalArt141 ⟨8⟩ = .fueraDePlazoSieteDias ∧
    esNulaVotacionArt143 false false false false false false = false ∧
    esNulaVotacionArt143 true false false false false false = true ∧
    esNuloEscrutinioArt144 false false true = true ∧
    esNuloEscrutinioArt144 false false false = false ∧
    debeRealizarNuevoEscrutinioCNEArt145 true = true ∧
    debeRealizarNuevoEscrutinioCNEArt145 false = false ∧
    produceNulidadPorVicioFormalArt146 true true true true true = false ∧
    esNulaEleccionArt147 10000 2999 0 true 10 100 = false ∧
    esNulaEleccionArt147 10000 3000 0 true 10 100 = true ∧
    esNulaEleccionArt147 10000 3001 0 true 10 100 = true ∧
    esNulaEleccionArt147 10000 0 2999 true 10 100 = false ∧
    esNulaEleccionArt147 10000 0 3000 true 10 100 = true ∧
    esNulaEleccionArt147 100 0 0 true 101 100 = true ∧
    repeticionEleccionesEnPlazoArt148 true ⟨9⟩ = true ∧
    repeticionEleccionesEnPlazoArt148 true ⟨10⟩ = true ∧
    repeticionEleccionesEnPlazoArt148 true ⟨11⟩ = false := by
  decide

example :
    totalCurulesParlamentosRegionalesArt151 true = 10 ∧
    totalCurulesParlamentosRegionalesArt151 false = 12 ∧
    escanosConsejoRegionalODistritalArt152 999999 = some 15 ∧
    escanosConsejoRegionalODistritalArt152 1000000 = none ∧
    escanosConsejoRegionalODistritalArt152 1000001 = some 19 ∧
    escanosConsejoRegionalODistritalArt152 2000000 = some 19 ∧
    escanosConsejoRegionalODistritalArt152 2000001 = some 21 ∧
    escanosConsejoRegionalODistritalArt152 3000000 = some 21 ∧
    escanosConsejoRegionalODistritalArt152 3000001 = some 25 ∧
    subcircunscripcionesUrbanasRegionalArt152 7 = some 1 ∧
    subcircunscripcionesUrbanasRegionalArt152 8 = some 2 ∧
    subcircunscripcionesUrbanasRegionalArt152 9 = some 2 ∧
    subcircunscripcionesUrbanasRegionalArt152 11 = some 2 ∧
    subcircunscripcionesUrbanasRegionalArt152 12 = some 2 ∧
    subcircunscripcionesUrbanasRegionalArt152 13 = none ∧
    subcircunscripcionesUrbanasRegionalArt152 14 = some 3 ∧
    subcircunscripcionesUrbanasRegionalArt152 17 = some 3 ∧
    subcircunscripcionesUrbanasRegionalArt152 18 = some 3 ∧
    subcircunscripcionesUrbanasRegionalArt152 19 = some 4 ∧
    ganadorMayoriaSimpleUnipersonal 100 99 = true ∧
    ganadorMayoriaSimpleUnipersonal 100 100 = false ∧
    concejalesMunicipalesArt156 49999 = some 5 ∧
    concejalesMunicipalesArt156 50000 = none ∧
    concejalesMunicipalesArt156 50001 = none ∧
    concejalesMunicipalesArt156 50002 = some 7 ∧
    concejalesMunicipalesArt156 100000 = some 7 ∧
    concejalesMunicipalesArt156 100001 = some 7 ∧
    concejalesMunicipalesArt156 100002 = some 9 ∧
    concejalesMunicipalesArt156 200000 = some 9 ∧
    concejalesMunicipalesArt156 200001 = some 9 ∧
    concejalesMunicipalesArt156 200002 = some 11 ∧
    concejalesMunicipalesArt156 300000 = some 11 ∧
    concejalesMunicipalesArt156 300001 = some 11 ∧
    concejalesMunicipalesArt156 300002 = some 13 ∧
    concejalesMunicipalesArt156 400000 = some 13 ∧
    concejalesMunicipalesArt156 400001 = some 13 ∧
    concejalesMunicipalesArt156 400002 = some 15 := by
  decide

example :
    escanosCircunscripcionMunicipalArt157 10 499 = 1 ∧
    escanosCircunscripcionMunicipalArt157 1 14999 = 1 ∧
    escanosCircunscripcionMunicipalArt157 1 15000 = 2 ∧
    escanosCircunscripcionMunicipalArt157 1 15001 = 2 ∧
    subcircunscripcionesUrbanasMunicipalArt157 7 = 1 ∧
    subcircunscripcionesUrbanasMunicipalArt157 8 = 2 ∧
    subcircunscripcionesUrbanasMunicipalArt157 9 = 2 ∧
    subcircunscripcionesUrbanasMunicipalArt157 11 = 2 ∧
    subcircunscripcionesUrbanasMunicipalArt157 12 = 2 ∧
    subcircunscripcionesUrbanasMunicipalArt157 13 = 1 ∧
    vocalesJuntaParroquialArt158 49999 = 5 ∧
    vocalesJuntaParroquialArt158 50000 = 5 ∧
    vocalesJuntaParroquialArt158 50001 = 7 ∧
    ganaEnPrimeraVueltaPresidencialArt161 5000 4500 10000 = false ∧
    ganaEnPrimeraVueltaPresidencialArt161 5001 4500 10000 = true ∧
    ganaEnPrimeraVueltaPresidencialArt161 3999 2000 10000 = false ∧
    ganaEnPrimeraVueltaPresidencialArt161 4000 2999 10000 = true ∧
    ganaEnPrimeraVueltaPresidencialArt161 4000 3000 10000 = false ∧
    ganaEnPrimeraVueltaPresidencialArt161 4001 3000 10000 = true ∧
    segundaVueltaEnPlazoArt161 ⟨44⟩ = true ∧
    segundaVueltaEnPlazoArt161 ⟨45⟩ = true ∧
    segundaVueltaEnPlazoArt161 ⟨46⟩ = false ∧
    binomioPrefecturaParitarioValidoArt163 true false = true ∧
    binomioPrefecturaParitarioValidoArt163 true true = false ∧
    habilitadoPosesionCredencialArt166 true true true true = true ∧
    habilitadoPosesionCredencialArt166 true true false true = false ∧
    paridadVicealcaldeValidaArt167 true false = true ∧
    paridadVicealcaldeValidaArt167 false false = false ∧
    sancionPosteriorPosesionPermitidaArt167 true = true ∧
    existeSucesorEnListaOAsambleaArt167_1 false false true true false = true ∧
    existeSucesorEnListaOAsambleaArt167_1 false false false true false = false ∧
    participacionCiudadanaAcreditadaArt169 true = true ∧
    participacionCiudadanaAcreditadaArt169 false = false ∧
    conductaObservadorLicitaArt170 false false false false false false = true ∧
    conductaObservadorLicitaArt170 true false false false false false = false ∧
    facultadObservadorAcreditadoArt177 true = true ∧
    facultadObservadorAcreditadoArt177 false = false ∧
    informeObservacionValidoArt178 true = true ∧
    informeObservacionValidoArt178 false = false ∧
    obstaculizacionFuerzaPublicaJustificadaArt179 true false false false = false ∧
    obstaculizacionFuerzaPublicaJustificadaArt179 true true false false = true ∧
    actuacionObservadorEnRecintoLicitaArt180 true false false false = true ∧
    actuacionObservadorEnRecintoLicitaArt180 true false true false = false := by
  decide

example :
    respaldoCiudadanoValidoArt182 true true true = true ∧
    respaldoCiudadanoValidoArt182 true false true = false ∧
    certificacionAsambleaEnPlazoArt183 ⟨2⟩ = true ∧
    certificacionAsambleaEnPlazoArt183 ⟨3⟩ = true ∧
    certificacionAsambleaEnPlazoArt183 ⟨4⟩ = false ∧
    convocatoriaYConsultaEnPlazoArt184 ⟨14⟩ ⟨60⟩ = true ∧
    convocatoriaYConsultaEnPlazoArt184 ⟨15⟩ ⟨60⟩ = true ∧
    convocatoriaYConsultaEnPlazoArt184 ⟨16⟩ ⟨60⟩ = false ∧
    convocatoriaYConsultaEnPlazoArt184 ⟨15⟩ ⟨59⟩ = true ∧
    convocatoriaYConsultaEnPlazoArt184 ⟨15⟩ ⟨61⟩ = false ∧
    imputacionPresupuestariaConsultaArt185 true = .presupuestoGAD ∧
    imputacionPresupuestariaConsultaArt185 false = .presupuestoGeneralEstado ∧
    iniciativaEnmiendaAdmisibleArt187 799 10000 false false false = false ∧
    iniciativaEnmiendaAdmisibleArt187 800 10000 false false false = true ∧
    iniciativaEnmiendaAdmisibleArt187 801 10000 false false false = true ∧
    iniciativaReformaParcialAdmisibleArt188 99 10000 false false = false ∧
    iniciativaReformaParcialAdmisibleArt188 100 10000 false false = true ∧
    iniciativaReformaParcialAdmisibleArt188 101 10000 false false = true ∧
    tramiteVerificacionReformaEnPlazoArt189 ⟨2⟩ ⟨15⟩ = true ∧
    tramiteVerificacionReformaEnPlazoArt189 ⟨3⟩ ⟨15⟩ = true ∧
    tramiteVerificacionReformaEnPlazoArt189 ⟨4⟩ ⟨15⟩ = false ∧
    tramiteVerificacionReformaEnPlazoArt189 ⟨3⟩ ⟨14⟩ = true ∧
    tramiteVerificacionReformaEnPlazoArt189 ⟨3⟩ ⟨16⟩ = false ∧
    asambleaEnPlazoReformaArt190 ⟨0⟩ = true ∧
    asambleaEnPlazoReformaArt190 ⟨1⟩ = true ∧
    asambleaEnPlazoReformaArt190 ⟨2⟩ = false ∧
    participacionProponentesEnDebateArt191 true = true ∧
    participacionProponentesEnDebateArt191 false = false ∧
    procedeConsultaReformaPorOmisionArt192 false true false ⟨6⟩ ⟨60⟩ = true ∧
    procedeConsultaReformaPorOmisionArt192 false true false ⟨7⟩ ⟨60⟩ = true ∧
    procedeConsultaReformaPorOmisionArt192 false true false ⟨8⟩ ⟨60⟩ = false ∧
    procedeConsultaReformaPorOmisionArt192 false true false ⟨7⟩ ⟨59⟩ = true ∧
    procedeConsultaReformaPorOmisionArt192 false true false ⟨7⟩ ⟨61⟩ = false := by
  decide

example :
    iniciativaNormativaRespaldoSuficienteArt193 24 10000 = false ∧
    iniciativaNormativaRespaldoSuficienteArt193 25 10000 = true ∧
    iniciativaNormativaRespaldoSuficienteArt193 26 10000 = true ∧
    evaluarIniciativaNormativaArt194 ⟨179⟩ false false false false = .enTramiteLegislativo ∧
    evaluarIniciativaNormativaArt194 ⟨180⟩ false false false false = .enTramiteLegislativo ∧
    evaluarIniciativaNormativaArt194 ⟨181⟩ false false false false = .vigentePorSilencioLegislativo ∧
    evaluarIniciativaNormativaArt194 ⟨100⟩ true true true false = .enmendadaParcialmente ∧
    evaluarIniciativaNormativaArt194 ⟨100⟩ true true false true = .vetoTotalProhibido ∧
    consultaPopularCiudadanaValidaArt195 .nacional 499 10000 false true = false ∧
    consultaPopularCiudadanaValidaArt195 .nacional 500 10000 false true = true ∧
    consultaPopularCiudadanaValidaArt195 .nacional 501 10000 false true = true ∧
    consultaPopularCiudadanaValidaArt195 .local 999 10000 false true = false ∧
    consultaPopularCiudadanaValidaArt195 .local 1000 10000 false true = true ∧
    consultaPopularCiudadanaValidaArt195 .local 1001 10000 false true = true ∧
    consultaPopularCiudadanaValidaArt195 .exterior 499 10000 false true = false ∧
    consultaPopularCiudadanaValidaArt195 .exterior 500 10000 false true = true ∧
    consultaGADValidaArt195 2 4 false = false ∧
    consultaGADValidaArt195 3 4 false = true ∧
    consultaGADValidaArt195 4 4 false = true ∧
    eleccionesRegionODMQEnPlazoArt196 1 0 0 ⟨44⟩ = true ∧
    eleccionesRegionODMQEnPlazoArt196 1 0 0 ⟨45⟩ = true ∧
    eleccionesRegionODMQEnPlazoArt196 1 0 0 ⟨46⟩ = false ∧
    eleccionesRegionODMQEnPlazoArt196 1 1 1 ⟨45⟩ = false ∧
    eleccionesRegionODMQEnPlazoArt196 1 1 2 ⟨45⟩ = true ∧
    convocatoriaAsambleaConstituyenteValidaArt197 false 1 3 0 10000 ⟨15⟩ ⟨60⟩ = false ∧
    convocatoriaAsambleaConstituyenteValidaArt197 false 2 3 0 10000 ⟨15⟩ ⟨60⟩ = true ∧
    convocatoriaAsambleaConstituyenteValidaArt197 false 0 3 1199 10000 ⟨15⟩ ⟨60⟩ = false ∧
    convocatoriaAsambleaConstituyenteValidaArt197 false 0 3 1200 10000 ⟨15⟩ ⟨60⟩ = true ∧
    convocatoriaAsambleaConstituyenteValidaArt197 false 0 3 1201 10000 ⟨15⟩ ⟨60⟩ = true ∧
    aprobacionConsultaYPublicacionArt198 50 100 ⟨7⟩ = false ∧
    aprobacionConsultaYPublicacionArt198 51 100 ⟨6⟩ = true ∧
    aprobacionConsultaYPublicacionArt198 51 100 ⟨7⟩ = true ∧
    aprobacionConsultaYPublicacionArt198 51 100 ⟨8⟩ = false ∧
    revocatoriaMandatoOportunaArt199 11 48 0 = false ∧
    revocatoriaMandatoOportunaArt199 12 48 0 = true ∧
    revocatoriaMandatoOportunaArt199 13 48 0 = true ∧
    revocatoriaMandatoOportunaArt199 35 48 0 = true ∧
    revocatoriaMandatoOportunaArt199 36 48 0 = false ∧
    revocatoriaMandatoOportunaArt199 24 48 1 = false := by
  decide

example :
    tramiteRevocatoriaEnPlazoArt200 true true ⟨14⟩ ⟨60⟩ = true ∧
    tramiteRevocatoriaEnPlazoArt200 true true ⟨15⟩ ⟨60⟩ = true ∧
    tramiteRevocatoriaEnPlazoArt200 true true ⟨16⟩ ⟨60⟩ = false ∧
    tramiteRevocatoriaEnPlazoArt200 true true ⟨15⟩ ⟨59⟩ = true ∧
    tramiteRevocatoriaEnPlazoArt200 true true ⟨15⟩ ⟨61⟩ = false ∧
    revocatoriaAprobadaArt201 false 50 100 120 = false ∧
    revocatoriaAprobadaArt201 false 51 100 120 = true ∧
    revocatoriaAprobadaArt201 true 60 100 120 = false ∧
    revocatoriaAprobadaArt201 true 61 100 120 = true ∧
    campanaRevocatoriaValidaArt202_1 false false = true ∧
    campanaRevocatoriaValidaArt202_1 true false = false ∧
    entregaPromocionalLicitaArt204 true true = true ∧
    entregaPromocionalLicitaArt204 true false = false ∧
    publicidadElectoralPermitidaArt205 true true = true ∧
    publicidadElectoralPermitidaArt205 true false = false ∧
    pronosticoElectoralHabilitadoArt206 true = true ∧
    pronosticoElectoralHabilitadoArt206 false = false ∧
    difusionPreCampanaValidaArt208 false true = true ∧
    difusionPreCampanaValidaArt208 true true = false ∧
    calcularLimiteGastoTotalCentavosArt209 .binomioPresidencialPrimeraVuelta 1000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨40000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .binomioPresidencialSegundaVuelta 0 ⟨0⟩ ⟨0⟩ ⟨100000⟩ false = ⟨40000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .parlamentoAndino 1000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨1000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .asambleistaOProvincialORegional 1000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨3000000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .asambleistaOProvincialORegional 200000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨6000000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .asambleistaExterior 1000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨60000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 10000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨500000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 14999 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨599960⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 15000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨2000000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 15001 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨2000000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 34999 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨2000000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 35000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨1400000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .alcalde 35001 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨1400040⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .consejeroRegional 0 ⟨100000⟩ ⟨0⟩ ⟨0⟩ false = ⟨60000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .concejal 0 ⟨0⟩ ⟨100000⟩ ⟨0⟩ false = ⟨60000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .vocalJuntaParroquial 1000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨400000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .vocalJuntaParroquial 10000 ⟨0⟩ ⟨0⟩ ⟨0⟩ false = ⟨600000⟩ ∧
    calcularLimiteGastoTotalCentavosArt209 .parlamentoAndino 10000 ⟨0⟩ ⟨0⟩ ⟨0⟩ true = ⟨13000⟩ ∧
    gastoElectoralEnLimiteSinIVAArt209 ⟨100⟩ ⟨100⟩ = true ∧
    gastoElectoralEnLimiteSinIVAArt209 ⟨101⟩ ⟨100⟩ = false ∧
    gastoDemocraciaDirectaEnLimiteArt210 ⟨100⟩ ⟨100⟩ = true ∧
    gastoDemocraciaDirectaEnLimiteArt210 ⟨101⟩ ⟨100⟩ = false := by
  decide

example :
    reporteSistemaContableValidoArt211_1 ⟨14⟩ true false = true ∧
    reporteSistemaContableValidoArt211_1 ⟨15⟩ true false = true ∧
    reporteSistemaContableValidoArt211_1 ⟨16⟩ true false = false ∧
    entregaInfoRequeridaEnPlazoArt213 ⟨7⟩ false = true ∧
    entregaInfoRequeridaEnPlazoArt213 ⟨8⟩ false = true ∧
    entregaInfoRequeridaEnPlazoArt213 ⟨9⟩ false = false ∧
    inscripcionEquipoFinancieroValidaArt214 true true true true false = true ∧
    inscripcionEquipoFinancieroValidaArt214 false true true true false = false ∧
    aporteEspecieRegistradoArt215 true true true = true ∧
    aporteEspecieRegistradoArt215 true false true = false ∧
    fuenteAporteLicitaArt216 true false false = true ∧
    fuenteAporteLicitaArt216 false false false = false ∧
    aporteConComprobanteValidoArt217 true = true ∧
    aporteConComprobanteValidoArt217 false = false ∧
    aporteLibreDeCompromisoIlicitoArt218 false = true ∧
    aporteLibreDeCompromisoIlicitoArt218 true = false ∧
    aportePermitidoSinProhibicionArt219 false false false false false false = true ∧
    aportePermitidoSinProhibicionArt219 true false false false false false = false ∧
    registroAporteNominativoValidoArt220 true true false = true ∧
    registroAporteNominativoValidoArt220 true false false = false ∧
    aporteEnLimitesArt221 false ⟨500⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    aporteEnLimitesArt221 false ⟨501⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    aporteEnLimitesArt221 true ⟨1000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    aporteEnLimitesArt221 true ⟨1001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    aporteEnLimitesArt221 true ⟨3000⟩ ⟨100000⟩ ⟨10000⟩ = true ∧
    aporteEnLimitesArt221 true ⟨3001⟩ ⟨100000⟩ ⟨10000⟩ = false ∧
    ingresosRentasPromocionalesEnLimiteArt222 ⟨5000⟩ ⟨10000⟩ = true ∧
    ingresosRentasPromocionalesEnLimiteArt222 ⟨5001⟩ ⟨10000⟩ = false ∧
    creditoCampanaValidoArt223 ⟨2000⟩ ⟨10000⟩ false = true ∧
    creditoCampanaValidoArt223 ⟨2001⟩ ⟨10000⟩ false = false ∧
    debeReintegrarFondoPromocionArt223_1 1 1 399 10000 = true ∧
    debeReintegrarFondoPromocionArt223_1 1 1 400 10000 = false ∧
    debeReintegrarFondoPromocionArt223_1 1 1 401 10000 = false ∧
    montoReintegroFondoCentavosArt223_1 ⟨10000⟩ = ⟨5000⟩ ∧
    reintegroEnPlazoArt223_1 ⟨89⟩ = true ∧
    reintegroEnPlazoArt223_1 ⟨90⟩ = true ∧
    reintegroEnPlazoArt223_1 ⟨91⟩ = false ∧
    contratacionCampanaValidaArt224 true true true = true ∧
    contratacionCampanaValidaArt224 true false true = false ∧
    participacionSesionEscrutiniosArt133 true true false = true ∧
    participacionSesionEscrutiniosArt133 true true true = false ∧
    participacionSesionEscrutiniosArt133 true false false = false := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02
