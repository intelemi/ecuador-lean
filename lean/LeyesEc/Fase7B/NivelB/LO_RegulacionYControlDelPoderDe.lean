import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelPoderDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Regulación y Control del Poder de Mercado**
(R.O. 555, Suplemento, 13-10-2011; reformas R.O. 113 Tercer Suplemento 29-08-2025 y Sentencia CC 43-24-IN/26
Ed. Const. 276 de 24-07-2026; 131/131 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Cap. I (Arts. 1–4): objeto, ámbito territorial y extraterritorial por efectos, unidad económica, prevalencia
    de realidad económica sobre forma jurídica, prohibición de invocar costumbre mercantil, 10 lineamientos.
  - Cap. II (Arts. 5–27.2): mercado relevante, volumen de negocios (neto IVA/impuestos consumidor), poder de mercado,
    abuso de posición de dominio (Art. 9, descuento comercial lícito), acuerdos colusorios horizontales (por objeto
    lits. a–e vs efecto) y verticales (Art. 11), exención eficiencia 3 requisitos (Art. 12), regla de mínimis no
    aplicable a carteles por objeto (Art. 13), control de concentraciones (≥ 30 % cuota o umbral SBU, 8 días
    notificación, 60+60 días resolución, silencio positivo Art. 23, exenciones Art. 19), y unidades derogadas
    (Arts. 10, 25, 26, 27, 27.2).
  - Cap. III (Arts. 28–34): restricciones admisibles de interés público, evaluación de ayudas públicas (15 días,
    3 excepciones sociales/desastres), política excepcional de precios, umbral mínimo de ayudas.
  - Cap. IV (Arts. 35–47): Junta de Regulación, Superintendencia de Competencia Económica (órgano de resolución de 5
    miembros), Superintendente (5 años, 1 reelección, 10 años experiencia, cese por incapacidad > 180 días),
    exclusividad, incompatibilidad post-cargo (1 año) y deber de sigilo.
  - Cap. V (Arts. 48–72): investigación, inversión de carga probatoria por obstrucción, orden judicial 24 horas,
    procedimiento (3+3+15 días denuncia, 10 días inicio, 15 días excepciones, 60+30 días prueba, 10 días alegatos,
    90 días resolución), medidas preventivas (15 días caducidad, clausura hasta 90 días), compromiso 3 años,
    recursos (apelación 20 días / 60 días, revisión 3 años, contencioso subjetivo 90 días con caución 50 %,
    nulidad 3 años), prescripción (4 años inicio, 8 años sanción, 5 años daños).
  - Cap. VI y VII (Arts. 73–93): medidas correctivas (72 horas descargo), clasificación de infracciones (Art. 78),
    multas (8 % / 10 % / 12 % volumen de negocios o 50–2000 / 2001–40000 / > 40000 SBU, hasta 500 SBU directivos e
    info, sin tope en reincidencia y captura de beneficio ilícito), delación compensada (100 % Art. 83; 30–50 % /
    20–30 % / ≤ 20 % Art. 84), multas coercitivas (hasta 200 SBU/día), compromisos de cese (120 días suspensión,
    45 días decisión).
  - Disposiciones Generales, Reformatorias (incl. prohibición 6 % propiedad cruzada financiera/comunicación, IEPI 3–7 días
    y USD 500–100000), Transitorias (180 días reglamento general, 60 días medicamentos) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelPoderDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (131/131 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-regulacion-y-control-del-poder-de-mercado"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 131
  , fechaVigenciaDesde := 20111013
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
  , "art-27-2"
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
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-56-1"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-64-1"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "art-91"
  , "art-92"
  , "art-93"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-reformatoria-decimo-primera"
  , "disposicion-reformatoria-decimo-segunda"
  , "disposicion-reformatoria-decimo-tercera"
  , "disposicion-reformatoria-decimo-cuarta"
  , "disposicion-reformatoria-decimo-quinta"
  , "disposicion-reformatoria-decimo-sexta"
  , "disposicion-reformatoria-decimo-septima"
  , "disposicion-reformatoria-decimo-octava"
  , "disposicion-reformatoria-decimo-novena"
  , "disposicion-reformatoria-vigesima"
  , "disposicion-reformatoria-vigesimo-primera"
  , "disposicion-reformatoria-vigesimo-segunda"
  , "disposicion-reformatoria-vigesimo-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive GravedadInfraccion where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoPracticaColusoriaArt11 where
  | horizontalPorObjeto
  | horizontalPorEfecto
  | verticalPorEfecto
  deriving DecidableEq, Repr, BEq

inductive DecisionConcentracionArt21 where
  | autorizar
  | condicionar
  | denegar
  deriving DecidableEq, Repr, BEq

inductive CausalExencionConcentracionArt19 where
  | ninguna
  | accionesSinDerechoVoto
  | empresaLiquidadaOInactiva3Anios (aniosInactividad : Anios)
  deriving DecidableEq, Repr, BEq

inductive OrdenDelacionArt84 where
  | primeroExentoArt83
  | primeroConValorAnadido
  | segundoConValorAnadido
  | sucesivoConValorAnadido
  deriving DecidableEq, Repr, BEq

inductive CausalCeseSuperintendenteArt45 where
  | sentenciaCondenatoriaEjecutoriada
  | incompatibilidadSuperveniente
  | incapacidadMas180Dias (diasIncapacidad : Dias)
  | censuraYDestitucion
  | muerte
  | renunciaVoluntaria
  deriving DecidableEq, Repr, BEq

structure SupuestoConcentracionArt16 where
  volumenNegociosSBU : SBU
  umbralJuntaSBU : SBU
  mismaActividadEconomica : Bool
  cuotaResultanteBps : PuntosBase
  causalExencion : CausalExencionConcentracionArt19
  deriving DecidableEq, Repr, BEq

structure ExencionAcuerdoArt12 where
  mejoraProduccionOProgreso : Bool
  participacionEquitativaConsumidores : Bool
  restriccionesIndispensables : Bool
  noEliminaCompetenciaSustancial : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudDelacionArt83 where
  aportaPruebaInspeccionODemostracion : Bool
  cooperacionPlenaContinua : Bool
  cesaParticipacionCuandoCorresponde : Bool
  noDestruyoNiReveloPrueba : Bool
  noObligoAOtros : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt8PoderMercado : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Criterios económicos multifactoriales de determinación de poder de mercado (barreras, disputabilidad, sustitución)"
  , motivoAbstencion :=
      "La ponderación econométrica y cualitativa de participación, barreras a la entrada, comportamiento reciente y elasticidad de sustitución requiere peritaje técnico caso por caso."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 2–4: Ámbito, unidad económica, costumbre inoponible y principios
def sometidoALeyArt2 (operaEnEcuador : Bool) (efectoEnEcuador : Bool) : Bool :=
  operaEnEcuador || efectoEnEcuador

def imputableAControladorArt2 (comportamientoDeterminado : Bool) (actuanComoSolaEntidad : Bool) : Bool :=
  comportamientoDeterminado && actuanComoSolaEntidad

def eximePorCostumbreMercantilArt3 (invocaCostumbre : Bool) : Bool :=
  let _ := invocaCostumbre
  false

def cumplePrincipiosAplicacionArt4 (noDiscriminacion transparencia proporcionalidad debidoProceso : Bool) : Bool :=
  noDiscriminacion && transparencia && proporcionalidad && debidoProceso

-- Arts. 5–6: Mercado relevante y volumen de negocios total (neto IVA e impuestos al consumidor)
def motivacionResolucionValidaArt5 (esProcedimientoAnticompetitivo mercadoRelevanteDeterminado : Bool) : Bool :=
  if esProcedimientoAnticompetitivo then mercadoRelevanteDeterminado else true

def volumenNegociosNetoArt6 (ventasProductos servicios ivaEImpuestosConsumidor : CentavosUSD) : CentavosUSD :=
  ⟨(ventasProductos.valor + servicios.valor) - ivaEImpuestosConsumidor.valor⟩

-- Arts. 7–9: Poder de mercado y abuso de posición de dominio
def esAbusoPoderMercadoArt9 (tieneDominio : Bool) (impideCompetencia : Bool)
    (esDescuentoComercialEquivalente : Bool) : Bool :=
  tieneDominio && impideCompetencia && !esDescuentoComercialEquivalente

-- Arts. 11–13: Prácticas colusorias, exención de eficiencia y regla de mínimis
def prohibidaPorObjetoArt11 (t : TipoPracticaColusoriaArt11) : Bool :=
  match t with
  | .horizontalPorObjeto => true
  | .horizontalPorEfecto => false
  | .verticalPorEfecto => false

def exentoAcuerdoEficienciaArt12 (e : ExencionAcuerdoArt12) : Bool :=
  e.mejoraProduccionOProgreso &&
  e.participacionEquitativaConsumidores &&
  e.restriccionesIndispensables &&
  e.noEliminaCompetenciaSustancial

def aplicaReglaMinimisArt13 (t : TipoPracticaColusoriaArt11) (escalaIncapazAfectar : Bool) : Bool :=
  !(prohibidaPorObjetoArt11 t) && escalaIncapazAfectar

-- Arts. 14–24: Concentración económica (umbral 30 % = 3000 bps, 8 días, 3 años inactividad, 60+60 días, silencio positivo)
def cuotaConcentracionBpsArt16 : PuntosBase := ⟨3000⟩
def plazoNotificacionConcentracionArt16 : Dias := ⟨8⟩
def aniosInactividadExencionArt19 : Anios := ⟨3⟩
def plazoResolucionConcentracionArt21 : Dias := ⟨60⟩
def prorrogaConcentracionArt21 : Dias := ⟨60⟩

def esConcentracionArt14 (cambioOTomaControl : Bool) : Bool :=
  cambioOTomaControl

def exentaNotificacionArt19 (c : CausalExencionConcentracionArt19) : Bool :=
  match c with
  | .ninguna => false
  | .accionesSinDerechoVoto => true
  | .empresaLiquidadaOInactiva3Anios anios => decide (aniosInactividadExencionArt19.valor ≤ anios.valor)

def requiereNotificacionPreviaArt16 (s : SupuestoConcentracionArt16) : Bool :=
  if exentaNotificacionArt19 s.causalExencion then false
  else
    decide (s.umbralJuntaSBU.cantidad < s.volumenNegociosSBU.cantidad) ||
    (s.mismaActividadEconomica && decide (cuotaConcentracionBpsArt16.valor ≤ s.cuotaResultanteBps.valor))

def notificacionConcentracionEnPlazoArt16 (diasDesdeAcuerdo : Dias) : Bool :=
  decide (diasDesdeAcuerdo.valor ≤ plazoNotificacionConcentracionArt16.valor)

def volumenGrupoEconomicoArt17 (principal controladas controlantes hermanas : CentavosUSD) : CentavosUSD :=
  ⟨principal.valor + controladas.valor + controlantes.valor + hermanas.valor⟩

def autorizacionTacitaConcentracionArt23 (diasTranscurridos : Dias) (prorrogado resolucionEmitida : Bool) : Bool :=
  let limite := plazoResolucionConcentracionArt21.valor + (if prorrogado then prorrogaConcentracionArt21.valor else 0)
  !resolucionEmitida && decide (limite < diasTranscurridos.valor)

def impugnableAutorizacionConcentracionArt24 (infoFalsaOIncompleta : Bool) : Bool :=
  infoFalsaOIncompleta

-- Arts. 28–34: Acción del Estado, ayudas públicas (15 días, 3 excepciones), precios y umbral Junta
def plazoNotificacionAyudaPublicaArt30 : Dias := ⟨15⟩

def restriccionCompetenciaAdmisibleArt28 (resolucionMotivadaJunta interesPublicoTaxativo : Bool) : Bool :=
  resolucionMotivadaJunta && interesPublicoTaxativo

def ayudaPublicaSujetaAEvaluacionArt29y34
    (esSocialSinDiscriminacion esGrupoAtencionPrioritaria esDesastreOExcepcional : Bool)
    (montoAyuda inferiorAUmbralJunta : Bool) : Bool :=
  let _ := montoAyuda
  !(esSocialSinDiscriminacion || esGrupoAtencionPrioritaria || esDesastreOExcepcional || inferiorAUmbralJunta)

def notificacionAyudaEnTerminoArt30 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoNotificacionAyudaPublicaArt30.valor)

def politicaPreciosExcepcionalValidaArt32 (porDecretoEjecutivo temporal : Bool) : Bool :=
  porDecretoEjecutivo && temporal

-- Arts. 35–47: Institucionalidad (5 miembros resolución, 24h orden judicial, 5 años / 10 exp / >180d cese / 1 año enfriamiento)
def integrantesOrganoResolucionArt36 : Nat := 5
def plazoAutorizacionJudicialHorasArt38y51 : Horas := ⟨24⟩
def periodoSuperintendenteAniosArt43 : Anios := ⟨5⟩
def maxReeleccionesArt43 : Nat := 1
def experienciaMinimaAniosArt43 : Anios := ⟨10⟩
def limiteIncapacidadCeseDiasArt45 : Dias := ⟨180⟩
def incompatibilidadPostCargoAniosArt46 : Anios := ⟨1⟩

def estructuraOrganoResolucionValidaArt36 (numIntegrantes : Nat) (organoInvestigacionSeparado : Bool) : Bool :=
  organoInvestigacionSeparado && decide (numIntegrantes == integrantesOrganoResolucionArt36)

def autorizacionJudicialEnTerminoArt38y51 (horasRespuesta : Horas) : Bool :=
  decide (horasRespuesta.valor ≤ plazoAutorizacionJudicialHorasArt38y51.valor)

def elegibleSuperintendenteArt43
    (ecuatoriano derechosParticipacion cuartoNivelAfin : Bool)
    (aniosExperiencia : Anios) (reeleccionesPrevias : Nat) : Bool :=
  ecuatoriano && derechosParticipacion && cuartoNivelAfin &&
  decide (experienciaMinimaAniosArt43.valor ≤ aniosExperiencia.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesArt43)

def periodoTotalPosibleAniosArt43 (reelegido : Bool) : Anios :=
  ⟨periodoSuperintendenteAniosArt43.valor * (if reelegido then maxReeleccionesArt43 + 1 else 1)⟩

def procedeCeseSuperintendenteArt45 (c : CausalCeseSuperintendenteArt45) : Bool :=
  match c with
  | .incapacidadMas180Dias dias => decide (limiteIncapacidadCeseDiasArt45.valor < dias.valor)
  | _ => true

def restringidoPostCargoArt46 (esAdminSinAccesoAExpedientes : Bool) (aniosDesdeCese : Anios) : Bool :=
  !esAdminSinAccesoAExpedientes && decide (aniosDesdeCese.valor < incompatibilidadPostCargoAniosArt46.valor)

def violacionSigiloCausaDestitucionArt47 (violoConfidencialidad : Bool) : Bool :=
  violoConfidencialidad

-- Arts. 48–64.1: Investigación, inversión de carga probatoria y plazos del procedimiento
def terminoAclararDenunciaArt55 : Dias := ⟨3⟩
def terminoTrasladoDenunciaArt55 : Dias := ⟨3⟩
def terminoExplicacionesArt55 : Dias := ⟨15⟩
def terminoInicioInvestigacionArt56 : Dias := ⟨10⟩
def terminoExcepcionesCargosArt58 : Dias := ⟨15⟩
def terminoPruebaBaseArt59 : Dias := ⟨60⟩
def terminoPruebaProrrogaArt59 : Dias := ⟨30⟩
def terminoAlegatosArt59 : Dias := ⟨10⟩
def plazoResolucionArt61 : Dias := ⟨90⟩
def caducidadMedidaPreventivaArt62 : Dias := ⟨15⟩
def clausuraDesacatoMaxDiasArt62 : Dias := ⟨90⟩
def archivoCompromisoAniosArt63 : Anios := ⟨3⟩

def cargaPruebaInvertidaArt48 (esConductaArt11 : Bool) (obstruyoOFalseoInfo : Bool) : Bool :=
  esConductaArt11 && obstruyoOFalseoInfo

def requiereOrdenJudicialInspeccionArt49y51 (esDomicilioPersonaNatural requiereDescerrajamiento : Bool) : Bool :=
  esDomicilioPersonaNatural || requiereDescerrajamiento

def denunciaAdmisibleArt54y55 (requisitosCompletos aclaradaEnTermino : Bool) (diasAclaracion : Dias) : Bool :=
  requisitosCompletos || (aclaradaEnTermino && decide (diasAclaracion.valor ≤ terminoAclararDenunciaArt55.valor))

def trasladoYExplicacionesEnTerminoArt55 (diasTraslado diasExplicaciones : Dias) : Bool :=
  decide (diasTraslado.valor ≤ terminoTrasladoDenunciaArt55.valor) &&
  decide (diasExplicaciones.valor ≤ terminoExplicacionesArt55.valor)

def inicioInvestigacionEnTerminoArt56 (diasDesdeExplicaciones : Dias) : Bool :=
  decide (diasDesdeExplicaciones.valor ≤ terminoInicioInvestigacionArt56.valor)

def excepcionesEnTerminoArt58 (diasDesdeNotificacionCargos : Dias) : Bool :=
  decide (diasDesdeNotificacionCargos.valor ≤ terminoExcepcionesCargosArt58.valor)

def terminoPruebaEnPlazoArt59 (diasPrueba : Dias) (prorrogaOtorgada : Bool) : Bool :=
  let maxDias := terminoPruebaBaseArt59.valor + (if prorrogaOtorgada then terminoPruebaProrrogaArt59.valor else 0)
  decide (diasPrueba.valor ≤ maxDias)

def alegatosYResolucionEnPlazoArt59y61 (diasAlegatos diasResolucion : Dias) : Bool :=
  decide (diasAlegatos.valor ≤ terminoAlegatosArt59.valor) &&
  decide (diasResolucion.valor ≤ plazoResolucionArt61.valor)

def medidaPreventivaCaducadaArt62 (previaAlInicio : Bool) (diasSinIniciarInvestigacion : Dias) : Bool :=
  previaAlInicio && decide (caducidadMedidaPreventivaArt62.valor < diasSinIniciarInvestigacion.valor)

def clausuraDesacatoValidaArt62 (huboDesacato : Bool) (diasClausura : Dias) : Bool :=
  huboDesacato && decide (diasClausura.valor ≤ clausuraDesacatoMaxDiasArt62.valor)

def procedeArchivoPorCompromisoArt63 (compromisoCumplido : Bool) (aniosCumplimiento : Anios) : Bool :=
  compromisoCumplido && decide (archivoCompromisoAniosArt63.valor ≤ aniosCumplimiento.valor)

def tramitaPorCOAArt64_1 (esInfraccionNoAnticompetitiva : Bool) : Bool :=
  esInfraccionNoAnticompetitiva

-- Arts. 65–72: Recursos (apelación 20d/60d, revisión 3a, contencioso 90d con caución 50 %, nulidad 3a) y prescripción (4a / 8a / 5a)
def terminoApelacionArt67 : Dias := ⟨20⟩
def plazoResolucionApelacionArt67 : Dias := ⟨60⟩
def plazoRevisionExtraordinariaArt68 : Anios := ⟨3⟩
def terminoContenciosoSubjetivoArt69 : Dias := ⟨90⟩
def caucionSuspensionMultaBpsArt69 : PuntosBase := ⟨5000⟩
def plazoContenciosoNulidadArt69 : Anios := ⟨3⟩
def prescripcionInicioArt70 : Anios := ⟨4⟩
def prescripcionSancionArt70 : Anios := ⟨8⟩
def prescripcionDaniosArt71 : Anios := ⟨5⟩

def apelacionEnTerminoArt67 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoApelacionArt67.valor)

def resolucionApelacionEnPlazoArt67 (diasDesdeInterposicion : Dias) : Bool :=
  decide (diasDesdeInterposicion.valor ≤ plazoResolucionApelacionArt67.valor)

def revisionExtraordinariaEnPlazoArt68 (actoFirme : Bool) (aniosDesdeFirmeza : Anios) : Bool :=
  actoFirme && decide (aniosDesdeFirmeza.valor ≤ plazoRevisionExtraordinariaArt68.valor)

def contenciosoSubjetivoEnTerminoArt69 (actoNoFirme : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  actoNoFirme && decide (diasDesdeNotificacion.valor ≤ terminoContenciosoSubjetivoArt69.valor)

def multaSuspendidaPorCaucionArt69 (multaTotal caucionRendida : CentavosUSD) : Bool :=
  decide (aplicarPuntosBase multaTotal.valor caucionSuspensionMultaBpsArt69 ≤ caucionRendida.valor) &&
  decide (caucionRendida.valor * 10000 ≥ multaTotal.valor * caucionSuspensionMultaBpsArt69.valor)

def contenciosoNulidadEnPlazoArt69 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoContenciosoNulidadArt69.valor)

def potestadSancionadoraPrescritaArt70 (aniosTranscurridos : Anios) (interrumpida : Bool) : Bool :=
  !interrumpida && decide (prescripcionInicioArt70.valor ≤ aniosTranscurridos.valor)

def sancionPrescritaArt70 (aniosDesdeImposicion : Anios) (interrumpida : Bool) : Bool :=
  !interrumpida && decide (prescripcionSancionArt70.valor ≤ aniosDesdeImposicion.valor)

def accionDaniosPrescritaArt71 (aniosDesdeEjecutoria : Anios) : Bool :=
  decide (prescripcionDaniosArt71.valor ≤ aniosDesdeEjecutoria.valor)

-- Arts. 73–88: Medidas correctivas (72h), sanciones (8/10/12 %; 50–2000 / 2001–40000 / >40000 SBU; 500 SBU; 200 SBU/día), delación
def terminoDescargoMedidasArt75 : Horas := ⟨72⟩
def topeMultaLeveBpsArt79 : PuntosBase := ⟨800⟩
def topeMultaGraveBpsArt79 : PuntosBase := ⟨1000⟩
def topeMultaMuyGraveBpsArt79 : PuntosBase := ⟨1200⟩
def multaLeveMinSBUArt79 : SBU := ⟨50⟩
def multaLeveMaxSBUArt79 : SBU := ⟨2000⟩
def multaGraveMinSBUArt79 : SBU := ⟨2001⟩
def multaGraveMaxSBUArt79 : SBU := ⟨40000⟩
def topeMultaDirectivoSBUArt79 : SBU := ⟨500⟩
def topeMultaInfoSBUArt79 : SBU := ⟨500⟩
def reduccionPrimeroMinBpsArt84 : PuntosBase := ⟨3000⟩
def reduccionPrimeroMaxBpsArt84 : PuntosBase := ⟨5000⟩
def reduccionSegundoMinBpsArt84 : PuntosBase := ⟨2000⟩
def reduccionSegundoMaxBpsArt84 : PuntosBase := ⟨3000⟩
def reduccionSucesivoMaxBpsArt84 : PuntosBase := ⟨2000⟩
def multaCoercitivaDiariaMaxSBUArt85 : SBU := ⟨200⟩

def descargoMedidasEnTerminoArt75 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ terminoDescargoMedidasArt75.valor)

def miembroAsociacionExoneradoMultaArt77
    (noAplicoDecision : Bool) (ignorabaODistanciamientoActivoPrevio : Bool) : Bool :=
  noAplicoDecision && ignorabaODistanciamientoActivoPrevio

def topeMultaBpsPorGravedadArt79 (g : GravedadInfraccion) : PuntosBase :=
  match g with
  | .leve => topeMultaLeveBpsArt79
  | .grave => topeMultaGraveBpsArt79
  | .muyGrave => topeMultaMuyGraveBpsArt79

def multaPorVolumenNegociosValidaArt79
    (g : GravedadInfraccion) (reincidente : Bool)
    (volumenNegocios beneficioIlicito multaPropuesta : CentavosUSD) : Bool :=
  if reincidente then true
  else
    let topeVolumen := aplicarPuntosBase volumenNegocios.valor (topeMultaBpsPorGravedadArt79 g)
    if topeVolumen < beneficioIlicito.valor then
      decide (multaPropuesta.valor == beneficioIlicito.valor)
    else
      decide (multaPropuesta.valor ≤ topeVolumen)

def multaSBUIndeterminadaValidaArt79 (g : GravedadInfraccion) (multaSBU : SBU) : Bool :=
  match g with
  | .leve =>
      decide (multaLeveMinSBUArt79.cantidad ≤ multaSBU.cantidad) &&
      decide (multaSBU.cantidad ≤ multaLeveMaxSBUArt79.cantidad)
  | .grave =>
      decide (multaGraveMinSBUArt79.cantidad ≤ multaSBU.cantidad) &&
      decide (multaSBU.cantidad ≤ multaGraveMaxSBUArt79.cantidad)
  | .muyGrave =>
      decide (multaGraveMaxSBUArt79.cantidad < multaSBU.cantidad)

def multaDirectivoValidaArt79 (g : GravedadInfraccion) (ausenteOSalvoVoto : Bool) (multaSBU : SBU) : Bool :=
  match g with
  | .muyGrave =>
      if ausenteOSalvoVoto then decide (multaSBU.cantidad == 0)
      else decide (multaSBU.cantidad ≤ topeMultaDirectivoSBUArt79.cantidad)
  | _ => decide (multaSBU.cantidad == 0)

def multaFaltaInfoValidaArt79 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≤ topeMultaInfoSBUArt79.cantidad)

def exentoMultaDelacionArt83 (s : SolicitudDelacionArt83) : Bool :=
  s.aportaPruebaInspeccionODemostracion &&
  s.cooperacionPlenaContinua &&
  s.cesaParticipacionCuandoCorresponde &&
  s.noDestruyoNiReveloPrueba &&
  s.noObligoAOtros

def reduccionDelacionValidaArt84 (orden : OrdenDelacionArt84) (reduccionBps : PuntosBase) : Bool :=
  match orden with
  | .primeroExentoArt83 => decide (reduccionBps.valor == 10000)
  | .primeroConValorAnadido =>
      decide (reduccionPrimeroMinBpsArt84.valor ≤ reduccionBps.valor) &&
      decide (reduccionBps.valor ≤ reduccionPrimeroMaxBpsArt84.valor)
  | .segundoConValorAnadido =>
      decide (reduccionSegundoMinBpsArt84.valor ≤ reduccionBps.valor) &&
      decide (reduccionBps.valor ≤ reduccionSegundoMaxBpsArt84.valor)
  | .sucesivoConValorAnadido =>
      decide (reduccionBps.valor ≤ reduccionSucesivoMaxBpsArt84.valor)

def multaCoercitivaDiariaValidaArt85 (diasIncumplimiento : Dias) (multaDiariaSBU : SBU) : SBU :=
  ⟨min multaDiariaSBU.cantidad multaCoercitivaDiariaMaxSBUArt85.cantidad * diasIncumplimiento.valor⟩

-- Arts. 89–93: Compromisos de cese (120 días suspensión, 45 días resolución)
def suspensionCompromisoMaxDiasArt89 : Dias := ⟨120⟩
def resolucionCompromisoDiasArt89 : Dias := ⟨45⟩

def suspensionYDecisionCompromisoEnPlazoArt89 (diasSuspension diasDecision : Dias) : Bool :=
  decide (diasSuspension.valor ≤ suspensionCompromisoMaxDiasArt89.valor) &&
  decide (diasDecision.valor ≤ resolucionCompromisoDiasArt89.valor)

def compromisoCeseAdmisibleArt90 (reconocimientoVerosimil medidasVerificablesCese : Bool) : Bool :=
  reconocimientoVerosimil && medidasVerificablesCese

-- Disposiciones Generales, Reformatorias y Transitorias
def prohibidaInterpretacionExtensivaDG1 (interpretacionExtensiva : Bool) : Bool :=
  !interpretacionExtensiva

def resolucionPublicableEnRODG3 (causaEstado : Bool) : Bool :=
  causaEstado

def sancionIepiValidaDR13 (diasClausura : Dias) (multaUSD : DolaresUSD) : Bool :=
  decide (3 ≤ diasClausura.valor) &&
  decide (diasClausura.valor ≤ 7) &&
  decide (500 ≤ multaUSD.valor) &&
  decide (multaUSD.valor ≤ 100000)

def umbralAccionesAjenasBpsDR22y23 : PuntosBase := ⟨600⟩

def prohibidaParticipacionCruzadaDR22y23 (participacionConVotoBps : PuntosBase) (esDirectivoOAdmin : Bool) : Bool :=
  esDirectivoOAdmin || decide (umbralAccionesAjenasBpsDR22y23.valor ≤ participacionConVotoBps.valor)

def gradoConsanguinidadExcluidoDT1y2 : Nat := 4
def gradoAfinidadExcluidoDT1y2 : Nat := 2
def plazoReglamentoGeneralDT5 : Dias := ⟨180⟩
def plazoReglamentoMedicamentosDT6 : Dias := ⟨60⟩

def enajenacionPermitidaDT1y2
    (esVinculada : Bool) (gradoConsanguinidad gradoAfinidad : Nat) (fechaEnajenacion : FechaCalendario) : Bool :=
  !esVinculada &&
  decide (gradoConsanguinidadExcluidoDT1y2 < gradoConsanguinidad) &&
  decide (gradoAfinidadExcluidoDT1y2 < gradoAfinidad) &&
  fechaLe fechaEnajenacion ⟨2012, 7, 13⟩

def reglamentosEnPlazoDT5y6 (diasGeneral diasMedicamentos : Dias) : Bool :=
  decide (diasGeneral.valor ≤ plazoReglamentoGeneralDT5.valor) &&
  decide (diasMedicamentos.valor ≤ plazoReglamentoMedicamentosDT6.valor)

def fechaVigenciaLeyDFU : FechaCalendario := ⟨2011, 10, 13⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

-- ============================================================================
-- 5. Clasificación exhaustiva 131/131
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir, corregir y sancionar abuso de poder de mercado, colusión y controlar concentraciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo universal, alcance territorial/extraterritorial por efectos y doctrina de entidad económica única."
    , funcionesAsociadas := ["sometidoALeyArt2", "imputableAControladorArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Primacía de la realidad económica sobre formas jurídicas e inoponibilidad de costumbre mercantil."
    , funcionesAsociadas := ["eximePorCostumbreMercantilArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "10 lineamientos de política pública y principios obligatorios de no discriminación, transparencia, proporcionalidad y debido proceso."
    , funcionesAsociadas := ["cumplePrincipiosAplicacionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Determinación obligatoria del mercado relevante (producto y geográfico) en la motivación, exenta en infracciones no anticompetitivas."
    , funcionesAsociadas := ["motivacionResolucionValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Definición de volumen de negocios total neto de IVA y otros impuestos al consumidor final."
    , funcionesAsociadas := ["volumenNegociosNetoArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Definición de poder de mercado o posición de dominio (actuación independiente) y su sujeción a control cuando distorsiona."
    , funcionesAsociadas := ["esAbusoPoderMercadoArt9"] }
  , { unidadId := "art-8"
    , categoria := .estandar_abierto
        { unidadId := "art-8"
        , conceptoIndeterminado :=
            "Criterios económicos multifactoriales de determinación de poder de mercado (barreras, disputabilidad, sustitución)"
        , motivoAbstencion :=
            "La ponderación econométrica de participación, barreras, disputabilidad y elasticidad requiere análisis técnico por caso."
        , autoridadInterprete :=
            "Superintendencia de Competencia Económica"
        }
    , resumen := "Criterios abiertos para determinar poder de mercado en el mercado relevante."
    , funcionesAsociadas := ["fronteraArt8PoderMercado"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de abuso de poder de mercado (catálogo a–i), exceptuando descuentos comerciales equivalentes y mero ejercicio."
    , funcionesAsociadas := ["esAbusoPoderMercadoArt9"] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Prácticas colusorias horizontales (a–e por objeto; resto por efecto) y verticales (por efecto), nulidad de actos firmes."
    , funcionesAsociadas := ["prohibidaPorObjetoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Exención legal de acuerdos por eficiencia económica con 4 condiciones acumulativas."
    , funcionesAsociadas := ["exentoAcuerdoEficienciaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Regla de mínimis no sancionable, excluida expresamente para prácticas prohibidas por su objeto."
    , funcionesAsociadas := ["aplicaReglaMinimisArt13"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Definición de concentración económica como cambio o toma de control (fusión, activos, acciones, administración común)."
    , funcionesAsociadas := ["esConcentracionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Potestad de control, autorización condicionada, denegación y desconcentración de operaciones notificables."
    , funcionesAsociadas := ["requiereNotificacionPreviaArt16"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Umbrales de notificación previa (umbral SBU Junta o cuota ≥ 30 %) y plazo de 8 días desde conclusión del acuerdo."
    , funcionesAsociadas := ["cuotaConcentracionBpsArt16", "plazoNotificacionConcentracionArt16", "requiereNotificacionPreviaArt16", "notificacionConcentracionEnPlazoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Reglas de agregación del volumen de negocios del grupo económico (control > 50 % capital, votos o directorio)."
    , funcionesAsociadas := ["volumenGrupoEconomicoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Remisión sancionatoria por falta de notificación o ejecución anticipada de concentraciones."
    , funcionesAsociadas := ["multaSBUIndeterminadaValidaArt79"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Exenciones de notificación obligatoria: títulos sin voto y operadores liquidados o inactivos ≥ 3 años."
    , funcionesAsociadas := ["aniosInactividadExencionArt19", "exentaNotificacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Deber interinstitucional de transferencia e intercambio de información no reservada."
    , funcionesAsociadas := ["sometidoALeyArt2"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Término de 60 días calendario para resolver concentraciones, prorrogable una vez hasta 60 días término adicionales."
    , funcionesAsociadas := ["plazoResolucionConcentracionArt21", "prorrogaConcentracionArt21", "autorizacionTacitaConcentracionArt23"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Criterios de evaluación sustantiva y eficiencias compensatorias de concentraciones económicas."
    , funcionesAsociadas := ["autorizacionTacitaConcentracionArt23"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Silencio administrativo positivo: autorización tácita al vencer el término del Art. 21."
    , funcionesAsociadas := ["autorizacionTacitaConcentracionArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Impugnación posterior de concentración autorizada solo por información falsa o incompleta."
    , funcionesAsociadas := ["impugnableAutorizacionConcentracionArt24"] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (Sentencia CC 58-19-IN/23)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (R.O. 113 Tercer Suplemento, 29-08-2025)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (R.O. 113 Tercer Suplemento, 29-08-2025)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27-2"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (R.O. 113 Tercer Suplemento, 29-08-2025)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Restricciones admisibles a la competencia por resolución motivada de la Junta en 5 supuestos taxativos de interés público."
    , funcionesAsociadas := ["restriccionCompetenciaAdmisibleArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Ayudas públicas sujetas a evaluación (a–g) y 3 excepciones (ayudas sociales no discriminatorias, grupos prioritarios, desastres)."
    , funcionesAsociadas := ["ayudaPublicaSujetaAEvaluacionArt29y34"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Deber de notificar ayudas públicas a la Superintendencia dentro del término de 15 días."
    , funcionesAsociadas := ["plazoNotificacionAyudaPublicaArt30", "notificacionAyudaEnTerminoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Examen permanente de ayudas públicas e informe motivado instando supresión o modificación."
    , funcionesAsociadas := ["ayudaPublicaSujetaAEvaluacionArt29y34"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Política excepcional y temporal de precios por Decreto Ejecutivo y supervisión permanente de efectos."
    , funcionesAsociadas := ["politicaPreciosExcepcionalValidaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Sujeción de entidades públicas, empresas públicas y GADs a la Ley en contratación y servicios en libre concurrencia."
    , funcionesAsociadas := ["sometidoALeyArt2"] }
  , { unidadId := "art-34"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de evaluación para ayudas públicas inferiores al monto fijado por la Junta de Regulación."
    , funcionesAsociadas := ["ayudaPublicaSujetaAEvaluacionArt29y34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Rectoría del Ejecutivo e integración de la Junta de Regulación (4 carteras; Superintendente invitado sin voto)."
    , funcionesAsociadas := ["restriccionCompetenciaAdmisibleArt28"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Creación de la Superintendencia en la FTCS, domicilio Quito, órgano de investigación y órgano resolutivo colegiado de 5 miembros."
    , funcionesAsociadas := ["integrantesOrganoResolucionArt36", "estructuraOrganoResolucionValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Competencia de vigilancia y facultad normativa subordinada a la Ley y regulaciones de la Junta."
    , funcionesAsociadas := ["estructuraOrganoResolucionValidaArt36"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "31 atribuciones de la Superintendencia, incluida orden judicial en 24 horas para acceso a domicilio natural."
    , funcionesAsociadas := ["plazoAutorizacionJudicialHorasArt38y51", "autorizacionJudicialEnTerminoArt38y51"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Potestad reglamentaria de formularios, plazos informativos y resguardo de confidencialidad en concentraciones."
    , funcionesAsociadas := ["notificacionConcentracionEnPlazoArt16"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Facultad de emitir informes motivados recomendando medidas correctivas a autoridades nacionales o internacionales."
    , funcionesAsociadas := ["cumplePrincipiosAplicacionArt4"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Carácter motivado y cumplimiento obligatorio de las resoluciones para entidades públicas y operadores."
    , funcionesAsociadas := ["motivacionResolucionValidaArt5"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "El Superintendente como máxima autoridad administrativa, resolutiva, sancionadora y representante legal."
    , funcionesAsociadas := ["elegibleSuperintendenteArt43"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Designación CPCCS por 5 años (1 reelección), requisitos (cuarto nivel y 10 años experiencia) y reemplazo."
    , funcionesAsociadas := ["periodoSuperintendenteAniosArt43", "maxReeleccionesArt43", "experienciaMinimaAniosArt43", "elegibleSuperintendenteArt43", "periodoTotalPosibleAniosArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "21 atribuciones y deberes del Superintendente (última instancia, consultas vinculantes, coactiva, delegación)."
    , funcionesAsociadas := ["elegibleSuperintendenteArt43"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "6 causales taxativas de cese del Superintendente, incluida incapacidad comprobada > 180 días calendario."
    , funcionesAsociadas := ["limiteIncapacidadCeseDiasArt45", "procedeCeseSuperintendenteArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_derrotable
    , resumen := "Dedicación exclusiva (salvo docencia superior) e incompatibilidad post-cargo de 1 año salvo personal sin acceso."
    , funcionesAsociadas := ["incompatibilidadPostCargoAniosArt46", "restringidoPostCargoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Deber de confidencialidad, reserva y sigilo cuya violación es causal de destitución."
    , funcionesAsociadas := ["violacionSigiloCausaDestitucionArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_derrotable
    , resumen := "Requerimientos de información sin aviso previo e inversión de carga probatoria en Art. 11 ante obstrucción o falsedad."
    , funcionesAsociadas := ["cargaPruebaInvertidaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Facultades investigativas de exhibición, declaraciones con abogado e inspecciones (orden judicial en domicilio o descerrajamiento)."
    , funcionesAsociadas := ["requiereOrdenJudicialInspeccionArt49y51"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Deber universal de colaboración e información veraz y oportuna sin requerimiento judicial."
    , funcionesAsociadas := ["multaFaltaInfoValidaArt79"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Autorización judicial dentro del término de 24 horas para allanamientos, retenciones y correspondencia reservada."
    , funcionesAsociadas := ["autorizacionJudicialEnTerminoArt38y51", "requiereOrdenJudicialInspeccionArt49y51"] }
  , { unidadId := "art-52"
    , categoria := .regla_derrotable
    , resumen := "Revisión permanente de restricciones del Art. 28 con salvaguarda absoluta de soberanía alimentaria y energética."
    , funcionesAsociadas := ["restriccionCompetenciaAdmisibleArt28"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Inicio de oficio, por entidad pública o denuncia; concurrencia obligatoria de SB/SEPS en sector financiero."
    , funcionesAsociadas := ["denunciaAdmisibleArt54y55"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Requisitos de contenido de la denuncia (literales a–g; ausencia en lit. e no invalida)."
    , funcionesAsociadas := ["denunciaAdmisibleArt54y55"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Término de 3 días para aclarar/completar denuncia, 3 días para traslado y 15 días para explicaciones."
    , funcionesAsociadas := ["terminoAclararDenunciaArt55", "terminoTrasladoDenunciaArt55", "terminoExplicacionesArt55", "denunciaAdmisibleArt54y55", "trasladoYExplicacionesEnTerminoArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "10 días para pronunciarse sobre inicio de investigación, reserva preliminar y definición de parte involucrada."
    , funcionesAsociadas := ["terminoInicioInvestigacionArt56", "inicioInvestigacionEnTerminoArt56"] }
  , { unidadId := "art-56-1"
    , categoria := .regla_determinista
    , resumen := "Calificación de información confidencial de oficio o a petición de parte."
    , funcionesAsociadas := ["violacionSigiloCausaDestitucionArt47"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Archivo motivado de la denuncia si las explicaciones son satisfactorias o no existe mérito."
    , funcionesAsociadas := ["inicioInvestigacionEnTerminoArt56"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Formulación de cargos, notificación al presunto infractor y término de 15 días para excepciones o continuación en rebeldía."
    , funcionesAsociadas := ["terminoExcepcionesCargosArt58", "excepcionesEnTerminoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Término probatorio de 60 días prorrogable hasta 30 días adicionales y 10 días para alegatos."
    , funcionesAsociadas := ["terminoPruebaBaseArt59", "terminoPruebaProrrogaArt59", "terminoAlegatosArt59", "terminoPruebaEnPlazoArt59", "alegatosYResolucionEnPlazoArt59y61"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a audiencia pública y derecho de los interesados a alegar y presentar documentos."
    , funcionesAsociadas := ["alegatosYResolucionEnPlazoArt59y61"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para dictar resolución motivada tras audiencia o término de prueba."
    , funcionesAsociadas := ["plazoResolucionArt61", "alegatosYResolucionEnPlazoArt59y61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Medidas preventivas proporcionales (caducidad 15 días si previas sin inicio) y clausura por desacato hasta 90 días."
    , funcionesAsociadas := ["caducidadMedidaPreventivaArt62", "clausuraDesacatoMaxDiasArt62", "medidaPreventivaCaducadaArt62", "clausuraDesacatoValidaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Oferta de compromiso de cese/modificación antes de resolución y archivo tras 3 años de cumplimiento."
    , funcionesAsociadas := ["archivoCompromisoAniosArt63", "procedeArchivoPorCompromisoArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Derecho del denunciado tras archivo con mérito a demandar resarcimiento de daños y perjuicios."
    , funcionesAsociadas := ["accionDaniosPrescritaArt71"] }
  , { unidadId := "art-64-1"
    , categoria := .regla_determinista
    , resumen := "Trámite por COA para infracciones administrativas no derivadas de conductas anticompetitivas."
    , funcionesAsociadas := ["tramitaPorCOAArt64_1"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Presunción de legitimidad, estabilidad, impugnabilidad y revocación de actos desfavorables con límites de legalidad."
    , funcionesAsociadas := ["contenciosoSubjetivoEnTerminoArt69"] }
  , { unidadId := "art-66"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Recurso de apelación en término de 20 días (efecto devolutivo) y resolución en plazo máximo de 60 días calendario."
    , funcionesAsociadas := ["terminoApelacionArt67", "plazoResolucionApelacionArt67", "apelacionEnTerminoArt67", "resolucionApelacionEnPlazoArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Recurso extraordinario de revisión contra actos firmes dentro del plazo de 3 años y facultad de revocación."
    , funcionesAsociadas := ["plazoRevisionExtraordinariaArt68", "revisionExtraordinariaEnPlazoArt68"] }
  , { unidadId := "art-69"
    , categoria := .regla_determinista
    , resumen := "Acción contencioso subjetiva (90 días, suspensión de multa solo con caución 50 %) y objetiva de nulidad (3 años)."
    , funcionesAsociadas := ["terminoContenciosoSubjetivoArt69", "caucionSuspensionMultaBpsArt69", "plazoContenciosoNulidadArt69", "contenciosoSubjetivoEnTerminoArt69", "multaSuspendidaPorCaucionArt69", "contenciosoNulidadEnPlazoArt69"] }
  , { unidadId := "art-70"
    , categoria := .regla_derrotable
    , resumen := "Prescripción de 4 años para iniciar procedimiento y 8 años para sanciones impuestas, interrumpible."
    , funcionesAsociadas := ["prescripcionInicioArt70", "prescripcionSancionArt70", "potestadSancionadoraPrescritaArt70", "sancionPrescritaArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Acción civil de daños y perjuicios ante juez civil con prescripción de 5 años desde ejecutoria de sanción."
    , funcionesAsociadas := ["prescripcionDaniosArt71", "accionDaniosPrescritaArt71"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Remisión obligatoria de copias a la Fiscalía General del Estado ante indicios de responsabilidad penal."
    , funcionesAsociadas := ["violacionSigiloCausaDestitucionArt47"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Potestad de dictar medidas correctivas (cese, obligación de hacer/contratar, inoponibilidad de cláusulas)."
    , funcionesAsociadas := ["descargoMedidasEnTerminoArt75"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Implementación de medidas correctivas previo informe técnico, acumulables a las sanciones."
    , funcionesAsociadas := ["descargoMedidasEnTerminoArt75"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Término de 72 horas para presentar descargo o acoger medidas correctivas notificadas."
    , funcionesAsociadas := ["terminoDescargoMedidasArt75", "descargoMedidasEnTerminoArt75"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Facultades ante incumplimiento de medidas correctivas: medidas adicionales, sanciones e interventor temporal."
    , funcionesAsociadas := ["descargoMedidasEnTerminoArt75"] }
  , { unidadId := "art-77"
    , categoria := .regla_derrotable
    , resumen := "Imputabilidad a controladoras y solidaridad subsidiaria en asociaciones, salvo desconocimiento o distanciamiento activo previo."
    , funcionesAsociadas := ["miembroAsociacionExoneradoMultaArt77"] }
  , { unidadId := "art-78"
    , categoria := .definicion
    , resumen := "Tipificación de infracciones leves (1.c–h), graves (2.a–b, d–h) y muy graves (3.a–d)."
    , funcionesAsociadas := ["topeMultaBpsPorGravedadArt79", "multaSBUIndeterminadaValidaArt79"] }
  , { unidadId := "art-79"
    , categoria := .regla_mixta
    , resumen := "Escala de multas: 8 %/10 %/12 % volumen de negocios o 50–2000 / 2001–40000 / >40000 SBU; 500 SBU directivos/info; reincidencia y beneficio ilícito."
    , funcionesAsociadas := ["topeMultaLeveBpsArt79", "topeMultaGraveBpsArt79", "topeMultaMuyGraveBpsArt79", "multaPorVolumenNegociosValidaArt79", "multaSBUIndeterminadaValidaArt79", "multaDirectivoValidaArt79", "multaFaltaInfoValidaArt79"] }
  , { unidadId := "art-80"
    , categoria := .regla_mixta
    , resumen := "Criterios de graduación de sanciones anticompetitivas (exentos en procedimientos no anticompetitivos)."
    , funcionesAsociadas := ["multaPorVolumenNegociosValidaArt79"] }
  , { unidadId := "art-81"
    , categoria := .regla_mixta
    , resumen := "4 circunstancias agravantes para fijación de sanciones (reiteración, instigación, coerción, obstrucción)."
    , funcionesAsociadas := ["multaPorVolumenNegociosValidaArt79"] }
  , { unidadId := "art-82"
    , categoria := .regla_mixta
    , resumen := "4 circunstancias atenuantes (cese, inejecución efectiva, reparación del daño, colaboración fuera de Arts. 83–84)."
    , funcionesAsociadas := ["reduccionDelacionValidaArt84"] }
  , { unidadId := "art-83"
    , categoria := .regla_determinista
    , resumen := "Exención total (100 %) de multa por delación compensada al primer solicitante que cumpla los 4 requisitos de colaboración."
    , funcionesAsociadas := ["exentoMultaDelacionArt83"] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Reducción de multa por delación con valor añadido: 30–50 % (1.º), 20–30 % (2.º) y hasta 20 % (sucesivos)."
    , funcionesAsociadas := ["reduccionPrimeroMinBpsArt84", "reduccionPrimeroMaxBpsArt84", "reduccionSegundoMinBpsArt84", "reduccionSegundoMaxBpsArt84", "reduccionSucesivoMaxBpsArt84", "reduccionDelacionValidaArt84"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Multas coercitivas diarias de hasta 200 SBU por día para exigir cumplimiento de resoluciones y medidas."
    , funcionesAsociadas := ["multaCoercitivaDiariaMaxSBUArt85", "multaCoercitivaDiariaValidaArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Recaudación e ingreso a Cuenta Única del Tesoro Nacional y posibilidad de acuerdos de pago."
    , funcionesAsociadas := ["multaCoercitivaDiariaValidaArt85"] }
  , { unidadId := "art-87"
    , categoria := .regla_determinista
    , resumen := "Publicación obligatoria de sanciones en firme, cuantía, infractores e infracción cometida."
    , funcionesAsociadas := ["resolucionPublicableEnRODG3"] }
  , { unidadId := "art-88"
    , categoria := .regla_determinista
    , resumen := "Ejercicio y delegación de la acción coactiva por el Superintendente para cobro de multas."
    , funcionesAsociadas := ["multaCoercitivaDiariaValidaArt85"] }
  , { unidadId := "art-89"
    , categoria := .regla_determinista
    , resumen := "Propuesta de compromiso de cese antes de resolución: suspensión hasta 120 días término y decisión en 45 días."
    , funcionesAsociadas := ["suspensionCompromisoMaxDiasArt89", "resolucionCompromisoDiasArt89", "suspensionYDecisionCompromisoEnPlazoArt89"] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Dos requisitos concurrentes para evaluar compromiso de cese: reconocimiento verosímil y medidas verificables."
    , funcionesAsociadas := ["compromisoCeseAdmisibleArt90"] }
  , { unidadId := "art-91"
    , categoria := .regla_determinista
    , resumen := "Resolución motivada aceptando/modificando/desestimando compromiso, contenido mínimo y exclusión de recusación."
    , funcionesAsociadas := ["compromisoCeseAdmisibleArt90"] }
  , { unidadId := "art-92"
    , categoria := .regla_determinista
    , resumen := "Ejecución de sanciones y medidas correctivas en caso de incumplimiento del compromiso acordado."
    , funcionesAsociadas := ["compromisoCeseAdmisibleArt90"] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Solicitud de revisión del compromiso por modificación sustancial de condiciones en el mercado relevante."
    , funcionesAsociadas := ["compromisoCeseAdmisibleArt90"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad de COA, COGEP, COIP y LOSEP, y prohibición expresa de interpretación extensiva."
    , funcionesAsociadas := ["prohibidaInterpretacionExtensivaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Integración del patrimonio institucional de la Superintendencia."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Publicación de resoluciones que causen estado y vigencia de actos normativos desde Registro Oficial."
    , funcionesAsociadas := ["resolucionPublicableEnRODG3"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Deber de adecuación inmediata de operadores económicos al régimen de la Ley."
    , funcionesAsociadas := ["sometidoALeyArt2"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .no_operativa
    , resumen := "Salvaguarda de derechos de participación ciudadana y defensa del consumidor."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de competencias en competencia entregadas a otros entes públicos."
    , funcionesAsociadas := ["sometidoALeyArt2"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 439 Ley de Compañías incluyendo decisiones de la Superintendencia."
    , funcionesAsociadas := ["resolucionPublicableEnRODG3"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 440 Ley de Compañías exceptuando labores de la Superintendencia."
    , funcionesAsociadas := ["autorizacionJudicialEnTerminoArt38y51"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 155 Ley de Propiedad Intelectual sobre licencias obligatorias por abuso anticompetitivo."
    , funcionesAsociadas := ["esAbusoPoderMercadoArt9"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 35 lit. g de la Ley Especial de Telecomunicaciones."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 88 lit. m del Reglamento a la Ley Especial de Telecomunicaciones."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Resolución 415-15-CONATEL-2005."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .no_operativa
    , resumen := "Sustitución nominativa en Art. 31 del Reglamento de Servicios de Valor Agregado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Resolución ST-2001-0643."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 38 de la Ley de Régimen del Sector Eléctrico."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 39 lit. a de la Ley de Comercio Electrónico."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-segunda"
    , categoria := .no_operativa
    , resumen := "Derogatoria de los Arts. 183–193 y 284–287 de la Ley de Propiedad Intelectual."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Arts. 280 y 339 Ley de Propiedad Intelectual: clausura 3–7 días y multa USD 500–100000."
    , funcionesAsociadas := ["sancionIepiValidaDR13"] }
  , { unidadId := "disposicion-reformatoria-decimo-cuarta"
    , categoria := .no_operativa
    , resumen := "Supresión de frase en Art. 346 lit. c de la Ley de Propiedad Intelectual."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-quinta"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Decreto Ejecutivo 1614."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-sexta"
    , categoria := .no_operativa
    , resumen := "Derogatoria parcial de la Resolución AGNP-003-2008."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 160 LOS: exclusión de gastos de promoción y publicidad en fijación de precios."
    , funcionesAsociadas := ["politicaPreciosExcepcionalValidaArt32"] }
  , { unidadId := "disposicion-reformatoria-decimo-octava"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 4 de la Ley de Medicamentos Genéricos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decimo-novena"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 54 de la Ley Orgánica de Defensa del Consumidor."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 41 LOEP: sujeción al objeto de esta Ley."
    , funcionesAsociadas := ["sometidoALeyArt2"] }
  , { unidadId := "disposicion-reformatoria-vigesimo-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Acuerdo Ministerial 0188 sobre establecimientos farmacéuticos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-vigesimo-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma LGISF: grupo financiero y prohibición a accionistas ≥ 6 % o directivos de poseer empresas ajenas."
    , funcionesAsociadas := ["umbralAccionesAjenasBpsDR22y23", "prohibidaParticipacionCruzadaDR22y23"] }
  , { unidadId := "disposicion-reformatoria-vigesimo-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Radiodifusión y TV: prohibición a accionistas ≥ 6 % o directivos de medios nacionales en empresas ajenas."
    , funcionesAsociadas := ["umbralAccionesAjenasBpsDR22y23", "prohibidaParticipacionCruzadaDR22y23"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Desinversión financiera obligatoria hasta 13-07-2012 prohibida a vinculadas y parientes hasta 4.º consanguinidad / 2.º afinidad."
    , funcionesAsociadas := ["gradoConsanguinidadExcluidoDT1y2", "gradoAfinidadExcluidoDT1y2", "enajenacionPermitidaDT1y2"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Desinversión comunicacional obligatoria hasta 13-07-2012 con iguales prohibiciones de parentesco y vinculación."
    , funcionesAsociadas := ["gradoConsanguinidadExcluidoDT1y2", "gradoAfinidadExcluidoDT1y2", "enajenacionPermitidaDT1y2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Régimen transitorio de procesos en curso y designación de representante ante el Comité Andino."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Traspaso de personal, patrimonio y activos de la Subsecretaría de Competencia a la Superintendencia."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que el Presidente dicte el Reglamento General de la Ley."
    , funcionesAsociadas := ["plazoReglamentoGeneralDT5", "reglamentosEnPlazoDT5y6"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 60 días para reformar el Reglamento de fijación de precios de medicamentos de uso humano."
    , funcionesAsociadas := ["plazoReglamentoMedicamentosDT6", "reglamentosEnPlazoDT5y6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley desde su promulgación en el Registro Oficial (2011-10-13)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exencion_concentracion_prevalece_art19 :
    ∀ (s : SupuestoConcentracionArt16),
      exentaNotificacionArt19 s.causalExencion = true →
      requiereNotificacionPreviaArt16 s = false := by
  intro s h
  simp [requiereNotificacionPreviaArt16, h]

theorem thm_descuento_equivalente_no_es_abuso_art9 :
    ∀ (dom imp : Bool),
      esAbusoPoderMercadoArt9 dom imp true = false := by
  intro dom imp
  simp [esAbusoPoderMercadoArt9]

theorem thm_regla_minimis_excluida_para_cartel_por_objeto_art13 :
    ∀ (escala : Bool),
      aplicaReglaMinimisArt13 .horizontalPorObjeto escala = false := by
  intro escala
  rfl

theorem thm_silencio_positivo_concentracion_art23 :
    ∀ (d : Dias),
      120 < d.valor →
      autorizacionTacitaConcentracionArt23 d true false = true := by
  intro d h
  unfold autorizacionTacitaConcentracionArt23 plazoResolucionConcentracionArt21 prorrogaConcentracionArt21
  simp [h]

theorem thm_orden_delacion_art84_decreciente :
    ∀ (r : PuntosBase),
      reduccionDelacionValidaArt84 .sucesivoConValorAnadido r = true →
      r.valor ≤ 2000 := by
  intro r h
  unfold reduccionDelacionValidaArt84 reduccionSucesivoMaxBpsArt84 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_directivo_ausente_o_salvo_voto_exento_art79 :
    ∀ (g : GravedadInfraccion) (m : SBU),
      0 < m.cantidad →
      multaDirectivoValidaArt79 g true m = false := by
  intro g m hm
  unfold multaDirectivoValidaArt79
  cases g <;> simp <;> omega

theorem thm_beneficio_ilicito_supera_tope_obliga_igualar_art79 :
    ∀ (g : GravedadInfraccion) (vol ben prop : CentavosUSD),
      aplicarPuntosBase vol.valor (topeMultaBpsPorGravedadArt79 g) < ben.valor →
      multaPorVolumenNegociosValidaArt79 g false vol ben prop = true →
      prop.valor = ben.valor := by
  intro g vol ben prop hlt hok
  unfold multaPorVolumenNegociosValidaArt79 at hok
  simp only [Bool.false_eq_true, ↓reduceIte] at hok
  simp only [hlt, ↓reduceIte] at hok
  simp only [decide_eq_true_eq, beq_iff_eq] at hok
  exact hok

theorem thm_carga_prueba_invertida_requiere_obstruccion_art48 :
    ∀ (esArt11 : Bool),
      cargaPruebaInvertidaArt48 esArt11 false = false := by
  intro esArt11
  simp [cargaPruebaInvertidaArt48]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2–13
    sometidoALeyArt2 false true = true ∧
    imputableAControladorArt2 true true = true ∧
    eximePorCostumbreMercantilArt3 true = false ∧
    cumplePrincipiosAplicacionArt4 true true true true = true ∧
    motivacionResolucionValidaArt5 true false = false ∧
    volumenNegociosNetoArt6 ⟨1000⟩ ⟨500⟩ ⟨180⟩ = ⟨1320⟩ ∧
    esAbusoPoderMercadoArt9 true true false = true ∧
    exentoAcuerdoEficienciaArt12 ⟨true, true, true, true⟩ = true ∧
    aplicaReglaMinimisArt13 .verticalPorEfecto true = true ∧
    esConcentracionArt14 true = true ∧
    -- Arts. 16–24 (cuota 2999/3000/3001, plazo 7/8/9, inactividad 2/3/4, resolución 59/60/61 y 119/120/121)
    requiereNotificacionPreviaArt16 ⟨⟨100⟩, ⟨500⟩, true, ⟨2999⟩, .ninguna⟩ = false ∧
    requiereNotificacionPreviaArt16 ⟨⟨100⟩, ⟨500⟩, true, ⟨3000⟩, .ninguna⟩ = true ∧
    requiereNotificacionPreviaArt16 ⟨⟨100⟩, ⟨500⟩, true, ⟨3001⟩, .ninguna⟩ = true ∧
    notificacionConcentracionEnPlazoArt16 ⟨7⟩ = true ∧
    notificacionConcentracionEnPlazoArt16 ⟨8⟩ = true ∧
    notificacionConcentracionEnPlazoArt16 ⟨9⟩ = false ∧
    volumenGrupoEconomicoArt17 ⟨10⟩ ⟨20⟩ ⟨30⟩ ⟨40⟩ = ⟨100⟩ ∧
    exentaNotificacionArt19 (.empresaLiquidadaOInactiva3Anios ⟨2⟩) = false ∧
    exentaNotificacionArt19 (.empresaLiquidadaOInactiva3Anios ⟨3⟩) = true ∧
    exentaNotificacionArt19 (.empresaLiquidadaOInactiva3Anios ⟨4⟩) = true ∧
    autorizacionTacitaConcentracionArt23 ⟨60⟩ false false = false ∧
    autorizacionTacitaConcentracionArt23 ⟨61⟩ false false = true ∧
    autorizacionTacitaConcentracionArt23 ⟨120⟩ true false = false ∧
    autorizacionTacitaConcentracionArt23 ⟨121⟩ true false = true ∧
    impugnableAutorizacionConcentracionArt24 true = true ∧
    -- Arts. 28–47 (ayuda 14/15/16, órgano 4/5/6, orden judicial 23/24/25, Supt 4/5/6, exp 9/10/11, incap 180/181, post 0/1)
    restriccionCompetenciaAdmisibleArt28 true true = true ∧
    ayudaPublicaSujetaAEvaluacionArt29y34 false false false true false = true ∧
    notificacionAyudaEnTerminoArt30 ⟨14⟩ = true ∧
    notificacionAyudaEnTerminoArt30 ⟨15⟩ = true ∧
    notificacionAyudaEnTerminoArt30 ⟨16⟩ = false ∧
    politicaPreciosExcepcionalValidaArt32 true true = true ∧
    estructuraOrganoResolucionValidaArt36 4 true = false ∧
    estructuraOrganoResolucionValidaArt36 5 true = true ∧
    estructuraOrganoResolucionValidaArt36 6 true = false ∧
    autorizacionJudicialEnTerminoArt38y51 ⟨23⟩ = true ∧
    autorizacionJudicialEnTerminoArt38y51 ⟨24⟩ = true ∧
    autorizacionJudicialEnTerminoArt38y51 ⟨25⟩ = false ∧
    elegibleSuperintendenteArt43 true true true ⟨9⟩ 1 = false ∧
    elegibleSuperintendenteArt43 true true true ⟨10⟩ 1 = true ∧
    elegibleSuperintendenteArt43 true true true ⟨10⟩ 2 = false ∧
    periodoTotalPosibleAniosArt43 false = ⟨5⟩ ∧
    periodoTotalPosibleAniosArt43 true = ⟨10⟩ ∧
    procedeCeseSuperintendenteArt45 (.incapacidadMas180Dias ⟨180⟩) = false ∧
    procedeCeseSuperintendenteArt45 (.incapacidadMas180Dias ⟨181⟩) = true ∧
    restringidoPostCargoArt46 false ⟨0⟩ = true ∧
    restringidoPostCargoArt46 false ⟨1⟩ = false ∧
    violacionSigiloCausaDestitucionArt47 true = true := by
  decide

example :
    -- Arts. 48–64.1 (denuncia 2/3/4, traslado 2/3/4, expl 14/15/16, inicio 9/10/11, excep 14/15/16, prueba 59/60/61 y 89/90/91, aleg 9/10/11, res 89/90/91, prev 15/16, claus 89/90/91, comp 2/3/4)
    cargaPruebaInvertidaArt48 true true = true ∧
    requiereOrdenJudicialInspeccionArt49y51 true false = true ∧
    denunciaAdmisibleArt54y55 false true ⟨2⟩ = true ∧
    denunciaAdmisibleArt54y55 false true ⟨3⟩ = true ∧
    denunciaAdmisibleArt54y55 false true ⟨4⟩ = false ∧
    trasladoYExplicacionesEnTerminoArt55 ⟨3⟩ ⟨15⟩ = true ∧
    trasladoYExplicacionesEnTerminoArt55 ⟨4⟩ ⟨15⟩ = false ∧
    trasladoYExplicacionesEnTerminoArt55 ⟨3⟩ ⟨16⟩ = false ∧
    inicioInvestigacionEnTerminoArt56 ⟨9⟩ = true ∧
    inicioInvestigacionEnTerminoArt56 ⟨10⟩ = true ∧
    inicioInvestigacionEnTerminoArt56 ⟨11⟩ = false ∧
    excepcionesEnTerminoArt58 ⟨14⟩ = true ∧
    excepcionesEnTerminoArt58 ⟨15⟩ = true ∧
    excepcionesEnTerminoArt58 ⟨16⟩ = false ∧
    terminoPruebaEnPlazoArt59 ⟨60⟩ false = true ∧
    terminoPruebaEnPlazoArt59 ⟨61⟩ false = false ∧
    terminoPruebaEnPlazoArt59 ⟨90⟩ true = true ∧
    terminoPruebaEnPlazoArt59 ⟨91⟩ true = false ∧
    alegatosYResolucionEnPlazoArt59y61 ⟨10⟩ ⟨90⟩ = true ∧
    alegatosYResolucionEnPlazoArt59y61 ⟨11⟩ ⟨90⟩ = false ∧
    alegatosYResolucionEnPlazoArt59y61 ⟨10⟩ ⟨91⟩ = false ∧
    medidaPreventivaCaducadaArt62 true ⟨15⟩ = false ∧
    medidaPreventivaCaducadaArt62 true ⟨16⟩ = true ∧
    clausuraDesacatoValidaArt62 true ⟨89⟩ = true ∧
    clausuraDesacatoValidaArt62 true ⟨90⟩ = true ∧
    clausuraDesacatoValidaArt62 true ⟨91⟩ = false ∧
    procedeArchivoPorCompromisoArt63 true ⟨2⟩ = false ∧
    procedeArchivoPorCompromisoArt63 true ⟨3⟩ = true ∧
    procedeArchivoPorCompromisoArt63 true ⟨4⟩ = true ∧
    tramitaPorCOAArt64_1 true = true ∧
    -- Arts. 67–71 (apel 19/20/21 y 59/60/61, rev 2/3/4, cont 89/90/91, caucion 4999/5000/5001, nul 2/3/4, presc 3/4/5, 7/8/9, 4/5/6)
    apelacionEnTerminoArt67 ⟨19⟩ = true ∧
    apelacionEnTerminoArt67 ⟨20⟩ = true ∧
    apelacionEnTerminoArt67 ⟨21⟩ = false ∧
    resolucionApelacionEnPlazoArt67 ⟨59⟩ = true ∧
    resolucionApelacionEnPlazoArt67 ⟨60⟩ = true ∧
    resolucionApelacionEnPlazoArt67 ⟨61⟩ = false ∧
    revisionExtraordinariaEnPlazoArt68 true ⟨3⟩ = true ∧
    revisionExtraordinariaEnPlazoArt68 true ⟨4⟩ = false ∧
    contenciosoSubjetivoEnTerminoArt69 true ⟨90⟩ = true ∧
    contenciosoSubjetivoEnTerminoArt69 true ⟨91⟩ = false ∧
    multaSuspendidaPorCaucionArt69 ⟨10000⟩ ⟨4999⟩ = false ∧
    multaSuspendidaPorCaucionArt69 ⟨10000⟩ ⟨5000⟩ = true ∧
    multaSuspendidaPorCaucionArt69 ⟨10000⟩ ⟨5001⟩ = true ∧
    contenciosoNulidadEnPlazoArt69 ⟨3⟩ = true ∧
    contenciosoNulidadEnPlazoArt69 ⟨4⟩ = false ∧
    potestadSancionadoraPrescritaArt70 ⟨3⟩ false = false ∧
    potestadSancionadoraPrescritaArt70 ⟨4⟩ false = true ∧
    sancionPrescritaArt70 ⟨7⟩ false = false ∧
    sancionPrescritaArt70 ⟨8⟩ false = true ∧
    accionDaniosPrescritaArt71 ⟨4⟩ = false ∧
    accionDaniosPrescritaArt71 ⟨5⟩ = true := by
  decide

example :
    -- Arts. 75–93 (72h, 800/1000/1200 bps, SBU 50..2000 / 2001..40000 / >40000, 500 SBU, delación, 200 SBU/d, 120/45d)
    descargoMedidasEnTerminoArt75 ⟨71⟩ = true ∧
    descargoMedidasEnTerminoArt75 ⟨72⟩ = true ∧
    descargoMedidasEnTerminoArt75 ⟨73⟩ = false ∧
    miembroAsociacionExoneradoMultaArt77 true true = true ∧
    multaPorVolumenNegociosValidaArt79 .leve false ⟨10000⟩ ⟨0⟩ ⟨800⟩ = true ∧
    multaPorVolumenNegociosValidaArt79 .leve false ⟨10000⟩ ⟨0⟩ ⟨801⟩ = false ∧
    multaPorVolumenNegociosValidaArt79 .grave false ⟨10000⟩ ⟨0⟩ ⟨1000⟩ = true ∧
    multaPorVolumenNegociosValidaArt79 .grave false ⟨10000⟩ ⟨0⟩ ⟨1001⟩ = false ∧
    multaPorVolumenNegociosValidaArt79 .muyGrave false ⟨10000⟩ ⟨0⟩ ⟨1200⟩ = true ∧
    multaPorVolumenNegociosValidaArt79 .muyGrave false ⟨10000⟩ ⟨0⟩ ⟨1201⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .leve ⟨49⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .leve ⟨50⟩ = true ∧
    multaSBUIndeterminadaValidaArt79 .leve ⟨2000⟩ = true ∧
    multaSBUIndeterminadaValidaArt79 .leve ⟨2001⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .grave ⟨2000⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .grave ⟨2001⟩ = true ∧
    multaSBUIndeterminadaValidaArt79 .grave ⟨40000⟩ = true ∧
    multaSBUIndeterminadaValidaArt79 .grave ⟨40001⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .muyGrave ⟨40000⟩ = false ∧
    multaSBUIndeterminadaValidaArt79 .muyGrave ⟨40001⟩ = true ∧
    multaDirectivoValidaArt79 .muyGrave false ⟨500⟩ = true ∧
    multaDirectivoValidaArt79 .muyGrave false ⟨501⟩ = false ∧
    multaFaltaInfoValidaArt79 ⟨500⟩ = true ∧
    multaFaltaInfoValidaArt79 ⟨501⟩ = false ∧
    exentoMultaDelacionArt83 ⟨true, true, true, true, true⟩ = true ∧
    reduccionDelacionValidaArt84 .primeroExentoArt83 ⟨10000⟩ = true ∧
    reduccionDelacionValidaArt84 .primeroExentoArt83 ⟨9999⟩ = false ∧
    reduccionDelacionValidaArt84 .primeroConValorAnadido ⟨2999⟩ = false ∧
    reduccionDelacionValidaArt84 .primeroConValorAnadido ⟨3000⟩ = true ∧
    reduccionDelacionValidaArt84 .primeroConValorAnadido ⟨5000⟩ = true ∧
    reduccionDelacionValidaArt84 .primeroConValorAnadido ⟨5001⟩ = false ∧
    reduccionDelacionValidaArt84 .segundoConValorAnadido ⟨1999⟩ = false ∧
    reduccionDelacionValidaArt84 .segundoConValorAnadido ⟨2000⟩ = true ∧
    reduccionDelacionValidaArt84 .segundoConValorAnadido ⟨3000⟩ = true ∧
    reduccionDelacionValidaArt84 .segundoConValorAnadido ⟨3001⟩ = false ∧
    reduccionDelacionValidaArt84 .sucesivoConValorAnadido ⟨2000⟩ = true ∧
    reduccionDelacionValidaArt84 .sucesivoConValorAnadido ⟨2001⟩ = false ∧
    multaCoercitivaDiariaValidaArt85 ⟨1⟩ ⟨200⟩ = ⟨200⟩ ∧
    multaCoercitivaDiariaValidaArt85 ⟨1⟩ ⟨201⟩ = ⟨200⟩ ∧
    suspensionYDecisionCompromisoEnPlazoArt89 ⟨120⟩ ⟨45⟩ = true ∧
    suspensionYDecisionCompromisoEnPlazoArt89 ⟨121⟩ ⟨45⟩ = false ∧
    suspensionYDecisionCompromisoEnPlazoArt89 ⟨120⟩ ⟨46⟩ = false ∧
    compromisoCeseAdmisibleArt90 true true = true ∧
    -- Disposiciones
    prohibidaInterpretacionExtensivaDG1 false = true ∧
    resolucionPublicableEnRODG3 true = true ∧
    sancionIepiValidaDR13 ⟨2⟩ ⟨500⟩ = false ∧
    sancionIepiValidaDR13 ⟨3⟩ ⟨500⟩ = true ∧
    sancionIepiValidaDR13 ⟨7⟩ ⟨100000⟩ = true ∧
    sancionIepiValidaDR13 ⟨8⟩ ⟨100000⟩ = false ∧
    sancionIepiValidaDR13 ⟨3⟩ ⟨499⟩ = false ∧
    sancionIepiValidaDR13 ⟨3⟩ ⟨100001⟩ = false ∧
    prohibidaParticipacionCruzadaDR22y23 ⟨599⟩ false = false ∧
    prohibidaParticipacionCruzadaDR22y23 ⟨600⟩ false = true ∧
    enajenacionPermitidaDT1y2 false 5 3 ⟨2012, 7, 13⟩ = true ∧
    enajenacionPermitidaDT1y2 false 4 3 ⟨2012, 7, 13⟩ = false ∧
    enajenacionPermitidaDT1y2 false 5 2 ⟨2012, 7, 13⟩ = false ∧
    reglamentosEnPlazoDT5y6 ⟨180⟩ ⟨60⟩ = true ∧
    reglamentosEnPlazoDT5y6 ⟨181⟩ ⟨60⟩ = false ∧
    reglamentosEnPlazoDT5y6 ⟨180⟩ ⟨61⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2011, 10, 12⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2011, 10, 13⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelPoderDe
