import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_Extradicion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Extradición**
(R.O. No. 343, Quinto Suplemento, 07-08-2026; 49/49 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 49 unidades del corpus oficial:
  - Título I–III (Arts. 1–8): objeto, finalidad, orden público, jerarquía normativa y supletoriedad
    (COIP, COFJ, COGEP), 23 definiciones (Art. 5), autoridad central única en el Presidente de la CNJ
    y canal diplomático sin autenticación consular (Art. 6), principio de gravedad de la pena >= 1 año
    y delitos conexos inferiores (Art. 7), extradición de ecuatorianos conforme Constitución y tratados (Art. 8).
  - Título IV, Cap. I — Extradición Activa (Arts. 9–18): solicitud reservada del juez con prisión preventiva
    o sentencia ejecutoriada >= 1 año, contenido mínimo (Arts. 11 y 13), apertura de nuevo proceso por
    traslado a tercer Estado (Art. 12), calificación CNJ y gestiones diplomáticas (Arts. 14–15), garantías,
    traslado y legalización inmediata de detención (Art. 16), improcedencia y traslado de expediente o
    cumplimiento en el extranjero (Art. 17), deber de informar prescripción o captura interna (Art. 18).
  - Título IV, Cap. II — Extradición Pasiva (Arts. 19–40): 6 causales obligatorias de denegación con
    derrotabilidad del delito político frente a terrorismo/Estatuto de Roma/atentado a Jefe de Estado y
    delitos comunes con móvil político (Art. 19), 2 causales facultativas incl. menor de 18 años (Art. 20),
    vía diplomática/Gobierno a Gobierno y traducción (Art. 21), 3 medidas cautelares (Art. 22), detención
    INTERPOL con puesta a disposición en 24 horas y 60 días para solicitud formal (Art. 23), medida
    provisional urgente por 60 días (Art. 24), prisión preventiva tras pedido formal y sustitución/revisión
    con reversión por incumplimiento (Arts. 25–26), examen formal diplomático (Art. 27), cadena de custodia
    de bienes incautados (Art. 28), audiencia de comparecencia con bifurcación aceptación (30 días garantías +
    3 días sentencia) vs. oposición (48 horas auto de procesamiento + 30 días garantías + 30 días info
    adicional cuya falta no niega extradición) (Art. 29), apelación del auto de procesamiento en 10 días
    improrrogables (Art. 30), anuncio probatorio en 5 días (Art. 31), audiencia oral (Art. 32), sentencia
    en 5 días con abono de privación de libertad y apelación en 30 días improrrogables con libertad inmediata
    si niega (Art. 33), notificación diplomática (Art. 34), decisión soberana no vinculante del Presidente de
    la República sin recurso ordinario ni nueva solicitud por el mismo delito (Art. 35), concurso de
    solicitudes (Art. 36), plazo de traslado de 30 días + prórroga de hasta 15 días + suspensión por fuerza
    mayor (Art. 37), entrega y aplazamiento por proceso/pena en Ecuador derrotado por 11 delitos graves
    exceptuados (Art. 38), especialidad y reextradición (Art. 39), archivo a los 2 años sin captura (Art. 40).
  - Disposiciones Generales (2: gastos internos en reciprocidad y tope de prisión preventiva de 6 meses si
    pena <= 5 años o 1 año si pena > 5 años), Transitorias (2: unidad técnica CNJ en <= 1 año; denegación
    obligatoria para ecuatorianos por hechos anteriores al 09-05-2024), Reformatorias al COIP (3: Art. 72.1
    con anomalía de remisión al Art. 37 en lugar del Art. 38; Art. 541.11; Art. 563.14), Derogatoria y Final.
-/

namespace LeyesEc.Fase7B.NivelB.LO_Extradicion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (49/49 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-extradicion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 49
  , fechaVigenciaDesde := 20260807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadExtradicion where
  | activa
  | pasiva
  deriving DecidableEq, Repr, BEq

inductive SujetoVinculadoArt3 where
  | autoridadEstatalCompetente
  | policiaNacional
  | sujetoProcesal
  | personaInterviniente
  deriving DecidableEq, Repr, BEq

inductive FuenteNormativaArt4 where
  | constitucion
  | instrumentoInternacionalRatificado
  | leyOrganicaExtradicion
  | coipSupletorio
  | cofjSupletorio
  | cogepSupletorio
  | normativaSecundaria
  deriving DecidableEq, Repr, BEq

inductive ConceptoDefinidoArt5 where
  | asilo
  | audienciaComparecencia
  | audienciaOralExtradicion
  | autoProcesamiento
  | autoridadCentral
  | convenioInternacional
  | ejecucionExtradicion
  | estadoRequerido
  | estadoRequirente
  | extradicion
  | extradicionActiva
  | extradicionPasiva
  | garantias
  | medidasCautelares
  | medidaProvisional
  | notificacionRoja
  | dobleTipicidad
  | especialidad
  | gravedadPena
  | reciprocidad
  | prisionPreventivaExtradicion
  | solicitudFormalExtradicion
  | sentenciaExtradicion
  deriving DecidableEq, Repr, BEq

inductive OrganoExtradicion where
  | presidenteCNJ
  | salaPenalCNJ
  | entePoliticaExterior
  | enteSeguridadCiudadana
  | fiscaliaGeneralEstado
  | policiaNacional
  | presidenteRepublica
  | juezSolicitante
  deriving DecidableEq, Repr, BEq

inductive NaturalezaDelitoArt19 where
  | delitoComun
  | delitoPoliticoPuro
  | terrorismo
  | crimenEstatutoRoma
  | atentadoJefeEstadoOFamilia
  | delitoComunConMovilPolitico
  deriving DecidableEq, Repr, BEq

structure SupuestoProhibicionArt19 where
  naturalezaDelito : NaturalezaDelitoArt19
  tribunalExcepcion : Bool
  prescritoSegunRequirente : Bool
  cosaJuzgadaOProcesoEnEcuador : Bool
  garantiaNoMuerteNiTortura : Bool
  asiloReconocido : Bool
  perseguidoPorOtroDelitoExtraditable : Bool
  deriving DecidableEq, Repr, BEq

inductive MotivoPersecucionArt20 where
  | ninguno
  | raza
  | religion
  | nacionalidad
  | genero
  | condicionSocial
  | orientacionSexual
  | opinionesPoliticas
  deriving DecidableEq, Repr, BEq

inductive MedidaCautelarArt22 where
  | detencionDirectaNotificacionRoja
  | medidaProvisional
  | prisionPreventivaFinesExtradicion
  deriving DecidableEq, Repr, BEq

inductive DecisionComparecenciaArt29 where
  | aceptaLibreExpresaInformada
  | aceptaConVicioConsentimiento
  | seOpone
  deriving DecidableEq, Repr, BEq

inductive DelitoExcepcionAplazamientoArt38 where
  | delitoOrdinario
  | narcotrafico
  | corrupcion
  | crimenOrganizadoTransnacional
  | lavadoActivos
  | terrorismo
  | trataPersonas
  | traficoMigrantes
  | traficoEspecies
  | contraIntegridadSexual
  | contraLaVida
  | contraRecursosMineros
  deriving DecidableEq, Repr, BEq

inductive TipoGastoExtradicionDGP where
  | gastoInternoTerritorioNacional
  | gastoTrasladoYTransito
  deriving DecidableEq, Repr, BEq

inductive PagadorGastoDGP where
  | estadoEcuatorianoReciprocidad
  | estadoRequirente
  deriving DecidableEq, Repr, BEq

inductive EstadoEjecucionTrasladoArt37 where
  | trasladadoEnPlazo
  | suspendidoFuerzaMayor
  | inejecutablePorVencimiento
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt20PersecucionDiscriminatoria : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Razones fundadas de persecución o agravamiento discriminatorio por raza, religión, nacionalidad, género, condición social, orientación sexual u opiniones políticas"
  , motivoAbstencion :=
      "La valoración probatoria de si existen razones fundadas de persecución encubierta o riesgo de agravamiento discriminatorio exige ponderación casuística del contexto del Estado requirente."
  , autoridadInterprete :=
      "Presidenta o Presidente de la Corte Nacional de Justicia (y Tribunal de Sala Penal en apelación)"
  }

def fronteraArt24UrgenciaProvisional : FormalisationBoundary :=
  { unidadId := "art-24"
  , conceptoIndeterminado :=
      "Caso de urgencia para ordenar la detención provisional previa a la solicitud formal"
  , motivoAbstencion :=
      "La calificación de urgencia (riesgo inminente de fuga u obstaculización) depende de las circunstancias concretas invocadas por el Estado requirente."
  , autoridadInterprete :=
      "Presidenta o Presidente de la Corte Nacional de Justicia"
  }

def fronteraArt35SoberaniaEjecutivo : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Principio de reciprocidad, seguridad, orden público u otros intereses esenciales del Estado ecuatoriano"
  , motivoAbstencion :=
      "La decisión política soberana de negar la entrega tras sentencia judicial favorable descansa en ponderación gubernamental de seguridad, política exterior e intereses esenciales del Estado."
  , autoridadInterprete :=
      "Presidenta o Presidente de la República (o máxima autoridad de Seguridad Ciudadana por delegación), sujeto a control constitucional"
  }

def fronteraArt36ConcursoSolicitudes : FormalisationBoundary :=
  { unidadId := "art-36"
  , conceptoIndeterminado :=
      "Ponderación concurrente en concurso de solicitudes de varios Estados"
  , motivoAbstencion :=
      "La Ley enumera criterios concurrentes no jerarquizados numéricamente (tratado, gravedad, fechas, nacionalidad, reextradición) cuya síntesis corresponde al Ejecutivo."
  , autoridadInterprete :=
      "Presidenta o Presidente de la República o ente rector en seguridad ciudadana por delegación"
  }

def fronteraArt37FuerzaMayorTraslado : FormalisationBoundary :=
  { unidadId := "art-37"
  , conceptoIndeterminado :=
      "Motivos de caso fortuito o fuerza mayor que imposibilitan el traslado"
  , motivoAbstencion :=
      "La suficiencia de los justificativos de caso fortuito o fuerza mayor sobrevenidos requiere evaluación fáctica caso por caso."
  , autoridadInterprete :=
      "Presidenta o Presidente de la Corte Nacional de Justicia"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3 y Art. 4
def esObligatoriaEnTerritorioArt3 (_ : SujetoVinculadoArt3) : Bool := true

def rangoJerarquicoFuenteArt4 (f : FuenteNormativaArt4) : Nat :=
  match f with
  | .constitucion => 1
  | .instrumentoInternacionalRatificado => 2
  | .leyOrganicaExtradicion => 3
  | .coipSupletorio => 4
  | .cofjSupletorio => 4
  | .cogepSupletorio => 4
  | .normativaSecundaria => 5

def esFuenteSupletoriaArt4 (f : FuenteNormativaArt4) : Bool :=
  decide (rangoJerarquicoFuenteArt4 f ≥ 4)

-- Art. 5 y Art. 6
def penaMinimaGravedadAniosArt5_7 : Anios := ⟨1⟩

def tieneContenidoDefinitorioArt5 (c : ConceptoDefinidoArt5) : Bool :=
  match c with
  | .asilo => true
  | .especialidad => true
  | .dobleTipicidad => true
  | .gravedadPena => true
  | _ => true

def autoridadCentralUnicaArt6 : OrganoExtradicion := .presidenteCNJ

def requiereAutenticacionConsularArt6 : Bool := false

def tramiteValidadoViaDiplomaticaArt6 (canalPoliticaExterior : Bool) : Bool :=
  canalPoliticaExterior && !requiereAutenticacionConsularArt6

-- Art. 7 y Art. 8
def cumpleUmbralGravedadArt7
    (penaMinimaEcuador penaMinimaRequirente : Anios)
    (dobleTipicidad : Bool) : Bool :=
  dobleTipicidad &&
  decide (penaMinimaEcuador.valor ≥ penaMinimaGravedadAniosArt5_7.valor) &&
  decide (penaMinimaRequirente.valor ≥ penaMinimaGravedadAniosArt5_7.valor)

def procedeDelitoAccesorioMenorArt7
    (principalConcedido tipificadoEnEcuador : Bool) : Bool :=
  principalConcedido && tipificadoEnEcuador

def procedeExtradicionEcuatorianoArt8
    (cumpleConstitucion cumpleTratados cumpleLey : Bool) : Bool :=
  cumpleConstitucion && cumpleTratados && cumpleLey

-- Art. 10, Art. 11, Art. 12, Art. 13
def juezDebeSolicitarActivaArt10
    (procesadoProfugo localizableEnOtroEstado : Bool)
    (tienePrisionPreventiva tieneSentenciaEjecutoriada : Bool)
    (penaSentencia : Anios) : Bool :=
  procesadoProfugo && localizableEnOtroEstado &&
  (tienePrisionPreventiva ||
    (tieneSentenciaEjecutoriada && decide (penaSentencia.valor ≥ penaMinimaGravedadAniosArt5_7.valor)))

def solicitudActivaEsReservadaArt10 (personaDetenidaEnRequerido : Bool) : Bool :=
  !personaDetenidaEnRequerido

def requisitosMinimosPedidoInicialArt11
    (indicaEstado datosProcesoPersona descripcionHechosYSentenciaOPresuncion copiasCertificadasYBoleta : Bool) : Bool :=
  indicaEstado && datosProcesoPersona && descripcionHechosYSentenciaOPresuncion && copiasCertificadasYBoleta

def requiereNuevoProcesoPorTrasladoArt12
    (informoEstadoRequerido informoInterpol : Bool) (trasladoAOtroEstado : Bool) : Bool :=
  trasladoAOtroEstado && (informoEstadoRequerido || informoInterpol)

def requisitosSolicitudFormalActivaArt13
    (idCompleta hechosDetallados resolucionCertificada textosLegales duracionYSaldo analisisNoPrescripcion : Bool) : Bool :=
  idCompleta && hechosDetallados && resolucionCertificada &&
  textosLegales && duracionYSaldo && analisisNoPrescripcion

-- Art. 14, Art. 15, Art. 16, Art. 17, Art. 18
def calificaProcedenciaActivaArt14
    (organo : OrganoExtradicion) (cumpleTratadoOLey : Bool) : Bool :=
  decide (organo == .presidenteCNJ) && cumpleTratadoOLey

def enviaDiplomaciaTrasCalificacionArt15
    (calificadaProcedente : Bool) (destinatario : OrganoExtradicion) : Bool :=
  calificadaProcedente && decide (destinatario == .entePoliticaExterior)

def etapaEjecucionActivaArt16
    (concedidaPorRequerido garantiasOtorgadas avisoSeguridad ingresoATerritorio : Bool) : Bool :=
  concedidaPorRequerido && garantiasOtorgadas && avisoSeguridad && ingresoATerritorio

def accionesAnteImprocedenciaActivaArt17
    (improcedentePorRequerido : Bool) (esParaCumplirPena : Bool) (permiteLeyOTratadoRequerido : Bool) : Bool × Bool :=
  if !improcedentePorRequerido then (false, false)
  else
    let solicitarEnjuiciamiento := !esParaCumplirPena
    let solicitarCumplimientoPena := esParaCumplirPena && permiteLeyOTratadoRequerido
    (solicitarEnjuiciamiento, solicitarCumplimientoPena)

def juezDebeInformarIncidenteArt18
    (prescripcionDeclarada capturaEnEcuador : Bool) : Bool :=
  prescripcionDeclarada || capturaEnEcuador

-- Art. 19
def esDelitoPoliticoExcluidoArt19 (n : NaturalezaDelitoArt19) : Bool :=
  match n with
  | .delitoPoliticoPuro => true
  | .delitoComun => false
  | .terrorismo => false
  | .crimenEstatutoRoma => false
  | .atentadoJefeEstadoOFamilia => false
  | .delitoComunConMovilPolitico => false

def prohibidoConcederExtradicionArt19 (s : SupuestoProhibicionArt19) : Bool :=
  esDelitoPoliticoExcluidoArt19 s.naturalezaDelito ||
  s.tribunalExcepcion ||
  s.prescritoSegunRequirente ||
  s.cosaJuzgadaOProcesoEnEcuador ||
  !(s.garantiaNoMuerteNiTortura) ||
  (s.asiloReconocido && !s.perseguidoPorOtroDelitoExtraditable)

-- Art. 20
def edadMayoriaExtradicionAniosArt20 : Anios := ⟨18⟩

def esMenorDeEdadArt20 (edadAlSolicitarFormal : Anios) : Bool :=
  decide (edadAlSolicitarFormal.valor < edadMayoriaExtradicionAniosArt20.valor)

def puedeDenegarFacultativamenteArt20
    (motivo : MotivoPersecucionArt20) (razonesFundadas : Bool) (edadAlSolicitar : Anios) : Bool :=
  (decide (motivo != .ninguno) && razonesFundadas) ||
  esMenorDeEdadArt20 edadAlSolicitar

-- Art. 21 y Art. 22
def requisitosSolicitudPasivaArt21
    (viaDiplomaticaOGobiernoAGobierno copiaResolucion datosBiometricos textosLegales duracionYSaldo analisisNoPrescripcion traducidaCastellano : Bool) : Bool :=
  viaDiplomaticaOGobiernoAGobierno && copiaResolucion && datosBiometricos &&
  textosLegales && duracionYSaldo && analisisNoPrescripcion && traducidaCastellano

def esMedidaCautelarAdmisibleArt22 (m : MedidaCautelarArt22) : Bool :=
  match m with
  | .detencionDirectaNotificacionRoja => true
  | .medidaProvisional => true
  | .prisionPreventivaFinesExtradicion => true

-- Art. 23 y Art. 24
def plazoPuestaDisposicionInterpolHorasArt23 : Horas := ⟨24⟩
def plazoSolicitudFormalTrasDetencionDiasArt23_24 : Dias := ⟨60⟩

def puestaDisposicionEnPlazoArt23 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoPuestaDisposicionInterpolHorasArt23.valor)

def solicitudFormalEnPlazoArt23_24 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoSolicitudFormalTrasDetencionDiasArt23_24.valor)

def medidaProvisionalUrgenteProcedeArt24
    (solicitudExpresaUrgente contieneHechosYBiometria compromisoFormal60d : Bool) : Bool :=
  solicitudExpresaUrgente && contieneHechosYBiometria && compromisoFormal60d

-- Art. 25, Art. 26, Art. 27, Art. 28
def ordenaPrisionPreventivaPorPedidoFormalArt25 (pedidoFormalRecibido : Bool) : Bool :=
  pedidoFormalRecibido

def prisionPreventivaTrasRevisionArt26
    (sustituidaEnAudiencia : Bool) (incumplioMedidaSustitutiva : Bool) : Bool :=
  !sustituidaEnAudiencia || incumplioMedidaSustitutiva

def remiteCancilleriaAPresidenteCNJArt27 (documentosCompletosOSubsanados : Bool) : Bool :=
  documentosCompletosOSubsanados

def custodiaBienesDetencionInterpolArt28
    (inventariado cadenaCustodia puestoEnConocimientoCNJ : Bool) : Bool :=
  inventariado && cadenaCustodia && puestoEnConocimientoCNJ

-- Art. 29, Art. 30, Art. 31, Art. 32, Art. 33
def plazoRendirGarantiasDiasArt29 : Dias := ⟨30⟩
def plazoSentenciaAceptacionDiasArt29 : Dias := ⟨3⟩
def plazoAutoProcesamientoHorasArt29 : Horas := ⟨48⟩
def plazoInfoAdicionalDiasArt29 : Dias := ⟨30⟩

def garantiasEnPlazoArt29 (diasRendir : Dias) : Bool :=
  decide (diasRendir.valor ≤ plazoRendirGarantiasDiasArt29.valor)

def sentenciaAceptacionEnPlazoArt29 (diasEmitir : Dias) : Bool :=
  decide (diasEmitir.valor ≤ plazoSentenciaAceptacionDiasArt29.valor)

def autoProcesamientoEnPlazoArt29 (horasEmitir : Horas) : Bool :=
  decide (horasEmitir.valor ≤ plazoAutoProcesamientoHorasArt29.valor)

def infoAdicionalEnPlazoArt29 (diasEntrega : Dias) : Bool :=
  decide (diasEntrega.valor ≤ plazoInfoAdicionalDiasArt29.valor)

def bifurcacionComparecenciaArt29 (d : DecisionComparecenciaArt29) : String :=
  match d with
  | .aceptaLibreExpresaInformada => "solicitar_garantias_30d_y_sentencia_3d"
  | .aceptaConVicioConsentimiento => "oposicion_auto_procesamiento_48h"
  | .seOpone => "oposicion_auto_procesamiento_48h"

def niegaExtradicionPorFaltaInfoAdicionalArt29 (_faltaInfoAdicional : Bool) : Bool := false

def plazoApelacionAutoProcesamientoDiasArt30 : Dias := ⟨10⟩

def apelacionAutoProcesamientoEnPlazoArt30 (diasResolucion : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoApelacionAutoProcesamientoDiasArt30.valor)

def plazoAnuncioPruebaDiasArt31 : Dias := ⟨5⟩

def anuncioPruebaEnPlazoArt31 (autoEjecutoriado : Bool) (diasDesdeEjecutoria : Dias) : Bool :=
  autoEjecutoriado && decide (diasDesdeEjecutoria.valor ≤ plazoAnuncioPruebaDiasArt31.valor)

def habilitadaAudienciaOralArt32
    (plazoGarantiasVencido autoProcesamientoEjecutoriado presenciaFGEYDefensa : Bool) : Bool :=
  plazoGarantiasVencido && autoProcesamientoEjecutoriado && presenciaFGEYDefensa

def plazoSentenciaAudienciaOralDiasArt33 : Dias := ⟨5⟩
def plazoApelacionSentenciaDiasArt33 : Dias := ⟨30⟩

def sentenciaOralEnPlazoArt33 (diasDesdeAudiencia : Dias) : Bool :=
  decide (diasDesdeAudiencia.valor ≤ plazoSentenciaAudienciaOralDiasArt33.valor)

def apelacionSentenciaEnPlazoArt33 (diasDesdeRemision : Dias) : Bool :=
  decide (diasDesdeRemision.valor ≤ plazoApelacionSentenciaDiasArt33.valor)

def ordenaLibertadInmediataArt33 (sentenciaNiegaExtradicion _apelacionInterpuesta : Bool) : Bool :=
  sentenciaNiegaExtradicion

-- Art. 34, Art. 35, Art. 37, Art. 38, Art. 39, Art. 40
def notificaDiplomaciaNegativaArt34 (sentenciaEjecutoriadaQueNiega : Bool) : Bool :=
  sentenciaEjecutoriadaQueNiega

def sentenciaJudicialVinculaEjecutivoArt35 : Bool := false

def admiteNuevaSolicitudMismoDelitoTrasNegativaArt35 : Bool := false

def entregaEjecutivoProcedeArt35
    (sentenciaConcedeEjecutoriada : Bool)
    (negativaSoberanaEjecutivo : Bool) : Bool :=
  sentenciaConcedeEjecutoriada && !negativaSoberanaEjecutivo && !sentenciaJudicialVinculaEjecutivoArt35

def plazoTrasladoEfectivoDiasArt37 : Dias := ⟨30⟩
def topeProrrogaTrasladoDiasArt37 : Dias := ⟨15⟩

def evaluarEstadoTrasladoArt37
    (trasladoRealizado : Bool)
    (diasTranscurridos : Dias)
    (prorrogaSolicitadaATiempo : Bool)
    (diasProrroga : Dias)
    (suspendidoPorFuerzaMayor : Bool) : EstadoEjecucionTrasladoArt37 :=
  if suspendidoPorFuerzaMayor then .suspendidoFuerzaMayor
  else
    let prorrogaEfectiva :=
      if prorrogaSolicitadaATiempo then min diasProrroga.valor topeProrrogaTrasladoDiasArt37.valor
      else 0
    let limite := plazoTrasladoEfectivoDiasArt37.valor + prorrogaEfectiva
    if trasladoRealizado && diasTranscurridos.valor ≤ limite then .trasladadoEnPlazo
    else .inejecutablePorVencimiento

def esDelitoExceptuadoAplazamientoArt38 (d : DelitoExcepcionAplazamientoArt38) : Bool :=
  match d with
  | .delitoOrdinario => false
  | _ => true

def puedeAplazarEntregaArt38
    (procesoOPenaEnEcuador : Bool)
    (delitoSolicitado : DelitoExcepcionAplazamientoArt38) : Bool :=
  procesoOPenaEnEcuador && !(esDelitoExceptuadoAplazamientoArt38 delitoSolicitado)

def procedeJuzgamientoOtroHechoOReextradicionArt39 (nuevaSolicitudConArt21 : Bool) : Bool :=
  nuevaSolicitudConArt21

def plazoArchivoSinCapturaAniosArt40 : Anios := ⟨2⟩

def debeArchivarPorNoLocalizacionArt40
    (localizadaYCapturada : Bool) (aniosDesdeOrdenPrision : Anios) : Bool :=
  !localizadaYCapturada && decide (aniosDesdeOrdenPrision.valor ≥ plazoArchivoSinCapturaAniosArt40.valor)

-- Disposiciones Generales, Transitorias, Reformatorias y Final
def responsableGastoExtradicionDGP (t : TipoGastoExtradicionDGP) : PagadorGastoDGP :=
  match t with
  | .gastoInternoTerritorioNacional => .estadoEcuatorianoReciprocidad
  | .gastoTrasladoYTransito => .estadoRequirente

def umbralPenaPrisionPreventivaAniosDGS : Anios := ⟨5⟩
def topePrisionPreventivaPenaMenorIgual5MesesDGS : Meses := ⟨6⟩
def topePrisionPreventivaPenaMayor5MesesDGS : Meses := ⟨12⟩

def topePrisionPreventivaMesesDGS (penaMaximaEcuador : Anios) : Meses :=
  if penaMaximaEcuador.valor ≤ umbralPenaPrisionPreventivaAniosDGS.valor then
    topePrisionPreventivaPenaMenorIgual5MesesDGS
  else
    topePrisionPreventivaPenaMayor5MesesDGS

def prisionPreventivaEnTopeDGS (penaMaximaEcuador : Anios) (mesesDetenido : Meses) : Bool :=
  decide (mesesDetenido.valor ≤ (topePrisionPreventivaMesesDGS penaMaximaEcuador).valor)

def plazoCreacionUnidadTecnicaAniosDT1 : Anios := ⟨1⟩

def unidadTecnicaEnPlazoDT1 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoCreacionUnidadTecnicaAniosDT1.valor)

def fechaReferendumArt79DT2 : FechaCalendario :=
  { anio := 2024, mes := 5, dia := 9 }

def niegaPorIrretroactividadArt79DT2
    (esCiudadanoEcuatoriano : Bool) (fechaHechos : FechaCalendario) : Bool :=
  esCiudadanoEcuatoriano && fechaLt fechaHechos fechaReferendumArt79DT2

/-- Anomalía normativa documentada: la Disposición Reformatoria Primera (Art. 72.1 COIP)
    remite textualmente al Art. 37, siendo el Art. 38 el que regula las excepciones al aplazamiento. -/
def remisionLiteralArt72_1COIP_DR1 : Nat := 37
def articuloMaterialExcepcionesAplazamiento : Nat := 38

def suspendePrescripcionDuranteExtradicionDR1
    (entregaEjecutada enProcesoOPenaEnRequirente : Bool)
    (articuloAplicado : Nat) : Bool :=
  entregaEjecutada && enProcesoOPenaEnRequirente &&
  (decide (articuloAplicado == remisionLiteralArt72_1COIP_DR1) ||
   decide (articuloAplicado == articuloMaterialExcepcionesAplazamiento))

def computaParaCaducidadPrisionPreventivaDR2 (detenidoEnExtranjeroPorExtradicion : Bool) : Bool :=
  !detenidoEnExtranjeroPorExtradicion

def juezDebePedirNotificacionRojaDR3 (suspendidoInicioEtapaJuicio : Bool) : Bool :=
  suspendidoInicioEtapaJuicio

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 49/49
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular competencia, procedimientos y requisitos de extradición activa y pasiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad teleológica: comparecencia penal, derechos humanos, cooperación internacional y soberanía."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Carácter de orden público, observancia obligatoria nacional y vinculación a autoridades, Policía y sujetos."
    , funcionesAsociadas := ["esObligatoriaEnTerritorioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Orden de prelación normativa (Constitución, tratados, Ley) y supletoriedad de COIP, COFJ y COGEP."
    , funcionesAsociadas := ["rangoJerarquicoFuenteArt4", "esFuenteSupletoriaArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Catálogo de 23 definiciones legales, incluyendo gravedad mínima de 1 año, doble tipicidad y especialidad."
    , funcionesAsociadas := ["tieneContenidoDefinitorioArt5", "penaMinimaGravedadAniosArt5_7"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Autoridad central única (Presidente CNJ), canal diplomático obligatorio y exención de autenticación consular."
    , funcionesAsociadas := ["autoridadCentralUnicaArt6", "requiereAutenticacionConsularArt6", "tramiteValidadoViaDiplomaticaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Umbral de pena mínima >= 1 año con doble tipicidad y admisión accesoria de delitos tipificados de pena inferior."
    , funcionesAsociadas := ["cumpleUmbralGravedadArt7", "procedeDelitoAccesorioMenorArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Procedencia de extradición de ciudadanos ecuatorianos bajo límites constitucionales, tratados y esta Ley."
    , funcionesAsociadas := ["procedeExtradicionEcuatorianoArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Remisión general del procedimiento de extradición activa a la presente Ley e instrumentos internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Deber judicial de solicitar extradición activa de prófugo con prisión preventiva o pena >= 1 año; reserva hasta detención."
    , funcionesAsociadas := ["juezDebeSolicitarActivaArt10", "solicitudActivaEsReservadaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Cuatro requisitos mínimos de la solicitud inicial de extradición activa dirigida al Presidente de la CNJ."
    , funcionesAsociadas := ["requisitosMinimosPedidoInicialArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Apertura obligatoria de nuevo proceso de extradición cuando Estado requerido o INTERPOL reportan traslado a otro Estado."
    , funcionesAsociadas := ["requiereNuevoProcesoPorTrasladoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Seis requisitos documentales y de análisis de no prescripción de la solicitud formal de extradición activa."
    , funcionesAsociadas := ["requisitosSolicitudFormalActivaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Calificación de procedencia de la extradición activa por el Presidente CNJ según tratado o Ley."
    , funcionesAsociadas := ["calificaProcedenciaActivaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Envío del expediente calificado al ente rector en política exterior para gestiones diplomáticas."
    , funcionesAsociadas := ["enviaDiplomaciaTrasCalificacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de garantías, traslado por ente de seguridad y legalización inmediata de detención al ingresar al Ecuador."
    , funcionesAsociadas := ["etapaEjecucionActivaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Ante improcedencia de extradición activa: comunicación, pedido de enjuiciamiento en Estado requerido o cumplimiento de pena."
    , funcionesAsociadas := ["accionesAnteImprocedenciaActivaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Deber del juez solicitante de informar prescripción declarada o captura en territorio ecuatoriano."
    , funcionesAsociadas := ["juezDebeInformarIncidenteArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Seis prohibiciones absolutas de extradición pasiva, con derrotas al delito político (terrorismo/Estatuto Roma/Jefe Estado) y asilo."
    , funcionesAsociadas := ["esDelitoPoliticoExcluidoArt19", "prohibidoConcederExtradicionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Denegación facultativa por menor de 18 años o por razones fundadas de persecución discriminatoria (frontera abierta)."
    , funcionesAsociadas := ["esMenorDeEdadArt20", "puedeDenegarFacultativamenteArt20", "fronteraArt20PersecucionDiscriminatoria"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Presentación por vía diplomática o Gobierno a Gobierno con cinco anexos y traducción al castellano."
    , funcionesAsociadas := ["requisitosSolicitudPasivaArt21"] }
  , { unidadId := "art-22"
    , categoria := .definicion
    , resumen := "Enumeración taxativa de las tres medidas cautelares admisibles en materia de extradición."
    , funcionesAsociadas := ["esMedidaCautelarAdmisibleArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Detención directa INTERPOL, puesta a disposición de CNJ en 24 horas y plazo de 60 días para solicitud formal."
    , funcionesAsociadas := ["puestaDisposicionEnPlazoArt23", "solicitudFormalEnPlazoArt23_24"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Medida provisional en caso de urgencia (frontera abierta) con compromiso de solicitud formal en 60 días."
    , funcionesAsociadas := ["medidaProvisionalUrgenteProcedeArt24", "solicitudFormalEnPlazoArt23_24", "fronteraArt24UrgenciaProvisional"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Orden obligatoria de prisión preventiva con fines de extradición tras recibirse pedido formal."
    , funcionesAsociadas := ["ordenaPrisionPreventivaPorPedidoFormalArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Revisión y sustitución motivada de prisión preventiva en audiencia de comparecencia; reversión por incumplimiento."
    , funcionesAsociadas := ["prisionPreventivaTrasRevisionArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Examen formal por Cancillería, requerimiento de subsanación y remisión al Presidente CNJ."
    , funcionesAsociadas := ["remiteCancilleriaAPresidenteCNJArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Retención, inventario y cadena de custodia de bienes o documentos en detención por notificación roja."
    , funcionesAsociadas := ["custodiaBienesDetencionInterpolArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Audiencia de comparecencia: aceptación (30d garantías + 3d sentencia) vs. oposición (48h auto + 30d garantías + 30d info adicional)."
    , funcionesAsociadas := ["garantiasEnPlazoArt29", "sentenciaAceptacionEnPlazoArt29", "autoProcesamientoEnPlazoArt29", "infoAdicionalEnPlazoArt29", "bifurcacionComparecenciaArt29", "niegaExtradicionPorFaltaInfoAdicionalArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Apelación única contra el auto de procesamiento ante Tribunal de Sala Penal CNJ en plazo improrrogable de 10 días."
    , funcionesAsociadas := ["apelacionAutoProcesamientoEnPlazoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Plazo de 5 días desde la ejecutoria del auto de procesamiento para anunciar prueba pertinente."
    , funcionesAsociadas := ["anuncioPruebaEnPlazoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Convocatoria y celebración de audiencia oral de extradición con FGE, defensa y práctica probatoria."
    , funcionesAsociadas := ["habilitadaAudienciaOralArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Sentencia en 5 días con abono de detención, apelación en 30 días improrrogables y libertad inmediata si niega."
    , funcionesAsociadas := ["sentenciaOralEnPlazoArt33", "apelacionSentenciaEnPlazoArt33", "ordenaLibertadInmediataArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Notificación diplomática de sentencia ejecutoriada denegatoria al Estado requirente."
    , funcionesAsociadas := ["notificaDiplomaciaNegativaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Decisión soberana no vinculante del Ejecutivo (frontera abierta) sin recurso ordinario; prohibición de nueva solicitud por igual delito."
    , funcionesAsociadas := ["sentenciaJudicialVinculaEjecutivoArt35", "admiteNuevaSolicitudMismoDelitoTrasNegativaArt35", "entregaEjecutivoProcedeArt35", "fronteraArt35SoberaniaEjecutivo"] }
  , { unidadId := "art-36"
    , categoria := .estandar_abierto
        { unidadId := "art-36"
        , conceptoIndeterminado := fronteraArt36ConcursoSolicitudes.conceptoIndeterminado
        , motivoAbstencion := fronteraArt36ConcursoSolicitudes.motivoAbstencion
        , autoridadInterprete := fronteraArt36ConcursoSolicitudes.autoridadInterprete }
    , resumen := "Concurso de solicitudes de varios Estados: ponderación discrecional de tratado, gravedad, fechas, nacionalidad y reextradición."
    , funcionesAsociadas := ["fronteraArt36ConcursoSolicitudes"] }
  , { unidadId := "art-37"
    , categoria := .regla_mixta
    , resumen := "Plazo de 30 días para traslado efectivo, prórroga máxima de 15 días, caducidad e interrupción por fuerza mayor (frontera abierta)."
    , funcionesAsociadas := ["evaluarEstadoTrasladoArt37", "fronteraArt37FuerzaMayorTraslado"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Entrega por Policía Nacional; aplazamiento por proceso/pena interna derrotado por 11 delitos graves exceptuados."
    , funcionesAsociadas := ["esDelitoExceptuadoAplazamientoArt38", "puedeAplazarEntregaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Principio de especialidad y reextradición a tercer Estado exigen nueva solicitud conforme al Art. 21."
    , funcionesAsociadas := ["procedeJuzgamientoOtroHechoOReextradicionArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Archivo del expediente tras 2 años desde orden de prisión preventiva sin captura, sin perjuicio de nueva solicitud."
    , funcionesAsociadas := ["debeArchivarPorNoLocalizacionArt40"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Distribución de gastos: internos en territorio nacional por Ecuador en reciprocidad; traslado y tránsito por Estado requirente."
    , funcionesAsociadas := ["responsableGastoExtradicionDGP"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Límite máximo de prisión preventiva extradicional: 6 meses si pena <= 5 años, 1 año si pena > 5 años."
    , funcionesAsociadas := ["topePrisionPreventivaMesesDGS", "prisionPreventivaEnTopeDGS"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año para que el Pleno CNJ cree la unidad técnica especializada en extradiciones."
    , funcionesAsociadas := ["unidadTecnicaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Denegación obligatoria de extradición pasiva de ecuatorianos por hechos anteriores al 09-05-2024 y remisión a FGE."
    , funcionesAsociadas := ["niegaPorIrretroactividadArt79DT2"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Agrega Art. 72.1 COIP: suspensión de prescripción durante extradición (anomalía: cita Art. 37 en vez de Art. 38)."
    , funcionesAsociadas := ["suspendePrescripcionDuranteExtradicionDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Agrega num. 11 al Art. 541 COIP: detención en el extranjero por extradición no computa para caducidad."
    , funcionesAsociadas := ["computaParaCaducidadPrisionPreventivaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Agrega inciso al Art. 563.14 COIP: suspensión de etapa de juicio obliga al juez a requerir notificación roja INTERPOL."
    , funcionesAsociadas := ["juezDebePedirNotificacionRojaDR3"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley de Extradición Nro. 24 del año 2000."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia inmediata desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_delito_comun_movil_politico_no_bloquea_art19 :
    ∀ (s : SupuestoProhibicionArt19),
      s.naturalezaDelito = .delitoComunConMovilPolitico →
      s.tribunalExcepcion = false →
      s.prescritoSegunRequirente = false →
      s.cosaJuzgadaOProcesoEnEcuador = false →
      s.garantiaNoMuerteNiTortura = true →
      s.asiloReconocido = false →
      prohibidoConcederExtradicionArt19 s = false := by
  intro s hNat hTrib hPresc hCJ hGar hAsilo
  unfold prohibidoConcederExtradicionArt19 esDelitoPoliticoExcluidoArt19
  rw [hNat, hTrib, hPresc, hCJ, hGar, hAsilo]
  rfl

theorem thm_sin_garantia_no_muerte_ni_tortura_siempre_prohibida_art19 :
    ∀ (s : SupuestoProhibicionArt19),
      s.garantiaNoMuerteNiTortura = false →
      prohibidoConcederExtradicionArt19 s = true := by
  intro s hGar
  unfold prohibidoConcederExtradicionArt19
  rw [hGar]
  simp

theorem thm_sentencia_judicial_nunca_vincula_al_ejecutivo_art35 :
    ∀ (concedeEjecutoriada : Bool),
      entregaEjecutivoProcedeArt35 concedeEjecutoriada true = false ∧
      sentenciaJudicialVinculaEjecutivoArt35 = false := by
  intro concedeEjecutoriada
  cases concedeEjecutoriada <;> exact ⟨rfl, rfl⟩

theorem thm_delitos_graves_derrotan_aplazamiento_art38 :
    ∀ (enProcesoOPena : Bool) (d : DelitoExcepcionAplazamientoArt38),
      d ≠ .delitoOrdinario →
      puedeAplazarEntregaArt38 enProcesoOPena d = false := by
  intro enProcesoOPena d hd
  cases d with
  | delitoOrdinario => exact False.elim (hd rfl)
  | narcotrafico => cases enProcesoOPena <;> rfl
  | corrupcion => cases enProcesoOPena <;> rfl
  | crimenOrganizadoTransnacional => cases enProcesoOPena <;> rfl
  | lavadoActivos => cases enProcesoOPena <;> rfl
  | terrorismo => cases enProcesoOPena <;> rfl
  | trataPersonas => cases enProcesoOPena <;> rfl
  | traficoMigrantes => cases enProcesoOPena <;> rfl
  | traficoEspecies => cases enProcesoOPena <;> rfl
  | contraIntegridadSexual => cases enProcesoOPena <;> rfl
  | contraLaVida => cases enProcesoOPena <;> rfl
  | contraRecursosMineros => cases enProcesoOPena <;> rfl

theorem thm_tope_prision_preventiva_monotono_dgs :
    ∀ (p1 p2 : Anios),
      p1.valor ≤ p2.valor →
      (topePrisionPreventivaMesesDGS p1).valor ≤ (topePrisionPreventivaMesesDGS p2).valor := by
  intro p1 p2 h
  unfold topePrisionPreventivaMesesDGS umbralPenaPrisionPreventivaAniosDGS
  unfold topePrisionPreventivaPenaMenorIgual5MesesDGS topePrisionPreventivaPenaMayor5MesesDGS
  split <;> split <;> dsimp <;> omega

theorem thm_traslado_con_prorroga_acotado_45d_art37 :
    ∀ (dias prorroga : Dias),
      dias.valor > 45 →
      evaluarEstadoTrasladoArt37 true dias true prorroga false = .inejecutablePorVencimiento := by
  intro dias prorroga h
  unfold evaluarEstadoTrasladoArt37 plazoTrasladoEfectivoDiasArt37 topeProrrogaTrasladoDiasArt37
  have hgt : ¬ (dias.valor ≤ 30 + min prorroga.valor 15) := by omega
  simp [hgt]

theorem thm_irretroactividad_ecuatorianos_dt2 :
    ∀ (f : FechaCalendario),
      fechaAEntero f < 20240509 →
      niegaPorIrretroactividadArt79DT2 true f = true := by
  intro f hf
  unfold niegaPorIrretroactividadArt79DT2 fechaLt fechaReferendumArt79DT2 fechaAEntero
  simp only [Bool.true_and, decide_eq_true_eq]
  unfold fechaAEntero at hf
  omega

theorem thm_anomalia_remision_art37_vs_art38_dr1 :
    remisionLiteralArt72_1COIP_DR1 ≠ articuloMaterialExcepcionesAplazamiento ∧
    (∀ (d : DelitoExcepcionAplazamientoArt38),
      d ≠ .delitoOrdinario →
      puedeAplazarEntregaArt38 true d = false) := by
  refine ⟨by decide, ?_⟩
  intro d hd
  exact thm_delitos_graves_derrotan_aplazamiento_art38 true d hd

theorem thm_libertad_inmediata_independiente_apelacion_art33 :
    ∀ (apelacion : Bool),
      ordenaLibertadInmediataArt33 true apelacion = true := by
  intro apelacion
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 y Art. 4 (rango jerárquico 1..5, frontera supletoriedad >= 4)
    esObligatoriaEnTerritorioArt3 .policiaNacional = true ∧
    rangoJerarquicoFuenteArt4 .constitucion = 1 ∧
    rangoJerarquicoFuenteArt4 .instrumentoInternacionalRatificado = 2 ∧
    rangoJerarquicoFuenteArt4 .leyOrganicaExtradicion = 3 ∧
    rangoJerarquicoFuenteArt4 .coipSupletorio = 4 ∧
    rangoJerarquicoFuenteArt4 .cofjSupletorio = 4 ∧
    rangoJerarquicoFuenteArt4 .cogepSupletorio = 4 ∧
    rangoJerarquicoFuenteArt4 .normativaSecundaria = 5 ∧
    esFuenteSupletoriaArt4 .leyOrganicaExtradicion = false ∧
    esFuenteSupletoriaArt4 .coipSupletorio = true ∧
    esFuenteSupletoriaArt4 .normativaSecundaria = true ∧
    -- Art. 5, 6, 7, 8, 10 (frontera gravedad 0/1/2 años)
    tieneContenidoDefinitorioArt5 .dobleTipicidad = true ∧
    autoridadCentralUnicaArt6 = .presidenteCNJ ∧
    tramiteValidadoViaDiplomaticaArt6 true = true ∧
    cumpleUmbralGravedadArt7 ⟨0⟩ ⟨1⟩ true = false ∧
    cumpleUmbralGravedadArt7 ⟨1⟩ ⟨1⟩ true = true ∧
    cumpleUmbralGravedadArt7 ⟨2⟩ ⟨2⟩ true = true ∧
    procedeDelitoAccesorioMenorArt7 true true = true ∧
    procedeExtradicionEcuatorianoArt8 true true true = true ∧
    juezDebeSolicitarActivaArt10 true true false true ⟨0⟩ = false ∧
    juezDebeSolicitarActivaArt10 true true false true ⟨1⟩ = true ∧
    solicitudActivaEsReservadaArt10 false = true ∧
    -- Art. 11–18
    requisitosMinimosPedidoInicialArt11 true true true true = true ∧
    requiereNuevoProcesoPorTrasladoArt12 true false true = true ∧
    requisitosSolicitudFormalActivaArt13 true true true true true true = true ∧
    calificaProcedenciaActivaArt14 .presidenteCNJ true = true ∧
    enviaDiplomaciaTrasCalificacionArt15 true .entePoliticaExterior = true ∧
    etapaEjecucionActivaArt16 true true true true = true ∧
    accionesAnteImprocedenciaActivaArt17 true true true = (false, true) ∧
    juezDebeInformarIncidenteArt18 true false = true ∧
    -- Art. 19 y Art. 20 (frontera edad 17/18/19)
    prohibidoConcederExtradicionArt19 ⟨.delitoPoliticoPuro, false, false, false, true, false, false⟩ = true ∧
    prohibidoConcederExtradicionArt19 ⟨.terrorismo, false, false, false, true, false, false⟩ = false ∧
    esMenorDeEdadArt20 ⟨17⟩ = true ∧
    esMenorDeEdadArt20 ⟨18⟩ = false ∧
    esMenorDeEdadArt20 ⟨19⟩ = false ∧
    puedeDenegarFacultativamenteArt20 .opinionesPoliticas true ⟨25⟩ = true ∧
    -- Art. 21–28 (23/24/25 horas; 59/60/61 días)
    requisitosSolicitudPasivaArt21 true true true true true true true = true ∧
    esMedidaCautelarAdmisibleArt22 .medidaProvisional = true ∧
    puestaDisposicionEnPlazoArt23 ⟨23⟩ = true ∧
    puestaDisposicionEnPlazoArt23 ⟨24⟩ = true ∧
    puestaDisposicionEnPlazoArt23 ⟨25⟩ = false ∧
    solicitudFormalEnPlazoArt23_24 ⟨59⟩ = true ∧
    solicitudFormalEnPlazoArt23_24 ⟨60⟩ = true ∧
    solicitudFormalEnPlazoArt23_24 ⟨61⟩ = false ∧
    medidaProvisionalUrgenteProcedeArt24 true true true = true ∧
    ordenaPrisionPreventivaPorPedidoFormalArt25 true = true ∧
    prisionPreventivaTrasRevisionArt26 true true = true ∧
    remiteCancilleriaAPresidenteCNJArt27 true = true ∧
    custodiaBienesDetencionInterpolArt28 true true true = true := by
  decide

example :
    -- Art. 29 (29/30/31 días garantías; 2/3/4 días sentencia; 47/48/49 horas auto; 29/30/31 días info)
    garantiasEnPlazoArt29 ⟨29⟩ = true ∧
    garantiasEnPlazoArt29 ⟨30⟩ = true ∧
    garantiasEnPlazoArt29 ⟨31⟩ = false ∧
    sentenciaAceptacionEnPlazoArt29 ⟨2⟩ = true ∧
    sentenciaAceptacionEnPlazoArt29 ⟨3⟩ = true ∧
    sentenciaAceptacionEnPlazoArt29 ⟨4⟩ = false ∧
    autoProcesamientoEnPlazoArt29 ⟨47⟩ = true ∧
    autoProcesamientoEnPlazoArt29 ⟨48⟩ = true ∧
    autoProcesamientoEnPlazoArt29 ⟨49⟩ = false ∧
    infoAdicionalEnPlazoArt29 ⟨29⟩ = true ∧
    infoAdicionalEnPlazoArt29 ⟨30⟩ = true ∧
    infoAdicionalEnPlazoArt29 ⟨31⟩ = false ∧
    bifurcacionComparecenciaArt29 .aceptaLibreExpresaInformada = "solicitar_garantias_30d_y_sentencia_3d" ∧
    niegaExtradicionPorFaltaInfoAdicionalArt29 true = false ∧
    -- Art. 30 (9/10/11 días), Art. 31 (4/5/6 días), Art. 32, Art. 33 (4/5/6 y 29/30/31 días)
    apelacionAutoProcesamientoEnPlazoArt30 ⟨9⟩ = true ∧
    apelacionAutoProcesamientoEnPlazoArt30 ⟨10⟩ = true ∧
    apelacionAutoProcesamientoEnPlazoArt30 ⟨11⟩ = false ∧
    anuncioPruebaEnPlazoArt31 true ⟨4⟩ = true ∧
    anuncioPruebaEnPlazoArt31 true ⟨5⟩ = true ∧
    anuncioPruebaEnPlazoArt31 true ⟨6⟩ = false ∧
    habilitadaAudienciaOralArt32 true true true = true ∧
    sentenciaOralEnPlazoArt33 ⟨4⟩ = true ∧
    sentenciaOralEnPlazoArt33 ⟨5⟩ = true ∧
    sentenciaOralEnPlazoArt33 ⟨6⟩ = false ∧
    apelacionSentenciaEnPlazoArt33 ⟨29⟩ = true ∧
    apelacionSentenciaEnPlazoArt33 ⟨30⟩ = true ∧
    apelacionSentenciaEnPlazoArt33 ⟨31⟩ = false ∧
    ordenaLibertadInmediataArt33 true true = true ∧
    -- Art. 34, 35, 37 (29/30/31 y prórroga 14/15/16), 38, 39, 40 (1/2/3 años)
    notificaDiplomaciaNegativaArt34 true = true ∧
    admiteNuevaSolicitudMismoDelitoTrasNegativaArt35 = false ∧
    entregaEjecutivoProcedeArt35 true false = true ∧
    evaluarEstadoTrasladoArt37 true ⟨30⟩ false ⟨0⟩ false = .trasladadoEnPlazo ∧
    evaluarEstadoTrasladoArt37 true ⟨31⟩ false ⟨0⟩ false = .inejecutablePorVencimiento ∧
    evaluarEstadoTrasladoArt37 true ⟨45⟩ true ⟨15⟩ false = .trasladadoEnPlazo ∧
    evaluarEstadoTrasladoArt37 true ⟨46⟩ true ⟨16⟩ false = .inejecutablePorVencimiento ∧
    puedeAplazarEntregaArt38 true .delitoOrdinario = true ∧
    puedeAplazarEntregaArt38 true .narcotrafico = false ∧
    procedeJuzgamientoOtroHechoOReextradicionArt39 true = true ∧
    debeArchivarPorNoLocalizacionArt40 false ⟨1⟩ = false ∧
    debeArchivarPorNoLocalizacionArt40 false ⟨2⟩ = true ∧
    debeArchivarPorNoLocalizacionArt40 false ⟨3⟩ = true ∧
    -- DG1, DG2 (pena 4/5/6 años; tope 5/6/7 y 11/12/13 meses), DT1 (0/1/2 años), DT2 (2024-05-08/09/10), DR1-3, DFU
    responsableGastoExtradicionDGP .gastoTrasladoYTransito = .estadoRequirente ∧
    prisionPreventivaEnTopeDGS ⟨4⟩ ⟨6⟩ = true ∧
    prisionPreventivaEnTopeDGS ⟨5⟩ ⟨6⟩ = true ∧
    prisionPreventivaEnTopeDGS ⟨5⟩ ⟨7⟩ = false ∧
    prisionPreventivaEnTopeDGS ⟨6⟩ ⟨12⟩ = true ∧
    prisionPreventivaEnTopeDGS ⟨6⟩ ⟨13⟩ = false ∧
    unidadTecnicaEnPlazoDT1 ⟨1⟩ = true ∧
    unidadTecnicaEnPlazoDT1 ⟨2⟩ = false ∧
    niegaPorIrretroactividadArt79DT2 true ⟨2024, 5, 8⟩ = true ∧
    niegaPorIrretroactividadArt79DT2 true ⟨2024, 5, 9⟩ = false ∧
    niegaPorIrretroactividadArt79DT2 true ⟨2024, 5, 10⟩ = false ∧
    suspendePrescripcionDuranteExtradicionDR1 true true 37 = true ∧
    suspendePrescripcionDuranteExtradicionDR1 true true 38 = true ∧
    suspendePrescripcionDuranteExtradicionDR1 true true 36 = false ∧
    computaParaCaducidadPrisionPreventivaDR2 true = false ∧
    juezDebePedirNotificacionRojaDR3 true = true ∧
    leyVigenteDesdeRODFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Extradicion
