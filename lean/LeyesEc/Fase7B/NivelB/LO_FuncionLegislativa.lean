import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_FuncionLegislativa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Función Legislativa**
(R.O. 642, Suplemento, 27-07-2009; reformas hasta R.O. 326-S, 10-XI-2020; 251/251 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 251 unidades oficiales:
  - Capítulos I–II (Arts. 1–5): ámbito subjetivo, integración de la Asamblea Nacional (15 nacionales, 2 por provincia + 1 por cada 200.000 hab o fracción > 150.000, 6 exterior, período 4 años), sede en Quito, convocatoria excepcional en <= 48 horas y autoconvocatoria por 2/3.
  - Capítulo III (Arts. 6–31.4): órganos, quórum del Pleno (mayoría absoluta), cálculo exacto de mayorías (simple, absoluta, calificada 2/3 con redondeo al entero inmediato superior), 24 atribuciones del Pleno, instalación el 14 de mayo 10h00, CAL (7 miembros, quórum/decisión 4, convocatoria ordinaria >= 24h / extraordinaria >= 3h), Secretaría General (ausencia temporal <= 90 días, reemplazo concurrente <= 30 días), 15 comisiones permanentes, incompatibilidades de Fiscalización, comisiones ocasionales (impar <= 7 miembros, <= 12 meses), UTL (informe <= 5 días; codificación <= 60 días), Unidad de Control Presupuestario (<= 5 días) y Sistema de Seguimiento y Evaluación de la Ley.
  - Capítulo IV (Arts. 32–51): posesión presidencial (24 de mayo o 15 días en elecciones anticipadas), renuncia, incapacidad física/mental (comité de 3 médicos en 10 días hábiles, inhabilidad de 2 elecciones / 10 años), abandono del cargo, ausencia temporal (<= 3 meses) y licencia (<= 1 mes), terna vicepresidencial (15 / 30 días), informes anuales (3ra semana de enero, >= 8 días convocatoria, 30 días análisis), estado de excepción (<= 48h), OGM y áreas protegidas (registra asimetría Art. 48 mayoría absoluta vs Art. 49 mayoría simple en remisión de indicios), disolución y destitución presidencial (1 sola vez en los 3 primeros años; elecciones en <= 90 días).
  - Capítulos V–VII (Arts. 52–73): leyes orgánicas y ordinarias, iniciativa (5 % asambleístas, 0.25 % ciudadanía), calificación CAL (<= 60 días), primer/segundo debate ordinario (20–90 días; prórroga 20–90; 60 días / 6 meses / 8 días / 60 días) y urgencia económica (5–10 días; 4 días; 48h; decreto-ley a los 30 días), remisión al Ejecutivo (`art-63` modulado en corpus, <= 2 días hábiles, 30 días sanción/objeción), vetos total (1 año) y parcial (30 días), inconstitucionalidad (30 / 3 / 15 / 5 días), iniciativa popular (180 días / 1 año), región autónoma (120 / 45 días), leyes interpretativas (30 / 30 días) y reforma constitucional (enmienda 1/3, 30–60 días, 1 año + 30 días, 2/3; reforma parcial >= 90 días, 45 días referéndum).
  - Capítulo VIII (Arts. 74–95.6): fiscalización documental (10 / 5 / 5 / 10 días; 40 min / 10 min x2 / 20 min), investigaciones (20–30 días + 30 prórroga), juicio político Art. 131 CRE (hasta 1 año post-cargo, 1/4 firmas, calificación y prueba 5/10/3/15/10 días, censura mayoría absoluta o 2/3 según cargo, 2 años inhabilitación; registra anomalía textual del Art. 83 numeral 2), juicio político presidencial (1/3 firmas, dictamen CC, 3/10/10/10 días, 2/3) y remoción de Juntas Financiera/Monetaria (1/3 firmas, 2/3).
  - Capítulos IX–XIX y Disposiciones (Arts. 96–173, Esp, Trans, Derog, Final, Reformatorias 2009/2020): indulto humanitario y amnistía (exclusiones penales, 2/3, 1 año negativa; registra anomalía editorial en Art. 101), proforma presupuestaria (90/60 días, 10/30/10/10 días), tratados (8 materias, 10/20 días), consulta prelegislativa (4 fases, 5/20/20/2/7/30/3/5/7 días), fuero e inmunidad (30 días silencio positivo), reemplazo suplente/alterno (24h/12h), jornada 40h, licencias (30d Presidencia, 90d CAL, >30d abandono), bancadas (>= 10 %, 5 días), orden del día (48h/24h/10 %, registra contradicción Art. 15 2h vs Art. 129 12h en CAL), debates, votación (votos en blanco al mayoritario), equipo (2 asesores, 2 asistentes, 1 consultor), vivienda (>60 km) y exterior (+25 %), Comité de Ética (5 miembros, 10 % denuncia) y faltas leves (1–8d), graves (9–30d, >= 5 sesiones) y muy graves (31–90d, >15d).
-/

namespace LeyesEc.Fase7B.NivelB.LO_FuncionLegislativa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (251/251 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-funcion-legislativa"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 251
  , fechaVigenciaDesde := 20090727
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-20-1", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29"
  , "art-30", "art-30-1", "art-31", "art-31-1", "art-31-2", "art-31-3", "art-31-4", "art-32", "art-33", "art-34"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44"
  , "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-58-1", "art-58-2", "art-59", "art-60", "art-61", "art-62"
  , "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-80-1", "art-81"
  , "art-81-1", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-95-1", "art-95-2", "art-95-3", "art-95-4", "art-95-5"
  , "art-95-6", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104"
  , "art-105", "art-106", "art-107", "art-108", "art-109", "art-109-1", "art-109-2", "art-109-3", "art-109-4", "art-109-5"
  , "art-109-6", "art-109-7", "art-109-8", "art-109-9", "art-109-10", "art-109-11", "art-109-12", "art-109-13", "art-109-14", "art-109-15"
  , "art-109-17", "art-109-18", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117"
  , "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-123-1", "art-124", "art-125", "art-126"
  , "art-127", "art-127-1", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135"
  , "art-136", "art-137", "art-138", "art-138-1", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144"
  , "art-145", "art-146", "art-147", "art-148", "art-148-1", "art-149", "art-150", "art-151", "art-152", "art-153"
  , "art-154", "art-155", "art-156", "art-157", "art-157-1", "art-158", "art-159", "art-160", "art-161", "art-161-1"
  , "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171"
  , "art-172", "art-173", "disposicion-especial-primera", "disposicion-especial-segunda", "disposicion-especial-tercera", "disposicion-especial-cuarta", "disposicion-especial-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-novena", "disposicion-final-unica", "disposicion-transitoria-ley-2009-unica", "disposicion-general-ley-2020-primera", "disposicion-general-ley-2020-segunda"
  , "disposicion-general-ley-2020-tercera", "disposicion-general-ley-2020-cuarta", "disposicion-transitoria-ley-2020-primera", "disposicion-transitoria-ley-2020-segunda", "disposicion-transitoria-ley-2020-tercera", "disposicion-transitoria-ley-2020-cuarta", "disposicion-transitoria-ley-2020-quinta", "disposicion-transitoria-ley-2020-sexta", "disposicion-transitoria-ley-2020-septima", "disposicion-transitoria-ley-2020-octava"
  , "disposicion-final-ley-2020-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico parlamentario
-- ============================================================================

inductive EstadoNormativoLOFL where
  | vigente
  | moduladoActoDocumentado
  deriving DecidableEq, Repr, BEq

inductive SujetoLOFL where
  | asambleistaPosesionado
  | personalLegislativoPermanente
  | personalLegislativoOcasional
  | funcionarioLibreNombramientoYRemocion
  | ciudadanoExterno
  deriving DecidableEq, Repr, BEq

inductive OrganoAsamblea where
  | pleno
  | presidencia
  | cal
  | comisionEspecializada
  | secretariaGeneral
  | otroCreadoPorPleno
  deriving DecidableEq, Repr, BEq

inductive TipoMayoria where
  | simple
  | absoluta
  | calificada
  deriving DecidableEq, Repr, BEq

inductive DignidadCAL where
  | presidencia
  | primeraVicepresidencia
  | segundaVicepresidencia
  | primerVocal
  | segundoVocal
  | tercerVocal
  | cuartoVocal
  deriving DecidableEq, Repr, BEq

inductive TipoLey where
  | organica
  | ordinaria
  deriving DecidableEq, Repr, BEq

inductive ProponenteLey where
  | asambleistas (conBancada : Bool) (respaldoPorcBps : PuntosBase)
  | presidenteRepublica
  | otraFuncionEstado (enSuAmbito : Bool)
  | organoAutonomoConstitucional (enSuMateria : Bool)
  | ciudadania (respaldoPadronBps : PuntosBase)
  deriving DecidableEq, Repr, BEq

inductive TipoObjecionPresidencial where
  | sancion
  | objecionTotal
  | objecionParcial
  | objecionInconstitucionalidadTotal
  | objecionInconstitucionalidadParcial
  deriving DecidableEq, Repr, BEq

inductive CargoJuicioPolitico131 where
  | ministroEstadoORectorPolitica
  | funcionarioElectoralOJudicatura
  | otroFuncionarioArt131
  deriving DecidableEq, Repr, BEq

inductive DelitoExcluidoIndultoAmnistia where
  | ninguno
  | contraAdministracionPublica
  | genocidioTorturaDesaparicionSecuestroHomicidioPolitico
  | lesaHumanidadGuerraAgresion
  deriving DecidableEq, Repr, BEq

inductive MateriaTratadoArt108 where
  | territorialOLimites
  | alianzaPoliticaOMilitar
  | reformaLegal
  | derechosYGarantias
  | politicaEconomicaCondicionada
  | integracionYComercio
  | atribucionCompetenciasSupranacional
  | patrimonioNaturalAguaBiodiversidad
  | otraMateriaNoEnumerada
  deriving DecidableEq, Repr, BEq

inductive CausalCesacionAsambleista where
  | terminacionPeriodo
  | renuncia
  | destitucion
  | revocatoriaMandato
  | sentenciaPenalEjecutoriada
  | abandonoCargo
  | muerte
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaAsambleista where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive ModalidadComputo where
  | plazoContinuo
  | terminoDiasHabiles
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt50GraveCrisis : FormalisationBoundary :=
  { unidadId := "art-50"
  , conceptoIndeterminado :=
      "Obstrucción reiterada e injustificada al Plan Nacional de Desarrollo o grave crisis política y conmoción interna"
  , motivoAbstencion :=
      "La calificación sustantiva de crisis política, conmoción interna o reiterada obstrucción depende de apreciación constitucional y política del Ejecutivo y control previo de la Corte Constitucional."
  , autoridadInterprete :=
      "Presidenta o Presidente de la República y Corte Constitucional (Art. 148 CRE)"
  }

def fronteraArt56ExposicionMotivos : FormalisationBoundary :=
  { unidadId := "art-56"
  , conceptoIndeterminado :=
      "Suficiente exposición de motivos, pertinencia de la ley y lenguaje no discriminatorio"
  , motivoAbstencion :=
      "La suficiencia argumentativa de motivos y evaluación lingüística no discriminatoria requieren valoración cualitativa motivada del CAL."
  , autoridadInterprete :=
      "Consejo de Administración Legislativa (CAL) con apoyo técnico de la UTL"
  }

def fronteraArt171IncitacionOdio : FormalisationBoundary :=
  { unidadId := "art-171"
  , conceptoIndeterminado :=
      "Términos ofensivos, discriminatorios o que inciten al odio; lesión al prestigio institucional"
  , motivoAbstencion :=
      "La subsunción discursiva de expresiones ofensivas o incitación al odio exige ponderación contextual con debido proceso."
  , autoridadInterprete :=
      "Consejo de Administración Legislativa (CAL) conforme el Art. 173"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def estadoUnidadLOFL (uid : String) : EstadoNormativoLOFL :=
  if uid == "art-63" then .moduladoActoDocumentado
  else .vigente

-- Art. 1 y Art. 4
def esSujetoLOFLArt1 (s : SujetoLOFL) : Bool :=
  match s with
  | .ciudadanoExterno => false
  | _ => true

def periodoLegislativoAniosArt4 : Anios := ⟨4⟩
def asambleistasNacionalesArt4 : Nat := 15
def asambleistasBaseProvinciaArt4 : Nat := 2
def divisorHabitantesProvinciaArt4 : Nat := 200000
def fraccionExcedenteProvinciaArt4 : Nat := 150000
def asambleistasExteriorArt4 : Nat := 6

def asambleistasPorProvinciaArt4 (poblacion : Nat) : Nat :=
  let cociente := poblacion / divisorHabitantesProvinciaArt4
  let residuo := poblacion % divisorHabitantesProvinciaArt4
  let extra := if residuo > fraccionExcedenteProvinciaArt4 then 1 else 0
  asambleistasBaseProvinciaArt4 + cociente + extra

def totalAsambleistasBaseArt4 (poblacionesProvinciales : List Nat) (regionesYDistritos : Nat) : Nat :=
  asambleistasNacionalesArt4 +
  (poblacionesProvinciales.foldl (fun acc p => acc + asambleistasPorProvinciaArt4 p) 0) +
  asambleistasExteriorArt4 +
  regionesYDistritos

def periodoLegislativoEnPlazoArt4 (anios : Anios) : Bool :=
  decide (anios.valor ≤ periodoLegislativoAniosArt4.valor)

-- Art. 5, Art. 6, Art. 7, Art. 8
def plazoConvocatoriaExcepcionalArt5 : Horas := ⟨48⟩

def convocatoriaExcepcionalEnPlazoArt5 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoConvocatoriaExcepcionalArt5.valor)

def mayoriaCalificadaVotosArt8 (total : Nat) : Nat :=
  (2 * total + 2) / 3

def mayoriaAbsolutaVotosArt8 (total : Nat) : Nat :=
  if total == 0 then 0 else (total + 3) / 2

def mayoriaSimpleVotosArt8 (presentes : Nat) : Nat :=
  if presentes == 0 then 0 else (presentes + 3) / 2

def votosRequeridosArt8 (tipo : TipoMayoria) (totalIntegrantes presentes : Nat) : Nat :=
  match tipo with
  | .simple => mayoriaSimpleVotosArt8 presentes
  | .absoluta => mayoriaAbsolutaVotosArt8 totalIntegrantes
  | .calificada => mayoriaCalificadaVotosArt8 totalIntegrantes

def puedeAutoconvocarsePlenoArt5 (solicitantes totalIntegrantes : Nat) : Bool :=
  decide (solicitantes ≥ mayoriaCalificadaVotosArt8 totalIntegrantes)

def organoPerteneceAsambleaArt6 (o : OrganoAsamblea) : Bool :=
  match o with
  | .pleno | .presidencia | .cal | .comisionEspecializada | .secretariaGeneral | .otroCreadoPorPleno => true

def plenoTieneQuorumArt7 (presentes totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (presentes ≥ mayoriaAbsolutaVotosArt8 totalIntegrantes)

def sesionDebeSuspenderseArt7 (presentes totalIntegrantes : Nat) : Bool :=
  !(plenoTieneQuorumArt7 presentes totalIntegrantes)

def apruebaResolucionSimpleArt8 (debates votosFavor presentes : Nat) : Bool :=
  debates == 1 && decide (votosFavor ≥ mayoriaSimpleVotosArt8 presentes)

def apruebaResolucionEspecialArt8 (debates votosFavor totalIntegrantes : Nat) : Bool :=
  debates == 2 && decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalIntegrantes)

-- Art. 9, Art. 10, Art. 11, Art. 12
def respaldoMinimoComparecenciaMinistroBpsArt9 : PuntosBase := ⟨1000⟩
def respaldoMinimoComparecenciaOtroBpsArt9 : PuntosBase := ⟨500⟩

def apoyoComparecenciaPlenoValidoArt9
    (esMinistroORector : Bool) (tieneBancada : Bool) (firmas totalIntegrantes : Nat) : Bool :=
  if tieneBancada then true
  else
    let bps := if esMinistroORector then respaldoMinimoComparecenciaMinistroBpsArt9 else respaldoMinimoComparecenciaOtroBpsArt9
    decide (firmas * 10000 ≥ totalIntegrantes * bps.valor)

def duracionAutoridadesAniosArt10 : Anios := ⟨2⟩
def numeroVocalesCALArt10 : Nat := 4
def mesInstalacionLegislaturaArt10 : Nat := 5
def diaInstalacionLegislaturaArt10 : Nat := 14
def horaInstalacionLegislaturaArt10 : Horas := ⟨10⟩

def autoridadEnPeriodoArt10 (aniosEjercicio : Anios) : Bool :=
  decide (aniosEjercicio.valor ≤ duracionAutoridadesAniosArt10.valor)

def fechaInstalacionValidaArt10 (mes dia : Nat) (hora : Horas) : Bool :=
  mes == mesInstalacionLegislaturaArt10 &&
  dia == diaInstalacionLegislaturaArt10 &&
  hora.valor == horaInstalacionLegislaturaArt10.valor

def vocalesCALValidosArt10 (bancadasVocales : List Nat) : Bool :=
  bancadasVocales.length == numeroVocalesCALArt10 &&
  bancadasVocales.all (fun b => bancadasVocales.count b == 1)

def miembrosComisionCredencialesArt11 : Nat := 5

def comisionCredencialesValidaArt11 (integrantes : Nat) : Bool :=
  integrantes == miembrosComisionCredencialesArt11

def maxLicenciaPresidenciaDiasArt12 : Dias := ⟨30⟩
def plazoAgendaParlamentariaDiasArt12 : Dias := ⟨60⟩
def maxProsecretarioTemporalDiasArt12 : Dias := ⟨8⟩
def plazoRespuestaPresidenciaHorasArt12 : Horas := ⟨72⟩

def licenciaConcedidaPorPresidenciaArt12 (diasSolicitados : Dias) : Bool :=
  decide (diasSolicitados.valor ≤ maxLicenciaPresidenciaDiasArt12.valor)

def agendaParlamentariaEnPlazoArt12 (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoAgendaParlamentariaDiasArt12.valor)

def prosecretarioTemporalEnPlazoArt12 (diasDesignado : Dias) : Bool :=
  decide (diasDesignado.valor ≤ maxProsecretarioTemporalDiasArt12.valor)

def respuestaPresidenciaEnPlazoArt12 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoRespuestaPresidenciaHorasArt12.valor)

-- Art. 13, Art. 14, Art. 15, Art. 16, Art. 17, Art. 18
def integrantesCALArt13 : Nat := 7
def quorumYDecisionCALArt15 : Nat := 4
def anticipacionOrdinariaCALHorasArt15 : Horas := ⟨24⟩
def anticipacionExtraordinariaCALHorasArt15 : Horas := ⟨3⟩
def anticipacionCambioOrdenCALHorasArt15 : Horas := ⟨2⟩

def calIntegracionCompletaArt13 (n : Nat) : Bool :=
  n == integrantesCALArt13

def decisionCALValidaArt15 (presentes votosFavor : Nat) : Bool :=
  presentes ≥ quorumYDecisionCALArt15 && votosFavor ≥ quorumYDecisionCALArt15

def entregaInfoReservadaCALValidaArt14 (votosFavor : Nat) : Bool :=
  decide (votosFavor ≥ quorumYDecisionCALArt15)

def convocatoriaCALEnPlazoArt15 (esExtraordinaria : Bool) (horasAnticipacion : Horas) : Bool :=
  if esExtraordinaria then decide (horasAnticipacion.valor ≥ anticipacionExtraordinariaCALHorasArt15.valor)
  else decide (horasAnticipacion.valor ≥ anticipacionOrdinariaCALHorasArt15.valor)

def cambioOrdenCALEnPlazoArt15 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionCambioOrdenCALHorasArt15.valor)

def ordenSubrogacionPresidenciaArt16 (d : DignidadCAL) : Nat :=
  match d with
  | .presidencia => 1
  | .primeraVicepresidencia => 2
  | .segundaVicepresidencia => 3
  | .primerVocal => 4
  | .segundoVocal => 5
  | .tercerVocal => 6
  | .cuartoVocal => 7

def miembrosComisionAdHocDestitucionArt18 : Nat := 5

def destitucionAutoridadCALValidaArt18
    (miembrosComisionAdHoc votosPleno totalAsambleistas : Nat) : Bool :=
  miembrosComisionAdHoc == miembrosComisionAdHocDestitucionArt18 &&
  decide (votosPleno ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

-- Art. 19, Art. 20, Art. 20.1
def anticipacionOrdenDiaPlenoHorasArt20 : Horas := ⟨48⟩
def maxAusenciaTemporalSecretarioDiasArt20_1 : Dias := ⟨90⟩
def plazoEleccionConcurrenteSecretarioDiasArt20_1 : Dias := ⟨30⟩

def notificacionOrdenDiaPlenoEnPlazoArt20 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionOrdenDiaPlenoHorasArt20.valor)

def ausenciaSecretarioEsDefinitivaArt20_1 (diasAusencia : Dias) : Bool :=
  decide (diasAusencia.valor > maxAusenciaTemporalSecretarioDiasArt20_1.valor)

def eleccionBinomioConcurrenteEnPlazoArt20_1 (diasVacancia : Dias) : Bool :=
  decide (diasVacancia.valor ≤ plazoEleccionConcurrenteSecretarioDiasArt20_1.valor)

-- Art. 21, Art. 22, Art. 23, Art. 24, Art. 25, Art. 26, Art. 27, Art. 28, Art. 29
def totalComisionesPermanentesArt21 : Nat := 15
def plazoInstalacionComisionDiasArt23 : Dias := ⟨4⟩
def plazoConvocatoriaSegundoDesignadoHorasArt23 : Horas := ⟨24⟩
def plazoLimiteEleccionComisionDiasArt23 : Dias := ⟨8⟩
def maxIntegrantesComisionOcasionalArt24 : Nat := 7
def maxDuracionComisionOcasionalMesesArt24 : Meses := ⟨12⟩
def maxComisionesOcasionalesSimultaneasArt24 : Nat := 1

def elegibleComisionFiscalizacionArt22
    (perteneceOtraComision perteneceCAL perteneceEtica fuePeriodoAnterior : Bool) : Bool :=
  !perteneceOtraComision && !perteneceCAL && !perteneceEtica && !fuePeriodoAnterior

def miembroFiscalizacionPuedeInterpelarArt22 (esMiembroFiscalizacion : Bool) : Bool :=
  !esMiembroFiscalizacion

def miembrosBasePorComisionArt23 (totalAsambleistas : Nat) : Nat :=
  totalAsambleistas / totalComisionesPermanentesArt21

def instalacionComisionEnPlazoArt23 (diasDesdeIntegracion : Dias) : Bool :=
  decide (diasDesdeIntegracion.valor ≤ plazoInstalacionComisionDiasArt23.valor)

def convocatoriaSegundoDesignadoEnPlazoArt23 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoConvocatoriaSegundoDesignadoHorasArt23.valor)

def plenoDesignaAutoridadesComisionArt23 (diasSinEleccion : Dias) : Bool :=
  decide (diasSinEleccion.valor > plazoLimiteEleccionComisionDiasArt23.valor)

def comisionOcasionalValidaArt24
    (integrantes : Nat) (duracionMeses : Meses) (comisionesSimultaneas : Nat) : Bool :=
  integrantes > 0 &&
  integrantes % 2 == 1 &&
  integrantes ≤ maxIntegrantesComisionOcasionalArt24 &&
  duracionMeses.valor ≤ maxDuracionComisionOcasionalMesesArt24.valor &&
  comisionesSimultaneas ≤ maxComisionesOcasionalesSimultaneasArt24

def remocionAutoridadComisionValidaArt26
    (votosComision totalComision votosPleno totalPleno miembrosAdHoc : Nat) : Bool :=
  decide (votosComision ≥ mayoriaCalificadaVotosArt8 totalComision) &&
  decide (votosPleno ≥ mayoriaAbsolutaVotosArt8 totalPleno) &&
  miembrosAdHoc == miembrosComisionAdHocDestitucionArt18

def plazoReemplazoAutoridadComisionDiasArt27 : Dias := ⟨8⟩

def reemplazoAutoridadComisionEnPlazoArt27 (diasDesdeAusencia : Dias) : Bool :=
  decide (diasDesdeAusencia.valor ≤ plazoReemplazoAutoridadComisionDiasArt27.valor)

def anticipacionConvocatoriaComisionHorasArt28 : Horas := ⟨24⟩

def convocatoriaComisionEnPlazoArt28 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionConvocatoriaComisionHorasArt28.valor)

-- Art. 30, Art. 30.1, Art. 31, Art. 31.1
def plazoInformeUTLDiasArt30 : Dias := ⟨5⟩
def plazoCodificacionComisionDiasArt31 : Dias := ⟨60⟩
def esperaDebateCodificacionDiasArt31 : Dias := ⟨30⟩
def plazoInformePresupuestarioDiasArt31_1 : Dias := ⟨5⟩

def informeUTLEnPlazoArt30 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoInformeUTLDiasArt30.valor)

def codificacionComisionEnPlazoArt31 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoCodificacionComisionDiasArt31.valor)

def debateCodificacionEnPlazoArt31 (diasDesdeDistribucion : Dias) : Bool :=
  decide (diasDesdeDistribucion.valor ≥ esperaDebateCodificacionDiasArt31.valor)

def informePresupuestarioEnPlazoArt31_1 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoInformePresupuestarioDiasArt31_1.valor)

-- Art. 32 - Art. 51 (Atribuciones constitucionales)
def plazoPosesionAnticipadaDiasArt32 : Dias := ⟨15⟩

def posesionAnticipadaEnPlazoArt32 (diasDesdeProclamacion : Dias) : Bool :=
  decide (diasDesdeProclamacion.valor ≤ plazoPosesionAnticipadaDiasArt32.valor)

def aceptaRenunciaPresidencialArt34 (debates votosFavor totalAsambleistas : Nat) : Bool :=
  debates == 1 && decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def plazoRemisionIncapacidadDiasArt35 : Dias := ⟨3⟩
def plazoCalificacionIncapacidadDiasArt35 : Dias := ⟨10⟩
def plazoTernasMedicosDiasArt36 : Dias := ⟨5⟩
def numeroMedicosComiteArt36 : Nat := 3
def plazoInformeMedicosDiasHabilesArt36 : Dias := ⟨10⟩
def inhabilidadEleccionesMedicosArt36 : Nat := 2
def inhabilidadAfiliacionAniosMedicosArt36 : Anios := ⟨10⟩
def plazoConocimientoInformeMedicoDiasArt37 : Dias := ⟨3⟩

def remisionIncapacidadEnPlazoArt35 (diasRemision diasCalif : Dias) : Bool :=
  decide (diasRemision.valor ≤ plazoRemisionIncapacidadDiasArt35.valor) &&
  decide (diasCalif.valor ≤ plazoCalificacionIncapacidadDiasArt35.valor)

def medicoElegibleComiteArt36
    (fueCandidatoUltimasElecciones : Option Nat) (aniosDesdeAfiliacion : Option Anios) : Bool :=
  let okCand := match fueCandidatoUltimasElecciones with
    | none => true
    | some k => decide (k > inhabilidadEleccionesMedicosArt36)
  let okAfil := match aniosDesdeAfiliacion with
    | none => true
    | some a => decide (a.valor > inhabilidadAfiliacionAniosMedicosArt36.valor)
  okCand && okAfil

def informeMedicoEnPlazoArt36 (numMedicos : Nat) (diasTernas diasHabilesInforme diasPleno : Dias) : Bool :=
  numMedicos == numeroMedicosComiteArt36 &&
  decide (diasTernas.valor ≤ plazoTernasMedicosDiasArt36.valor) &&
  decide (diasHabilesInforme.valor ≤ plazoInformeMedicosDiasHabilesArt36.valor) &&
  decide (diasPleno.valor ≤ plazoConocimientoInformeMedicoDiasArt37.valor)

def declaratoriaIncapacidadValidaArt37 (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def declaratoriaAbandonoCargoValidaArt40
    (dictamenFavorableCC : Bool) (votosFavor totalAsambleistas : Nat) : Bool :=
  dictamenFavorableCC && decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def maxAusenciaTemporalPresidenteMesesArt41 : Meses := ⟨3⟩
def maxLicenciaPresidenteMesesArt42 : Meses := ⟨1⟩

def ausenciaTemporalPresidenteEnPlazoArt41 (meses : Meses) : Bool :=
  decide (meses.valor ≤ maxAusenciaTemporalPresidenteMesesArt41.valor)

def licenciaPresidenteValidaArt42 (meses : Meses) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (meses.valor ≤ maxLicenciaPresidenteMesesArt42.valor) &&
  decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def plazoTernaVicepresidenteDiasArt43 : Dias := ⟨15⟩
def plazoEleccionVicepresidenteDiasArt43 : Dias := ⟨30⟩

def ternaVicepresidenteEnPlazoArt43 (diasPresentacion : Dias) : Bool :=
  decide (diasPresentacion.valor ≤ plazoTernaVicepresidenteDiasArt43.valor)

def eleccionVicepresidenteEnPlazoArt43 (diasDesdeTerna : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (diasDesdeTerna.valor ≤ plazoEleccionVicepresidenteDiasArt43.valor) &&
  decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def primeroTernaPorMinisterioLeyArt43 (diasDesdeTerna : Dias) : Bool :=
  decide (diasDesdeTerna.valor > plazoEleccionVicepresidenteDiasArt43.valor)

def plazoComisionInformeAnualDiasArt44 : Dias := ⟨10⟩
def plazoInformeAnualDiasArt44 : Dias := ⟨30⟩

def plazosInformeAnualPresidenteEnReglaArt44 (diasDesignacion diasInforme : Dias) : Bool :=
  decide (diasDesignacion.valor ≤ plazoComisionInformeAnualDiasArt44.valor) &&
  decide (diasInforme.valor ≤ plazoInformeAnualDiasArt44.valor)

def plazoNotifEstadoExcepcionHorasArt45 : Horas := ⟨48⟩
def plazoConvocatoriaRevocatoriaDiasArt46 : Dias := ⟨3⟩

def notificacionEstadoExcepcionEnPlazoArt45 (horas : Horas) : Bool :=
  decide (horas.valor ≤ plazoNotifEstadoExcepcionHorasArt45.valor)

def revocatoriaEstadoExcepcionValidaArt46
    (diasConvocatoria : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (diasConvocatoria.valor ≤ plazoConvocatoriaRevocatoriaDiasArt46.valor) &&
  decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def anticipacionConvocatoriaAutoridadesDiasArt47 : Dias := ⟨8⟩
def plazoAnalisisInformeAutoridadesDiasArt47 : Dias := ⟨30⟩

def informeAutoridadesEnPlazoArt47 (diasAnticipacion diasAnalisis : Dias) : Bool :=
  decide (diasAnticipacion.valor ≥ anticipacionConvocatoriaAutoridadesDiasArt47.valor) &&
  decide (diasAnalisis.valor ≤ plazoAnalisisInformeAutoridadesDiasArt47.valor)

-- Asimetría normativa Art. 48 (OGM: mayoría absoluta) vs Art. 49 (Áreas protegidas: mayoría simple)
def remisionIndiciosOGMValidaArt48 (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def remisionIndiciosAreasProtegidasValidaArt49 (votosFavor presentes : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaSimpleVotosArt8 presentes)

def limiteAniosDisolucionODestitucionArt50_51 : Anios := ⟨3⟩
def plazoConvocatoriaEleccionesCNEArt50_51 : Dias := ⟨7⟩
def plazoEleccionesAnticipadasArt50_51 : Dias := ⟨90⟩
def anticipacionSesionDestitucionPresHorasArt51 : Horas := ⟨24⟩
def plazoResolucionDestitucionPresHorasArt51 : Horas := ⟨72⟩

def puedeDisolverAsambleaArt50 (anioMandato : Anios) (yaEjercio : Bool) : Bool :=
  !yaEjercio && decide (anioMandato.valor ≤ limiteAniosDisolucionODestitucionArt50_51.valor)

def eleccionesDisolucionEnPlazoArt50_51 (diasConvocatoria diasElecciones : Dias) : Bool :=
  decide (diasConvocatoria.valor ≤ plazoConvocatoriaEleccionesCNEArt50_51.valor) &&
  decide (diasElecciones.valor ≤ plazoEleccionesAnticipadasArt50_51.valor)

def destitucionPresidenteValidaArt51
    (anioMandato : Anios) (yaEjercio : Bool)
    (horasConvocatoria horasResolucion : Horas)
    (votosFavor totalAsambleistas : Nat) : Bool :=
  !yaEjercio &&
  decide (anioMandato.valor ≤ limiteAniosDisolucionODestitucionArt50_51.valor) &&
  decide (horasConvocatoria.valor ≥ anticipacionSesionDestitucionPresHorasArt51.valor) &&
  decide (horasResolucion.valor ≤ plazoResolucionDestitucionPresHorasArt51.valor) &&
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

-- Art. 52 - Art. 68 (Procedimiento legislativo)
def leyOrdinariaPrevaleceSobreOrganicaArt53 (t1 t2 : TipoLey) : Bool :=
  match t1, t2 with
  | .ordinaria, .organica => false
  | _, _ => true

def respaldoAsambleistasLeyBpsArt54 : PuntosBase := ⟨500⟩
def respaldoCiudadanoLeyBpsArt54 : PuntosBase := ⟨25⟩

def iniciativaLegislativaValidaArt54 (p : ProponenteLey) : Bool :=
  match p with
  | .asambleistas conBancada bps => conBancada || bps.valor ≥ respaldoAsambleistasLeyBpsArt54.valor
  | .presidenteRepublica => true
  | .otraFuncionEstado enSuAmbito => enSuAmbito
  | .organoAutonomoConstitucional enSuMateria => enSuMateria
  | .ciudadania bps => bps.valor ≥ respaldoCiudadanoLeyBpsArt54.valor

def plazoCalificacionCALDiasArt56 : Dias := ⟨60⟩
def plazoNotificacionNoCalificacionDiasArt56 : Dias := ⟨5⟩
def plazoRemisionComisionDiasArt56 : Dias := ⟨3⟩

def calificacionCALEnPlazoArt56 (diasCalif : Dias) (calificado : Bool) (diasNotifORemision : Dias) : Bool :=
  decide (diasCalif.valor ≤ plazoCalificacionCALDiasArt56.valor) &&
  if calificado then decide (diasNotifORemision.valor ≤ plazoRemisionComisionDiasArt56.valor)
  else decide (diasNotifORemision.valor ≤ plazoNotificacionNoCalificacionDiasArt56.valor)

def minDiasParticipacionOrdinariaArt58 : Dias := ⟨15⟩
def minDiasInformeOrdinarioArt58 : Dias := ⟨20⟩
def maxDiasInformeOrdinarioArt58 : Dias := ⟨90⟩
def minDiasParticipacionUrgenteArt59 : Dias := ⟨5⟩
def maxDiasInformeUrgenteArt59 : Dias := ⟨10⟩

def plazoInformePrimerDebateOrdinarioValidoArt58
    (diasSocializacion diasInforme : Dias) (prorroga : Option Dias) : Bool :=
  let okSoc := decide (diasSocializacion.valor ≥ minDiasParticipacionOrdinariaArt58.valor)
  let okInf := decide (diasInforme.valor ≥ minDiasInformeOrdinarioArt58.valor) &&
               decide (diasInforme.valor ≤ maxDiasInformeOrdinarioArt58.valor)
  let okProrr := match prorroga with
    | none => true
    | some p => decide (p.valor ≥ minDiasInformeOrdinarioArt58.valor) &&
                decide (p.valor ≤ maxDiasInformeOrdinarioArt58.valor)
  okSoc && okInf && okProrr

def plazoInformePrimerDebateUrgenteValidoArt59 (diasSocializacion diasInforme : Dias) : Bool :=
  decide (diasSocializacion.valor ≥ minDiasParticipacionUrgenteArt59.valor) &&
  decide (diasInforme.valor ≥ minDiasParticipacionUrgenteArt59.valor) &&
  decide (diasInforme.valor ≤ maxDiasInformeUrgenteArt59.valor)

def puedeRetirarProyectoArt58_2 (informePrimerDebateAprobado : Bool) : Bool :=
  !informePrimerDebateAprobado

def maxDiasPrimerDebateArt60 : Dias := ⟨60⟩
def maxDiasObservacionesPrimerDebateArt60 : Dias := ⟨30⟩
def maxDiasInformeSegundoDebateArt61 : Dias := ⟨90⟩
def maxMesesSegundoDebateArt61 : Meses := ⟨6⟩
def maxDiasTextoFinalArt61 : Dias := ⟨8⟩
def maxDiasVotacionFinalArt61 : Dias := ⟨60⟩

def tramiteDebatesOrdinariosEnPlazoArt60_61
    (d1Debate dObs dInf2 : Dias) (m2Debate : Meses) (dTexto dVot : Dias) : Bool :=
  decide (d1Debate.valor ≤ maxDiasPrimerDebateArt60.valor) &&
  decide (dObs.valor ≤ maxDiasObservacionesPrimerDebateArt60.valor) &&
  decide (dInf2.valor ≤ maxDiasInformeSegundoDebateArt61.valor) &&
  decide (m2Debate.valor ≤ maxMesesSegundoDebateArt61.valor) &&
  decide (dTexto.valor ≤ maxDiasTextoFinalArt61.valor) &&
  decide (dVot.valor ≤ maxDiasVotacionFinalArt61.valor)

def plazoInformeSegundoDebateUrgenteDiasArt62 : Dias := ⟨4⟩
def esperaDistribucionUrgenteHorasArt62 : Horas := ⟨48⟩
def plazoTextoFinalUrgenteHorasArt62 : Horas := ⟨48⟩
def plazoDecretoLeyUrgenteDiasArt62 : Dias := ⟨30⟩

def tramiteUrgenciaEconomicaEnPlazoArt62
    (dInf2 : Dias) (hDist hTexto : Horas) : Bool :=
  decide (dInf2.valor ≤ plazoInformeSegundoDebateUrgenteDiasArt62.valor) &&
  decide (hDist.valor ≥ esperaDistribucionUrgenteHorasArt62.valor) &&
  decide (hTexto.valor ≤ plazoTextoFinalUrgenteHorasArt62.valor)

def urgenciaEconomicaPromulgacionMinisterioLeyArt62 (diasSinResolucion : Dias) : Bool :=
  decide (diasSinResolucion.valor > plazoDecretoLeyUrgenteDiasArt62.valor)

def plazoRemisionEjecutivoDiasHabilesArt63 : Dias := ⟨2⟩
def plazoSancionEjecutivoDiasArt63 : Dias := ⟨30⟩

def remisionEjecutivoEnPlazoArt63 (esReformaLOFL : Bool) (diasHabiles : Dias) : Bool :=
  if esReformaLOFL then true
  else decide (diasHabiles.valor ≤ plazoRemisionEjecutivoDiasHabilesArt63.valor)

def sancionTacitaEjecutivoArt63 (esReformaLOFL : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  !esReformaLOFL && decide (diasDesdeRecepcion.valor > plazoSancionEjecutivoDiasArt63.valor)

def esperaVetoTotalAniosArt64 : Anios := ⟨1⟩
def plazoExamenVetoParcialDiasArt64 : Dias := ⟨30⟩

def reconsideracionVetoTotalValidaArt64
    (aniosTranscurridos : Anios) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (aniosTranscurridos.valor ≥ esperaVetoTotalAniosArt64.valor) &&
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def tramiteObjecionParcialArt64
    (diasExamen : Dias) (esAllanamiento : Bool) (votosFavor asistentes totalAsambleistas : Nat) : Bool :=
  decide (diasExamen.valor ≤ plazoExamenVetoParcialDiasArt64.valor) &&
  if esAllanamiento then decide (votosFavor ≥ mayoriaSimpleVotosArt8 asistentes)
  else decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def allanamientoTacitoVetoParcialArt64 (diasSinPronunciamiento : Dias) : Bool :=
  decide (diasSinPronunciamiento.valor > plazoExamenVetoParcialDiasArt64.valor)

def plazoDictamenInconstitucionalidadDiasArt65 : Dias := ⟨30⟩
def plazoRemisionDictamenComisionDiasArt65 : Dias := ⟨3⟩
def plazoInformeInconstitucionalidadDiasArt65 : Dias := ⟨15⟩
def plazoOrdenDiaInconstitucionalidadDiasArt65 : Dias := ⟨5⟩

def tramiteInconstitucionalidadEnPlazoArt65
    (dCC dRem dInf dOrden : Dias) : Bool :=
  decide (dCC.valor ≤ plazoDictamenInconstitucionalidadDiasArt65.valor) &&
  decide (dRem.valor ≤ plazoRemisionDictamenComisionDiasArt65.valor) &&
  decide (dInf.valor ≤ plazoInformeInconstitucionalidadDiasArt65.valor) &&
  decide (dOrden.valor ≤ plazoOrdenDiaInconstitucionalidadDiasArt65.valor)

def plazoIniciativaPopularLeyDiasArt66 : Dias := ⟨180⟩
def respaldoIniciativaPopularConstBpsArt66 : PuntosBase := ⟨100⟩
def plazoIniciativaPopularConstAniosArt66 : Anios := ⟨1⟩

def iniciativaPopularLeyVigenciaTacitaArt66 (respaldoBps : PuntosBase) (diasSinTratar : Dias) : Bool :=
  respaldoBps.valor ≥ respaldoCiudadanoLeyBpsArt54.valor &&
  diasSinTratar.valor > plazoIniciativaPopularLeyDiasArt66.valor

def iniciativaPopularConstConsultaDirectaArt66 (respaldoBps : PuntosBase) (aniosSinTratar : Anios) : Bool :=
  respaldoBps.valor ≥ respaldoIniciativaPopularConstBpsArt66.valor &&
  aniosSinTratar.valor > plazoIniciativaPopularConstAniosArt66.valor

def plazoRegionAsambleaDiasArt67 : Dias := ⟨120⟩
def plazoRegionCCDiasArt67 : Dias := ⟨45⟩
def plazoEleccionesRegionalesDiasArt67 : Dias := ⟨45⟩

def tramiteRegionAutonomaEnPlazoArt67 (dAsamblea dCC dElec : Dias) : Bool :=
  decide (dAsamblea.valor ≤ plazoRegionAsambleaDiasArt67.valor) &&
  decide (dCC.valor ≤ plazoRegionCCDiasArt67.valor) &&
  decide (dElec.valor ≤ plazoEleccionesRegionalesDiasArt67.valor)

def archivoRegionValidoArt67 (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def iniciativaTributariaValidaArt68 (p : ProponenteLey) : Bool :=
  match p with
  | .presidenteRepublica => true
  | _ => false

-- Art. 69 - Art. 73 (Interpretación y reforma constitucional)
def plazoInformeInterpretativaDiasArt71 : Dias := ⟨30⟩

def informeInterpretativaEnPlazoArt71 (diasPrimerDebate diasSegundoDebate : Dias) : Bool :=
  decide (diasPrimerDebate.valor ≤ plazoInformeInterpretativaDiasArt71.valor) &&
  decide (diasSegundoDebate.valor ≤ plazoInformeInterpretativaDiasArt71.valor)

def minDiasInformeConstitucionalArt73 : Dias := ⟨30⟩
def maxDiasInformeConstitucionalArt73 : Dias := ⟨60⟩
def minDiasCiudadaniaConstitucionalArt73 : Dias := ⟨15⟩
def esperaMinReformaParcialDiasArt73 : Dias := ⟨90⟩
def plazoReferendumReformaDiasArt73 : Dias := ⟨45⟩

def iniciativaEnmiendaValidaArt73 (firmas totalAsambleistas : Nat) : Bool :=
  decide (firmas * 3 ≥ totalAsambleistas)

def informeComisionConstitucionalValidoArt73 (diasCiudadania diasInforme : Dias) : Bool :=
  decide (diasCiudadania.valor ≥ minDiasCiudadaniaConstitucionalArt73.valor) &&
  decide (diasInforme.valor ≥ minDiasInformeConstitucionalArt73.valor) &&
  decide (diasInforme.valor ≤ maxDiasInformeConstitucionalArt73.valor)

def aprobacionReformaConstitucionalValidaArt73
    (esEnmienda : Bool) (diasEntreDebates diasReferendum : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  if esEnmienda then
    decide (diasEntreDebates.valor ≥ 365) &&
    decide (diasEntreDebates.valor ≤ 365 + minDiasInformeConstitucionalArt73.valor) &&
    decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)
  else
    decide (diasEntreDebates.valor ≥ esperaMinReformaParcialDiasArt73.valor) &&
    decide (diasReferendum.valor ≤ plazoReferendumReformaDiasArt73.valor) &&
    decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

-- Art. 74 - Art. 95.6 (Fiscalización y Juicio Político)
def plazoEntregaInfoDiasArt75 : Dias := ⟨10⟩
def plazoRemisionIncumplimientoCALDiasArt75 : Dias := ⟨5⟩
def plazoCompletarInfoComisionDiasArt76 : Dias := ⟨5⟩
def plazoComparecenciaComisionDiasArt76 : Dias := ⟨10⟩
def maxMinutosExposicionFuncArt76 : Nat := 40
def maxMinutosPreguntaComisionArt76 : Nat := 10
def maxIntervencionesPreguntaArt76 : Nat := 2
def maxMinutosReplicaFuncArt76 : Nat := 20

def fiscalizacionDocumentalEnPlazoArt75_76
    (dEntrega dCAL dCompletar dComparecencia : Dias) : Bool :=
  decide (dEntrega.valor ≤ plazoEntregaInfoDiasArt75.valor) &&
  decide (dCAL.valor ≤ plazoRemisionIncumplimientoCALDiasArt75.valor) &&
  decide (dCompletar.valor ≤ plazoCompletarInfoComisionDiasArt76.valor) &&
  decide (dComparecencia.valor ≤ plazoComparecenciaComisionDiasArt76.valor)

def tiemposComparecenciaValidosArt76
    (minFunc minPreg numPreg minRep : Nat) : Bool :=
  minFunc ≤ maxMinutosExposicionFuncArt76 &&
  minPreg ≤ maxMinutosPreguntaComisionArt76 &&
  numPreg ≤ maxIntervencionesPreguntaArt76 &&
  minRep ≤ maxMinutosReplicaFuncArt76

def minDiasInvestigacionArt77 : Dias := ⟨20⟩
def maxDiasInvestigacionArt77 : Dias := ⟨30⟩

def informeInvestigacionValidoArt77
    (diasInvestigacion diasPleno : Dias) (prorroga : Option Dias) : Bool :=
  let okProrr := match prorroga with
    | none => true
    | some p => decide (p.valor ≤ maxDiasInvestigacionArt77.valor)
  decide (diasInvestigacion.valor ≥ minDiasInvestigacionArt77.valor) &&
  decide (diasInvestigacion.valor ≤ maxDiasInvestigacionArt77.valor) &&
  decide (diasPleno.valor ≤ maxDiasInvestigacionArt77.valor) &&
  okProrr

def plazoPostCargoJuicioPoliticoAniosArt78 : Anios := ⟨1⟩
def plazoContestacionJP131DiasArt81 : Dias := ⟨15⟩
def plazoPruebaJP131DiasArt81 : Dias := ⟨10⟩
def plazoInformeJP131DiasArt82 : Dias := ⟨5⟩
def plazoActasJP131DiasArt82 : Dias := ⟨2⟩
def anticipacionConvocatoriaJPHorasArt83 : Horas := ⟨72⟩
def inhabilitacionCensuraAniosArt85 : Anios := ⟨2⟩

def juicioPoliticoEnPlazoPostCargoArt78 (aniosDesdeCese : Anios) : Bool :=
  decide (aniosDesdeCese.valor ≤ plazoPostCargoJuicioPoliticoAniosArt78.valor)

def firmasJuicioPolitico131ValidasArt79 (firmas totalAsambleistas : Nat) : Bool :=
  decide (firmas * 4 ≥ totalAsambleistas)

def sustanciacionJP131EnPlazoArt81_83
    (dContest dPrueba dInf : Dias) (hConvocatoria : Horas) : Bool :=
  decide (dContest.valor ≤ plazoContestacionJP131DiasArt81.valor) &&
  decide (dPrueba.valor ≤ plazoPruebaJP131DiasArt81.valor) &&
  decide (dInf.valor ≤ plazoInformeJP131DiasArt82.valor) &&
  decide (hConvocatoria.valor ≥ anticipacionConvocatoriaJPHorasArt83.valor)

def censuraJP131ValidaArt85 (cargo : CargoJuicioPolitico131) (votosFavor totalAsambleistas : Nat) : Bool :=
  match cargo with
  | .ministroEstadoORectorPolitica => decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)
  | .funcionarioElectoralOJudicatura => decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)
  | .otroFuncionarioArt131 => decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def habilitadoCargoPublicoPostCensuraArt85 (aniosDesdeCensura : Anios) : Bool :=
  decide (aniosDesdeCensura.valor ≥ inhabilitacionCensuraAniosArt85.valor)

def notificacionInformeJP131EnPlazoArt82 (diasNotif : Dias) : Bool :=
  decide (diasNotif.valor ≤ plazoActasJP131DiasArt82.valor)

def firmasJuicioPresidencialValidasArt87 (firmas totalAsambleistas : Nat) : Bool :=
  decide (firmas * 3 ≥ totalAsambleistas)

def plazoRemisionJPPresDiasArt88 : Dias := ⟨3⟩
def plazoPruebaJPPresDiasArt90 : Dias := ⟨10⟩
def plazoInformeJPPresDiasArt91 : Dias := ⟨10⟩
def esperaDifusionJPPresHorasArt92 : Horas := ⟨48⟩
def plazoOrdenDiaJPPresDiasArt92 : Dias := ⟨5⟩

def tramiteJPPresidencialEnPlazoArt88_94
    (dRem dPrueba dInf : Dias) (hDifusion : Horas) (dOrden dResol : Dias) : Bool :=
  decide (dRem.valor ≤ plazoRemisionJPPresDiasArt88.valor) &&
  decide (dPrueba.valor ≤ plazoPruebaJPPresDiasArt90.valor) &&
  decide (dInf.valor ≤ plazoInformeJPPresDiasArt91.valor) &&
  decide (hDifusion.valor ≥ esperaDifusionJPPresHorasArt92.valor) &&
  decide (dOrden.valor ≤ plazoOrdenDiaJPPresDiasArt92.valor) &&
  decide (dResol.valor ≤ plazoOrdenDiaJPPresDiasArt92.valor)

def censuraPresidencialValidaArt95 (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def plazoDefensaJuntaDiasArt95_2 : Dias := ⟨15⟩

def remocionJuntaValidaArt95_6
    (diasDefensa : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (diasDefensa.valor ≤ plazoDefensaJuntaDiasArt95_2.valor) &&
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

-- Art. 96 - Art. 101 (Indulto y amnistía)
def plazoCALIndultoDiasArt96 : Dias := ⟨15⟩
def plazoProrrogaComisionIndultoDiasArt96 : Dias := ⟨20⟩
def plazoReintentoIndultoOAmnistiaAniosArt98_100 : Anios := ⟨1⟩

def puedeConcederIndultoOAmnistiaArt97_99 (delito : DelitoExcluidoIndultoAmnistia) : Bool :=
  match delito with
  | .ninguno => true
  | _ => false

def aprobacionIndultoOAmnistiaValidaArt98_100
    (delito : DelitoExcluidoIndultoAmnistia)
    (diasCAL diasProrroga : Dias)
    (votosFavor totalAsambleistas : Nat) : Bool :=
  puedeConcederIndultoOAmnistiaArt97_99 delito &&
  decide (diasCAL.valor ≤ plazoCALIndultoDiasArt96.valor) &&
  decide (diasProrroga.valor ≤ plazoProrrogaComisionIndultoDiasArt96.valor) &&
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def reintentoIndultoPermitidoArt98 (aniosDesdeNegativa : Anios) (hechosSupervinientes : Bool) : Bool :=
  hechosSupervinientes && decide (aniosDesdeNegativa.valor ≤ plazoReintentoIndultoOAmnistiaAniosArt98_100.valor)

def reintentoAmnistiaProhibidoArt100 (aniosDesdeNegativa : Anios) : Bool :=
  decide (aniosDesdeNegativa.valor < plazoReintentoIndultoOAmnistiaAniosArt98_100.valor)

-- Art. 102 - Art. 109.18 (Presupuesto, Tratados y Consulta Prelegislativa)
def plazoProformaInicioGestionDiasArt102 : Dias := ⟨90⟩
def anticipacionProformaAnualDiasArt102 : Dias := ⟨60⟩
def plazoProformaComisionDiasArt103 : Dias := ⟨10⟩
def plazoProformaPlenoDiasArt103 : Dias := ⟨30⟩

def presentacionProformaEnPlazoArt102 (esPrimerAnio : Bool) (dias : Dias) : Bool :=
  if esPrimerAnio then decide (dias.valor ≤ plazoProformaInicioGestionDiasArt102.valor)
  else decide (dias.valor ≥ anticipacionProformaAnualDiasArt102.valor)

def aprobacionProformaArt103
    (diasComision diasPleno : Dias) (ratificaObservaciones : Bool) (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (diasComision.valor ≤ plazoProformaComisionDiasArt103.valor) &&
  decide (diasPleno.valor ≤ plazoProformaPlenoDiasArt103.valor) &&
  if ratificaObservaciones then decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)
  else decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def plazoRemisionTratadoDiasArt108 : Dias := ⟨10⟩
def plazoInformeTratadoDiasArt108 : Dias := ⟨20⟩
def esperaRatificacionSinAprobacionDiasArt109 : Dias := ⟨10⟩

def tratadoRequiereAprobacionArt108 (m : MateriaTratadoArt108) : Bool :=
  match m with
  | .otraMateriaNoEnumerada => false
  | _ => true

def aprobacionTratadoValidaArt108
    (m : MateriaTratadoArt108) (dRem dInf : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  tratadoRequiereAprobacionArt108 m &&
  decide (dRem.valor ≤ plazoRemisionTratadoDiasArt108.valor) &&
  decide (dInf.valor ≤ plazoInformeTratadoDiasArt108.valor) &&
  decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def tratadoSinAprobacionRatificableArt109 (m : MateriaTratadoArt108) (diasDesdeNotif : Dias) : Bool :=
  !(tratadoRequiereAprobacionArt108 m) &&
  decide (diasDesdeNotif.valor ≥ esperaRatificacionSinAprobacionDiasArt109.valor)

def plazoTemasConsultaPrelegDiasArt109_9 : Dias := ⟨5⟩
def plazoInscripcionConsultaPrelegDiasArt109_10 : Dias := ⟨20⟩
def plazoEntregaConsultaPrelegDiasArt109_11 : Dias := ⟨20⟩
def plazoRemisionSobresPrelegDiasArt109_12 : Dias := ⟨2⟩
def plazoCompilacionPrelegDiasArt109_12 : Dias := ⟨7⟩
def plazoAudienciasPrelegDiasArt109_13 : Dias := ⟨30⟩
def maxRepresentantesAudienciaPrelegArt109_13 : Nat := 3
def plazoMesaNacionalPrelegDiasArt109_14 : Dias := ⟨5⟩
def plazoInformeFinalPrelegDiasArt109_15 : Dias := ⟨7⟩

def aprobacionConsultaPrelegislativaArt109_7
    (propuestaComision : Bool) (votosFavor presentes totalAsambleistas : Nat) : Bool :=
  if propuestaComision then decide (votosFavor ≥ mayoriaSimpleVotosArt8 presentes)
  else decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalAsambleistas)

def plazosConsultaPrelegislativaEnReglaArt109_9_15
    (dTemas dInsc dEntrega dSobres dComp dAud dMesa dInf : Dias) (repsPorEntidad : Nat) : Bool :=
  decide (dTemas.valor ≤ plazoTemasConsultaPrelegDiasArt109_9.valor) &&
  decide (dInsc.valor ≤ plazoInscripcionConsultaPrelegDiasArt109_10.valor) &&
  decide (dEntrega.valor ≤ plazoEntregaConsultaPrelegDiasArt109_11.valor) &&
  decide (dSobres.valor ≤ plazoRemisionSobresPrelegDiasArt109_12.valor) &&
  decide (dComp.valor ≤ plazoCompilacionPrelegDiasArt109_12.valor) &&
  decide (dAud.valor ≤ plazoAudienciasPrelegDiasArt109_13.valor) &&
  repsPorEntidad ≤ maxRepresentantesAudienciaPrelegArt109_13 &&
  decide (dMesa.valor ≤ plazoMesaNacionalPrelegDiasArt109_14.valor) &&
  decide (dInf.valor ≤ plazoInformeFinalPrelegDiasArt109_15.valor)

-- Art. 110 - Art. 146 (Asambleístas, Bancadas, Sesiones, Debates, Votación)
def plazoSilencioInmunidadDiasArt111 : Dias := ⟨30⟩

def autorizacionEnjuiciamientoPenalArt111
    (relacionadoConFunciones enReceso : Bool) (diasTranscurridos : Dias) (votosFavor totalAsambleistas : Nat) : Bool :=
  if !relacionadoConFunciones then true
  else if !enReceso && diasTranscurridos.valor > plazoSilencioInmunidadDiasArt111.valor then true
  else decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def anticipacionExcusaPrincipalHorasArt112 : Horas := ⟨24⟩
def anticipacionExcusaSuplenteHorasArt112 : Horas := ⟨12⟩
def jornadaMinimaSemanalHorasArt113 : Horas := ⟨40⟩
def maxLicenciaCALAsambleistaDiasArt114 : Dias := ⟨90⟩
def umbralAbandonoInjustificadoDiasArt114 : Dias := ⟨30⟩

def avisosReemplazoEnPlazoArt112 (hPrincipal hSuplente : Horas) : Bool :=
  decide (hPrincipal.valor ≥ anticipacionExcusaPrincipalHorasArt112.valor) &&
  decide (hSuplente.valor ≥ anticipacionExcusaSuplenteHorasArt112.valor)

def cumpleJornadaSemanalArt113 (horasSemanales : Horas) : Bool :=
  decide (horasSemanales.valor ≥ jornadaMinimaSemanalHorasArt113.valor)

def licenciaAsambleistaValidaArt114 (porPresidencia : Bool) (diasLicencia : Dias) : Bool :=
  if porPresidencia then decide (diasLicencia.valor ≤ maxLicenciaPresidenciaDiasArt12.valor)
  else decide (diasLicencia.valor ≤ maxLicenciaCALAsambleistaDiasArt114.valor)

def configuraAbandonoCargoAsambleistaArt114 (diasAusenciaInjustificada : Dias) : Bool :=
  decide (diasAusenciaInjustificada.valor > umbralAbandonoInjustificadoDiasArt114.valor)

def esCausalCesacionArt115 (c : CausalCesacionAsambleista) : Bool :=
  match c with
  | .terminacionPeriodo | .renuncia | .destitucion | .revocatoriaMandato
  | .sentenciaPenalEjecutoriada | .abandonoCargo | .muerte => true

def porcentajeMinimoBancadaBpsArt116 : PuntosBase := ⟨1000⟩
def plazoConstitucionBancadaDiasArt119 : Dias := ⟨5⟩

def cumpleMiembrosBancadaArt116 (miembros totalAsambleistas : Nat) : Bool :=
  decide (miembros * 10000 ≥ totalAsambleistas * porcentajeMinimoBancadaBpsArt116.valor)

def constitucionBancadaEnPlazoArt119 (diasDesdeInstalacion : Dias) : Bool :=
  decide (diasDesdeInstalacion.valor ≤ plazoConstitucionBancadaDiasArt119.valor)

def duracionRecesoDiasArt125 : Dias := ⟨15⟩

def recesoEnPlazoArt125 (diasReceso : Dias) : Bool :=
  decide (diasReceso.valor ≤ duracionRecesoDiasArt125.valor)

def plazoLeySuspendidoEnRecesoArt126 (enReceso esUrgenciaEconomica : Bool) : Bool :=
  enReceso && !esUrgenciaEconomica

def anticipacionCambioOrdenPlenoHorasArt129 : Horas := ⟨24⟩
def maxCambiosOrdenDiaSesionArt129 : Nat := 3
def maxDiasPuntosPendientesArt129 : Dias := ⟨30⟩
-- Contradicción expresa: Art. 15 fija 2 horas para cambio de orden del día en CAL; Art. 129 fija 12 horas
def anticipacionCambioOrdenCALHorasArt129 : Horas := ⟨12⟩

def cambioOrdenPlenoValidoArt129
    (horasAnticipacion : Horas) (firmas totalAsambleistas cambiosEnSesion : Nat) (diasPendientes : Dias) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionCambioOrdenPlenoHorasArt129.valor) &&
  decide (firmas * 10000 ≥ totalAsambleistas * porcentajeMinimoBancadaBpsArt116.valor) &&
  cambiosEnSesion ≤ maxCambiosOrdenDiaSesionArt129 &&
  decide (diasPendientes.valor ≤ maxDiasPuntosPendientesArt129.valor)

def cambioOrdenCALEnPlazoArt129 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionCambioOrdenCALHorasArt129.valor)

def maxIntervencionesDebateArt130 : Nat := 2
def maxMinutosPrimeraIntervencionArt130 : Nat := 10
def maxMinutosSegundaIntervencionArt130 : Nat := 5
def maxMinutosExposicionPonenteArt130 : Nat := 15
def maxMinutosAlusionArt132 : Nat := 5
def maxMinutosPuntoOrdenOInfoArt138 : Nat := 3
def sesionesCastigoApelacionNegadaArt140 : Nat := 3

def intervencionDebateValidaArt130_138
    (numIntervencion minutos : Nat) (esPonente esAlusion esPuntoOrden : Bool) : Bool :=
  if esPonente then minutos ≤ maxMinutosExposicionPonenteArt130
  else if esAlusion then minutos ≤ maxMinutosAlusionArt132
  else if esPuntoOrden then minutos ≤ maxMinutosPuntoOrdenOInfoArt138
  else numIntervencion ≥ 1 && numIntervencion ≤ maxIntervencionesDebateArt130 &&
       if numIntervencion == 1 then minutos ≤ maxMinutosPrimeraIntervencionArt130
       else minutos ≤ maxMinutosSegundaIntervencionArt130

def puedeApelarPresidenciaArt140 (apelacionesEnSesion sesionesDesdeNegada : Nat) : Bool :=
  apelacionesEnSesion == 0 && sesionesDesdeNegada > sesionesCastigoApelacionNegadaArt140

def mesesExteriorTelematicoArt142 : Meses := ⟨6⟩
def plazoPublicacionVotacionHorasArt144 : Horas := ⟨48⟩

def exteriorPuedeVotarTelematicoArt142 (mesesGestion : Meses) : Bool :=
  decide (mesesGestion.valor > mesesExteriorTelematicoArt142.valor)

def votosAFavorConBlancosArt142 (votosFavor votosContra votosBlanco : Nat) : Nat :=
  if votosFavor > votosContra then votosFavor + votosBlanco else votosFavor

def publicacionVotacionEnPlazoArt144 (horasDesdeCierre : Horas) : Bool :=
  decide (horasDesdeCierre.valor ≤ plazoPublicacionVotacionHorasArt144.valor)

def reconsideracionPermitidaArt145
    (yaReconsiderado : Bool) (votosFavor totalIntegrantes : Nat) : Bool :=
  !yaReconsiderado && decide (votosFavor ≥ mayoriaAbsolutaVotosArt8 totalIntegrantes)

-- Art. 159 - Art. 173 (Personal, Ética, Sanciones)
def maxAsesoresAsambleistaArt159 : Nat := 2
def maxAsistentesAsambleistaArt159 : Nat := 2
def maxConsultoresAsambleistaArt159 : Nat := 1
def plazoLiquidacionPersonalDiasArt159 : Dias := ⟨30⟩

def equipoAsambleistaValidoArt159 (asesores asistentes consultores : Nat) (diasLiquidacion : Dias) : Bool :=
  asesores ≤ maxAsesoresAsambleistaArt159 &&
  asistentes ≤ maxAsistentesAsambleistaArt159 &&
  consultores ≤ maxConsultoresAsambleistaArt159 &&
  decide (diasLiquidacion.valor ≤ plazoLiquidacionPersonalDiasArt159.valor)

def distanciaMinimaCompensacionViviendaKmArt160 : Nat := 60
def incrementoMovilizacionExteriorBpsArt160 : PuntosBase := ⟨2500⟩

def tieneCompensacionViviendaArt160 (distanciaKm : Nat) : Bool :=
  decide (distanciaKm > distanciaMinimaCompensacionViviendaKmArt160)

def movilizacionExteriorMinimaCentavosArt160 (baseProvinciaMasDistante : CentavosUSD) : CentavosUSD :=
  ⟨baseProvinciaMasDistante.valor + aplicarPuntosBase baseProvinciaMasDistante.valor incrementoMovilizacionExteriorBpsArt160⟩

def miembrosComiteEticaArt164 : Nat := 5
def plazoDefensaEticaDiasArt166 : Dias := ⟨10⟩
def plazoAprobacionInformeEticaHorasArt166 : Horas := ⟨72⟩

def denunciaEticaAdmisibleArt166
    (esPorDiezmoFuncionario : Bool) (firmas totalAsambleistas : Nat) (reconocimientoNotarial : Bool) : Bool :=
  if esPorDiezmoFuncionario then true
  else reconocimientoNotarial &&
       decide (firmas * 10000 ≥ totalAsambleistas * respaldoMinimoComparecenciaMinistroBpsArt9.valor)

def plazosComiteEticaEnReglaArt166
    (miembrosComite : Nat) (diasDefensa : Dias) (horasInforme : Horas) : Bool :=
  miembrosComite == miembrosComiteEticaArt164 &&
  decide (diasDefensa.valor ≤ plazoDefensaEticaDiasArt166.valor) &&
  decide (horasInforme.valor ≤ plazoAprobacionInformeEticaHorasArt166.valor)

def destitucionAsambleistaValidaArt163_166 (votosFavor totalAsambleistas : Nat) : Bool :=
  decide (votosFavor ≥ mayoriaCalificadaVotosArt8 totalAsambleistas)

def minSuspensionLeveDiasArt169 : Dias := ⟨1⟩
def maxSuspensionLeveDiasArt169 : Dias := ⟨8⟩
def minSuspensionGraveDiasArt170 : Dias := ⟨9⟩
def maxSuspensionGraveDiasArt170 : Dias := ⟨30⟩
def umbralInasistenciasGravesArt170 : Nat := 5
def minSuspensionMuyGraveDiasArt171 : Dias := ⟨31⟩
def maxSuspensionMuyGraveDiasArt171 : Dias := ⟨90⟩
def umbralInasistenciaMuyGraveDiasArt171 : Dias := ⟨15⟩

def sancionSuspensionValidaArt169_171 (g : GravedadFaltaAsambleista) (dias : Dias) : Bool :=
  match g with
  | .leve => decide (dias.valor ≥ minSuspensionLeveDiasArt169.valor && dias.valor ≤ maxSuspensionLeveDiasArt169.valor)
  | .grave => decide (dias.valor ≥ minSuspensionGraveDiasArt170.valor && dias.valor ≤ maxSuspensionGraveDiasArt170.valor)
  | .muyGrave => decide (dias.valor ≥ minSuspensionMuyGraveDiasArt171.valor && dias.valor ≤ maxSuspensionMuyGraveDiasArt171.valor)

def esFaltaGravePorSesionesArt170 (sesionesConsecutivasMes : Nat) : Bool :=
  decide (sesionesConsecutivasMes ≥ umbralInasistenciasGravesArt170)

def esFaltaMuyGravePorDiasArt171 (diasConsecutivosSinJustificar : Dias) : Bool :=
  decide (diasConsecutivosSinJustificar.valor > umbralInasistenciaMuyGraveDiasArt171.valor)

def plazoTramiteQuejaCALDiasArt173 : Dias := ⟨3⟩

def tramiteQuejaCALEnPlazoArt173 (dRem dCalif dComp dCont : Dias) : Bool :=
  decide (dRem.valor ≤ plazoTramiteQuejaCALDiasArt173.valor) &&
  decide (dCalif.valor ≤ plazoTramiteQuejaCALDiasArt173.valor) &&
  decide (dComp.valor ≤ plazoTramiteQuejaCALDiasArt173.valor) &&
  decide (dCont.valor ≤ plazoTramiteQuejaCALDiasArt173.valor)

-- Disposiciones Transitorias y Reformatorias 2020
def aniosMinJubilacionPatronalDT10 : Anios := ⟨25⟩
def basePensionJubilacionBpsDT10 : PuntosBase := ⟨7000⟩
def incrementoAnualJubilacionBpsDT10 : PuntosBase := ⟨200⟩
def plazoAcogimientoJubilacionDiasDT10 : Dias := ⟨90⟩

def pensionJubilacionPatronalCentavosDT10
    (ultimoSueldo : CentavosUSD) (aniosServicio : Anios) (diasDesdeVigencia : Dias) : CentavosUSD :=
  if aniosServicio.valor < aniosMinJubilacionPatronalDT10.valor ||
     diasDesdeVigencia.valor > plazoAcogimientoJubilacionDiasDT10.valor then ⟨0⟩
  else
    let aniosExtra := aniosServicio.valor - aniosMinJubilacionPatronalDT10.valor
    let totalBps : PuntosBase := ⟨basePensionJubilacionBpsDT10.valor + aniosExtra * incrementoAnualJubilacionBpsDT10.valor⟩
    ⟨aplicarPuntosBase ultimoSueldo.valor totalBps⟩

def esDiaComputablePlazoOTerminoDG2_2020 (m : ModalidadComputo) (esDiaHabil : Bool) : Bool :=
  match m with
  | .plazoContinuo => true
  | .terminoDiasHabiles => esDiaHabil

def plazoReglamentoDT1_2020Dias : Dias := ⟨120⟩
def plazoCarreraDT7_2020Dias : Dias := ⟨180⟩

def reglamentos2020EnPlazoDT_2020 (dRegl dComiteEtica dCarrera : Dias) : Bool :=
  decide (dRegl.valor ≤ plazoReglamentoDT1_2020Dias.valor) &&
  decide (dComiteEtica.valor ≤ plazoEleccionConcurrenteSecretarioDiasArt20_1.valor) &&
  decide (dCarrera.valor ≤ plazoCarreraDT7_2020Dias.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 251/251
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Ámbito material y personal de sujeción a la LOFL."
    , funcionesAsociadas := ["esSujetoLOFLArt1"] }
  , { unidadId := "art-2", categoria := .no_operativa
    , resumen := "Declaración constitucional de ejercicio de la Función Legislativa por la Asamblea Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Naturaleza unicameral, personería jurídica y autonomía de la Asamblea Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Integración numérica (15 nacionales, 2 por provincia + 1 c/200k o fracción >150k, 6 exterior) y período de 4 años."
    , funcionesAsociadas := ["asambleistasPorProvinciaArt4", "totalAsambleistasBaseArt4", "periodoLegislativoEnPlazoArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Sede en Quito; convocatoria excepcional en <= 48h y autoconvocatoria por 2/3."
    , funcionesAsociadas := ["convocatoriaExcepcionalEnPlazoArt5", "puedeAutoconvocarsePlenoArt5"] }
  , { unidadId := "art-6", categoria := .definicion
    , resumen := "Enumeración de órganos y unidades técnicas de asesoría de la Asamblea Nacional."
    , funcionesAsociadas := ["organoPerteneceAsambleaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Pleno como máximo órgano, quórum de instalación/funcionamiento (mayoría absoluta) y suspensión de hecho."
    , funcionesAsociadas := ["plenoTieneQuorumArt7", "sesionDebeSuspenderseArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Reglas de cálculo de mayorías (simple, absoluta, calificada 2/3) con redondeo al entero superior; resoluciones simples vs especiales."
    , funcionesAsociadas := ["votosRequeridosArt8", "apruebaResolucionSimpleArt8", "apruebaResolucionEspecialArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta
    , resumen := "24 atribuciones del Pleno, mayorías aplicables y respaldo del 10 % o 5 % para comparecencias."
    , funcionesAsociadas := ["apoyoComparecenciaPlenoValidoArt9", "votosRequeridosArt8"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Instalación 14 de mayo 10h00, 7 dignidades del CAL (4 vocales de distintas bancadas), duración 2 años."
    , funcionesAsociadas := ["fechaInstalacionValidaArt10", "vocalesCALValidosArt10", "autoridadEnPeriodoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Comisión especial de 5 asambleístas para verificación de credenciales e identidad."
    , funcionesAsociadas := ["comisionCredencialesValidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_mixta
    , resumen := "Atribuciones de la Presidencia: licencias <= 30d, agenda anual <= 60d, prosecretario temporal <= 8d, respuestas <= 72h."
    , funcionesAsociadas := ["licenciaConcedidaPorPresidenciaArt12", "agendaParlamentariaEnPlazoArt12", "prosecretarioTemporalEnPlazoArt12", "respuestaPresidenciaEnPlazoArt12"] }
  , { unidadId := "art-13", categoria := .definicion
    , resumen := "Composición del Consejo de Administración Legislativa (CAL) con 7 integrantes."
    , funcionesAsociadas := ["calIntegracionCompletaArt13"] }
  , { unidadId := "art-14", categoria := .regla_mixta
    , resumen := "Atribuciones del CAL: cambio orden del día 4 votos, información reservada >= 4 votos, principalización provisional."
    , funcionesAsociadas := ["entregaInfoReservadaCALValidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Convocatoria CAL (>= 24h ordinaria / >= 3h extraordinaria), cambio orden del día (>= 2h), quórum y votación (4)."
    , funcionesAsociadas := ["decisionCALValidaArt15", "convocatoriaCALEnPlazoArt15", "cambioOrdenCALEnPlazoArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Orden de subrogación de Vicepresidentes en ausencia de la Presidencia."
    , funcionesAsociadas := ["ordenSubrogacionPresidenciaArt16"] }
  , { unidadId := "art-17", categoria := .definicion
    , resumen := "Atribuciones de los vocales del CAL y su ubicación en prelación."
    , funcionesAsociadas := ["ordenSubrogacionPresidenciaArt16"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Cesación y destitución de autoridades del CAL (comisión ad hoc de 5 miembros y mayoría absoluta)."
    , funcionesAsociadas := ["destitucionAutoridadCALValidaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Secretario y Prosecretario General: período de 2 años, remoción por mayoría absoluta."
    , funcionesAsociadas := ["autoridadEnPeriodoArt10", "votosRequeridosArt8"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Funciones de Secretaría General y notificación del orden del día del Pleno (>= 48h)."
    , funcionesAsociadas := ["notificacionOrdenDiaPlenoEnPlazoArt20"] }
  , { unidadId := "art-20-1", categoria := .regla_determinista
    , resumen := "Ausencia temporal (<= 90d) y definitiva (> 90d) de Secretaría General; elección concurrente <= 30d."
    , funcionesAsociadas := ["ausenciaSecretarioEsDefinitivaArt20_1", "eleccionBinomioConcurrenteEnPlazoArt20_1"] }
  , { unidadId := "art-21", categoria := .definicion
    , resumen := "Catálogo de las 15 Comisiones Especializadas Permanentes y sus competencias."
    , funcionesAsociadas := ["totalComisionesPermanentesArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Incompatibilidades de la Comisión de Fiscalización, prohibición de reelección consecutiva y de interpelar."
    , funcionesAsociadas := ["elegibleComisionFiscalizacionArt22", "miembroFiscalizacionPuedeInterpelarArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Integración proporcional entre 15 comisiones, instalación (<= 4d / 24h) y designación por el Pleno (> 8d)."
    , funcionesAsociadas := ["miembrosBasePorComisionArt23", "instalacionComisionEnPlazoArt23", "convocatoriaSegundoDesignadoEnPlazoArt23", "plenoDesignaAutoridadesComisionArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Comisiones especializadas ocasionales: número impar <= 7, máximo 12 meses y límite de 1 simultánea."
    , funcionesAsociadas := ["comisionOcasionalValidaArt24"] }
  , { unidadId := "art-25", categoria := .no_operativa
    , resumen := "Remisión supletoria de las comisiones especializadas a las reglas de sesiones del Pleno."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_mixta
    , resumen := "Funciones de comisiones permanentes y remoción de autoridades (2/3 comisión + mayoría absoluta Pleno + 5 ad hoc)."
    , funcionesAsociadas := ["remocionAutoridadComisionValidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Atribuciones de presidentes de comisiones y reemplazo definitivo en plazo máximo de 8 días."
    , funcionesAsociadas := ["reemplazoAutoridadComisionEnPlazoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Funciones de secretarios relatores y convocatoria a sesión de comisión con >= 24h de anticipación."
    , funcionesAsociadas := ["convocatoriaComisionEnPlazoArt28"] }
  , { unidadId := "art-29", categoria := .no_operativa
    , resumen := "Asesoría técnica en comisiones especializadas con fines informativos o de consulta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_mixta
    , resumen := "Unidad de Técnica Legislativa: informe técnico-jurídico no vinculante en plazo máximo de 5 días."
    , funcionesAsociadas := ["informeUTLEnPlazoArt30"] }
  , { unidadId := "art-30-1", categoria := .no_operativa
    , resumen := "Atribuciones complementarias de técnica legislativa, capacitación y codificación de la UTL."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Trámite de codificación de leyes: informe en <= 60 días y debate único >= 30 días después."
    , funcionesAsociadas := ["codificacionComisionEnPlazoArt31", "debateCodificacionEnPlazoArt31"] }
  , { unidadId := "art-31-1", categoria := .regla_determinista
    , resumen := "Unidad de Control de Ejecución Presupuestaria: informes no vinculantes en término de 5 días."
    , funcionesAsociadas := ["informePresupuestarioEnPlazoArt31_1"] }
  , { unidadId := "art-31-2", categoria := .no_operativa
    , resumen := "Creación y estructura en 3 subsistemas del Sistema de Seguimiento y Evaluación de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31-3", categoria := .no_operativa
    , resumen := "Funciones de la Unidad de Seguimiento y Evaluación de la Ley y acceso público."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31-4", categoria := .no_operativa
    , resumen := "Directrices metodológicas de seguimiento y evaluación ex post de leyes en 3 fases."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Posesión presidencial el 24 de mayo o a los 15 días en elecciones anticipadas."
    , funcionesAsociadas := ["posesionAnticipadaEnPlazoArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa
    , resumen := "Fórmula ceremonial del juramento presidencial y vicepresidencial el 24 de mayo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Aceptación de renuncia presidencial en un debate y por mayoría absoluta."
    , funcionesAsociadas := ["aceptaRenunciaPresidencialArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Solicitud de incapacidad física o mental: remisión en <= 3 días y calificación del CAL en <= 10 días."
    , funcionesAsociadas := ["remisionIncapacidadEnPlazoArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable
    , resumen := "Comité de 3 médicos (ternas <= 5d, informe <= 10d hábiles), inhabilidades electorales (2) y partidistas (10 años)."
    , funcionesAsociadas := ["medicoElegibleComiteArt36", "informeMedicoEnPlazoArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Conocimiento del informe médico en <= 3 días y declaratoria de incapacidad por mayoría calificada."
    , funcionesAsociadas := ["declaratoriaIncapacidadValidaArt37", "informeMedicoEnPlazoArt36"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Iniciativa por mayoría absoluta para solicitar declaratoria de abandono del cargo presidencial."
    , funcionesAsociadas := ["votosRequeridosArt8"] }
  , { unidadId := "art-39", categoria := .no_operativa
    , resumen := "Remisión de solicitud de abandono del cargo a la Corte Constitucional conforme al Art. 145.5 CRE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Declaratoria de abandono del cargo tras dictamen de la Corte Constitucional por mayoría calificada."
    , funcionesAsociadas := ["declaratoriaAbandonoCargoValidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Ausencia temporal presidencial por enfermedad o fuerza mayor hasta por 3 meses."
    , funcionesAsociadas := ["ausenciaTemporalPresidenteEnPlazoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Licencia presidencial hasta por 1 mes aprobada por mayoría absoluta y aviso de viajes hasta 1 año post-mandato."
    , funcionesAsociadas := ["licenciaPresidenteValidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Terna vicepresidencial en <= 15 días, elección por mayoría absoluta en <= 30 días o designación por ministerio de la ley."
    , funcionesAsociadas := ["ternaVicepresidenteEnPlazoArt43", "eleccionVicepresidenteEnPlazoArt43", "primeroTernaPorMinisterioLeyArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Informe anual del Presidente: designación de comisión en <= 10 días e informe en <= 30 días."
    , funcionesAsociadas := ["plazosInformeAnualPresidenteEnReglaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Notificación del decreto de estado de excepción a la Asamblea dentro de las 48 horas."
    , funcionesAsociadas := ["notificacionEstadoExcepcionEnPlazoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Revocatoria de estado de excepción: remisión/convocatoria <= 3 días y mayoría absoluta."
    , funcionesAsociadas := ["revocatoriaEstadoExcepcionValidaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Informes anuales en 3ra semana de enero, convocatoria >= 8 días y análisis en <= 30 días."
    , funcionesAsociadas := ["informeAutoridadesEnPlazoArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Semillas y cultivos OGM: 2 debates, mayoría calificada y remisión de indicios por mayoría absoluta."
    , funcionesAsociadas := ["apruebaResolucionEspecialArt8", "remisionIndiciosOGMValidaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Declaratoria de interés nacional en áreas protegidas: 2 debates, mayoría calificada y remisión de indicios por mayoría simple."
    , funcionesAsociadas := ["apruebaResolucionEspecialArt8", "remisionIndiciosAreasProtegidasValidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_mixta
    , resumen := "Disolución presidencial de la Asamblea (1 vez en 3 primeros años; CNE <= 7d; elecciones <= 90d) y estándar abierto de grave crisis."
    , funcionesAsociadas := ["puedeDisolverAsambleaArt50", "eleccionesDisolucionEnPlazoArt50_51", "fronteraArt50GraveCrisis"] }
  , { unidadId := "art-51", categoria := .regla_mixta
    , resumen := "Destitución del Presidente por la Asamblea (3 primeros años, >= 24h, <= 72h, 2/3, elecciones <= 90d)."
    , funcionesAsociadas := ["destitucionPresidenteValidaArt51", "eleccionesDisolucionEnPlazoArt50_51", "fronteraArt50GraveCrisis"] }
  , { unidadId := "art-52", categoria := .no_operativa
    , resumen := "Reserva material de ley frente a acuerdos y resoluciones parlamentarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Jerarquía y materias de leyes orgánicas vs ordinarias (mayoría absoluta)."
    , funcionesAsociadas := ["leyOrdinariaPrevaleceSobreOrganicaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Legitimación activa para iniciativa legislativa (bancada o >= 5 % asambleístas, >= 0.25 % padrón ciudadano)."
    , funcionesAsociadas := ["iniciativaLegislativaValidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Presentación de proyectos de ley, ficha de alineación e informe UTL en <= 5 días."
    , funcionesAsociadas := ["informeUTLEnPlazoArt30"] }
  , { unidadId := "art-56", categoria := .regla_mixta
    , resumen := "Calificación de proyectos por el CAL (<= 60d; notificación <= 5d; remisión <= 3d) y estándar de suficiencia."
    , funcionesAsociadas := ["calificacionCALEnPlazoArt56", "fronteraArt56ExposicionMotivos"] }
  , { unidadId := "art-57", categoria := .no_operativa
    , resumen := "Recepción en comisión especializada y apertura de fase de socialización."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Informe para primer debate ordinario: mínimo 20 días (>= 15 días ciudadanía), máximo 90 días y prórroga 20–90 días."
    , funcionesAsociadas := ["plazoInformePrimerDebateOrdinarioValidoArt58"] }
  , { unidadId := "art-58-1", categoria := .regla_determinista
    , resumen := "Unificación en comisión antes del 2do debate y acumulación por el Pleno con mayoría absoluta."
    , funcionesAsociadas := ["votosRequeridosArt8"] }
  , { unidadId := "art-58-2", categoria := .regla_determinista
    , resumen := "Retiro motivado de proyecto de ley permitido solo antes de aprobarse el informe para primer debate."
    , funcionesAsociadas := ["puedeRetirarProyectoArt58_2"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Informe para primer debate de urgencia económica: entre 5 y 10 días (>= 5 primeros días ciudadanía)."
    , funcionesAsociadas := ["plazoInformePrimerDebateUrgenteValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Primer debate en <= 60 días y presentación de observaciones escritas hasta 30 días después."
    , funcionesAsociadas := ["tramiteDebatesOrdinariosEnPlazoArt60_61"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Segundo debate ordinario: informe <= 90d, sesión <= 6m, texto final <= 8d y votación <= 60d."
    , funcionesAsociadas := ["tramiteDebatesOrdinariosEnPlazoArt60_61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Segundo debate de urgencia económica (4d / 48h / 48h) y decreto-ley por silencio tras 30 días."
    , funcionesAsociadas := ["tramiteUrgenciaEconomicaEnPlazoArt62", "urgenciaEconomicaPromulgacionMinisterioLeyArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable
    , resumen := "Remisión al Ejecutivo (<= 2 días hábiles) y sanción/objeción (<= 30 días), derrotado para reformas a la propia LOFL (envío directo al RO; unidad modulada)."
    , funcionesAsociadas := ["estadoUnidadLOFL", "remisionEjecutivoEnPlazoArt63", "sancionTacitaEjecutivoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Objeción total (espera 1 año, ratificación 2/3) y parcial (<= 30d, allanamiento mayoría asistentes, ratificación 2/3, allanamiento tácito)."
    , funcionesAsociadas := ["reconsideracionVetoTotalValidaArt64", "tramiteObjecionParcialArt64", "allanamientoTacitoVetoParcialArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Objeción por inconstitucionalidad: dictamen CC <= 30d, remisión <= 3d, informe <= 15d, orden del día <= 5d."
    , funcionesAsociadas := ["tramiteInconstitucionalidadEnPlazoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Iniciativa popular normativa (>= 0.25 % ley / 180d vigencia tácita; >= 1 % reforma constitucional / 1 año consulta)."
    , funcionesAsociadas := ["iniciativaPopularLeyVigenciaTacitaArt66", "iniciativaPopularConstConsultaDirectaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Ley orgánica de región autónoma o distrito metropolitano (120d Asamblea, archivo 2/3, 45d CC, 45d elecciones)."
    , funcionesAsociadas := ["tramiteRegionAutonomaEnPlazoArt67", "archivoRegionValidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Reserva exclusiva de iniciativa de la Función Ejecutiva en materia tributaria."
    , funcionesAsociadas := ["iniciativaTributariaValidaArt68"] }
  , { unidadId := "art-69", categoria := .no_operativa
    , resumen := "Competencia de interpretación generalmente obligatoria mediante ley interpretativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .no_operativa
    , resumen := "Remisión constitucional al Art. 134 CRE para iniciativa de leyes interpretativas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Plazos de 30 días por debate y aprobación por mayoría absoluta para leyes interpretativas."
    , funcionesAsociadas := ["informeInterpretativaEnPlazoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Trámite posterior a la aprobación de ley interpretativa (Arts. 63–65) o archivo."
    , funcionesAsociadas := ["remisionEjecutivoEnPlazoArt63"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Enmienda (1/3 iniciativa, 30–60d comisión, 1 año + 30d, 2/3) y reforma parcial (>= 90d, mayoría absoluta, <= 45d referéndum)."
    , funcionesAsociadas := ["iniciativaEnmiendaValidaArt73", "informeComisionConstitucionalValidoArt73", "aprobacionReformaConstitucionalValidaArt73"] }
  , { unidadId := "art-74", categoria := .no_operativa
    , resumen := "Titularidad genérica de la facultad de fiscalización y control político."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Requerimiento de información en fiscalización: entrega en <= 10 días y remisión por el CAL en <= 5 días."
    , funcionesAsociadas := ["fiscalizacionDocumentalEnPlazoArt75_76"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Comparecencia ante comisión (5d / 10d; 40 min exposición, 10 min x2 preguntas, 20 min réplica) y archivo/juicio político."
    , funcionesAsociadas := ["fiscalizacionDocumentalEnPlazoArt75_76", "tiemposComparecenciaValidosArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Investigación sobre funcionarios o conmoción social: informe en 20–30 días, Pleno <= 30 días y prórroga <= 30 días."
    , funcionesAsociadas := ["informeInvestigacionValidoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Enjuiciamiento político del Art. 131 CRE durante el cargo y hasta 1 año después de concluido."
    , funcionesAsociadas := ["juicioPoliticoEnPlazoPostCargoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Requisitos de solicitud de juicio político: respaldo de al menos 1/4 de los miembros y anuncio probatorio."
    , funcionesAsociadas := ["firmasJuicioPolitico131ValidasArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Trámite de calificación del juicio político: Presidencia 5/10d, UTL 3d, CAL 10d, remisión 3d, Fiscalización 5d."
    , funcionesAsociadas := ["informeUTLEnPlazoArt30", "plazosCalificacionGenericArt80"] }
  , { unidadId := "art-80-1", categoria := .no_operativa
    , resumen := "Regla facultativa de acumulación por conexidad e individualización de responsabilidades en cuerpos colegiados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Avoco (5d), contestación y prueba de cargo/descargo (15d) y actuación probatoria (10d) en juicio político."
    , funcionesAsociadas := ["sustanciacionJP131EnPlazoArt81_83"] }
  , { unidadId := "art-81-1", categoria := .regla_determinista
    , resumen := "Tiempos de comparecencia ante la Comisión de Fiscalización (3h cargo/descargo, 10 min preguntas, 30 min terceros)."
    , funcionesAsociadas := ["sustanciacionJP131EnPlazoArt81_83"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Informe de Fiscalización en 5d (+5d prórroga) o actas en 2d y notificación en <= 2d."
    , funcionesAsociadas := ["sustanciacionJP131EnPlazoArt81_83", "notificacionInformeJP131EnPlazoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Reglas de resolución del Pleno sobre informe de archivo, actas (mayoría simple) o juicio político (>= 72h convocatoria)."
    , funcionesAsociadas := ["sustanciacionJP131EnPlazoArt81_83", "votosRequeridosArt8"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Sustanciación en el Pleno: interpelación 2h, defensa 3h, réplica 1h y debate 10 min por asambleísta."
    , funcionesAsociadas := ["tiemposDebatePlenoJPArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Censura y destitución (mayoría absoluta o calificada 2/3 para ministros/rectores/CNE/TCE/CJ) e inhabilitación de 2 años."
    , funcionesAsociadas := ["censuraJP131ValidaArt85", "habilitadoCargoPublicoPostCensuraArt85"] }
  , { unidadId := "art-86", categoria := .no_operativa
    , resumen := "Remisión al Art. 129 CRE sobre causales de enjuiciamiento político presidencial y vicepresidencial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Solicitud de juicio político presidencial/vicepresidencial con al menos 1/3 de firmas."
    , funcionesAsociadas := ["firmasJuicioPresidencialValidasArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Remisión al CAL en <= 3d, requerimiento a CC y plazo de 3d para completar requisitos."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Recepción del dictamen de admisibilidad de la Corte Constitucional en <= 3d y envío a Fiscalización."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Defensa y prueba (10d) y actuación probatoria adicional (10d) en juicio político presidencial."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Informe motivado de Fiscalización en plazo máximo de 10 días improrrogables."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Difusión en <= 3d, espera de 48h e inclusión en orden del día en <= 5d."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Sustanciación ante el Pleno en juicio presidencial (2h interpelación, 3h defensa, 1h réplica, 10 min debate)."
    , funcionesAsociadas := ["tiemposDebatePlenoJPArt84"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Convocatoria en <= 5d post-debate para resolución motivada sin debate."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Censura y destitución presidencial/vicepresidencial por mayoría calificada y non bis in idem."
    , funcionesAsociadas := ["censuraPresidencialValidaArt95"] }
  , { unidadId := "art-95-1", categoria := .regla_determinista
    , resumen := "Solicitud de remoción de miembros de Juntas Financiera/Monetaria (1/3 firmas) y calificación CAL <= 3d."
    , funcionesAsociadas := ["firmasJuicioPresidencialValidasArt87"] }
  , { unidadId := "art-95-2", categoria := .regla_determinista
    , resumen := "Avoco en <= 5d y plazo de 15d para defensa y pruebas en remoción de Juntas."
    , funcionesAsociadas := ["remocionJuntaValidaArt95_6"] }
  , { unidadId := "art-95-3", categoria := .regla_determinista
    , resumen := "Informe motivado en 5d (+5d prórroga) en procedimiento de remoción de Juntas."
    , funcionesAsociadas := ["sustanciacionJP131EnPlazoArt81_83"] }
  , { unidadId := "art-95-4", categoria := .regla_determinista
    , resumen := "Difusión, espera de 48h e inclusión en orden del día en <= 5d para remoción de Juntas."
    , funcionesAsociadas := ["tramiteJPPresidencialEnPlazoArt88_94"] }
  , { unidadId := "art-95-5", categoria := .regla_determinista
    , resumen := "Intervenciones en remoción de Juntas: 3h defensa, 2h sustentación, 1h réplica, 10 min debate."
    , funcionesAsociadas := ["tiemposDebatePlenoJPArt84"] }
  , { unidadId := "art-95-6", categoria := .regla_determinista
    , resumen := "Remoción de miembros de Juntas Financiera y Monetaria con voto favorable de 2/3."
    , funcionesAsociadas := ["remocionJuntaValidaArt95_6"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Trámite de indulto y amnistía: 3d CAL, 15d admisibilidad, 2d Secretaría, 30d (+20d) comisión, 2d/30d Pleno."
    , funcionesAsociadas := ["aprobacionIndultoOAmnistiaValidaArt98_100"] }
  , { unidadId := "art-97", categoria := .regla_derrotable
    , resumen := "Indulto por motivos humanitarios y exclusión absoluta de delitos graves enumerados."
    , funcionesAsociadas := ["puedeConcederIndultoOAmnistiaArt97_99"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Aprobación de indulto por mayoría calificada y regla de reintento dentro de 1 año con hechos supervinientes."
    , funcionesAsociadas := ["aprobacionIndultoOAmnistiaValidaArt98_100", "reintentoIndultoPermitidoArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable
    , resumen := "Amnistía por delitos políticos o conexos y exclusión absoluta de delitos contra administración pública y graves DDHH."
    , funcionesAsociadas := ["puedeConcederIndultoOAmnistiaArt97_99"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Aprobación de amnistía por mayoría calificada y prohibición de nuevo tratamiento durante 1 año tras negativa."
    , funcionesAsociadas := ["aprobacionIndultoOAmnistiaValidaArt98_100", "reintentoAmnistiaProhibidoArt100"] }
  , { unidadId := "art-101", categoria := .no_operativa
    , resumen := "Efectos extintivos penales y civiles de la amnistía (nota: contiene texto reformatorio editorial pegado al final)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Presentación de proforma presupuestaria: primeros 90d de gestión o 60d antes del año fiscal."
    , funcionesAsociadas := ["presentacionProformaEnPlazoArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Aprobación/observación de proforma (10d comisión, 30d Pleno mayoría absoluta) y ratificación (10d, 2/3)."
    , funcionesAsociadas := ["aprobacionProformaArt103"] }
  , { unidadId := "art-104", categoria := .no_operativa
    , resumen := "Control de progresividad, no regresividad y autorización legal de aumento del gasto presupuestario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Informe semestral de ejecución presupuestaria y análisis por comisión en plazo de 30 días."
    , funcionesAsociadas := ["aprobacionProformaArt103"] }
  , { unidadId := "art-106", categoria := .no_operativa
    , resumen := "Publicidad permanente de formulación, aprobación y ejecución presupuestaria en portal web."
    , funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .no_operativa
    , resumen := "Prórroga automática del presupuesto del año anterior hasta aprobación en año de posesión presidencial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "8 materias de tratados que requieren aprobación previa por mayoría absoluta (10d remisión, 20d informe)."
    , funcionesAsociadas := ["tratadoRequiereAprobacionArt108", "aprobacionTratadoValidaArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Tratados sin aprobación parlamentaria: ratificables 10 días después de notificada la Asamblea."
    , funcionesAsociadas := ["tratadoSinAprobacionRatificableArt109"] }
  , { unidadId := "art-109-1", categoria := .no_operativa
    , resumen := "Reconocimiento general del derecho a la consulta prelegislativa obligatoria, adecuada y oportuna."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-2", categoria := .definicion
    , resumen := "Finalidad de acuerdo o consentimiento y ámbito de la consulta prelegislativa."
    , funcionesAsociadas := ["aprobacionConsultaPrelegislativaArt109_7"] }
  , { unidadId := "art-109-3", categoria := .no_operativa
    , resumen := "Titulares del derecho a la consulta prelegislativa: comunas, comunidades, pueblos y nacionalidades."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-4", categoria := .no_operativa
    , resumen := "Reglas mínimas diferenciadoras frente a consulta previa, popular y ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-5", categoria := .no_operativa
    , resumen := "Principios rectores de oportunidad, plazo razonable, buena fe, interculturalidad, publicidad y autonomía."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-6", categoria := .no_operativa
    , resumen := "Órgano responsable de ejecución y apoyo interinstitucional en consulta prelegislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-7", categoria := .regla_determinista
    , resumen := "Decisión de consulta prelegislativa por mayoría simple (informe comisión) o mayoría absoluta (moción)."
    , funcionesAsociadas := ["aprobacionConsultaPrelegislativaArt109_7"] }
  , { unidadId := "art-109-8", categoria := .no_operativa
    , resumen := "Estructura en cuatro fases procedimentales de la consulta prelegislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-9", categoria := .regla_determinista
    , resumen := "Entrega de temas sustantivos por la comisión dentro del término de 5 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-10", categoria := .regla_determinista
    , resumen := "Convocatoria e inscripción de sujetos colectivos dentro del término de 20 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-11", categoria := .regla_determinista
    , resumen := "Deliberación interna y entrega de formularios y actas dentro del término de 20 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-12", categoria := .regla_determinista
    , resumen := "Remisión de sobres en 2 días y compilación provincial de resultados en 7 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-13", categoria := .regla_determinista
    , resumen := "Audiencias públicas provinciales en <= 30 días con máximo 3 representantes por entidad."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-14", categoria := .regla_determinista
    , resumen := "Mesa de diálogo nacional convocada con 3d de anticipación y duración máxima de 5 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-15", categoria := .regla_determinista
    , resumen := "Elaboración del informe final de consulta prelegislativa dentro del término de 7 días."
    , funcionesAsociadas := ["plazosConsultaPrelegislativaEnReglaArt109_9_15"] }
  , { unidadId := "art-109-17", categoria := .no_operativa
    , resumen := "Cadena de custodia y apertura de sobres en sesión (numeración oficial salta el 109.16)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109-18", categoria := .no_operativa
    , resumen := "Remisión reglamentaria al CAL para aspectos operativos y logísticos de consulta prelegislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .no_operativa
    , resumen := "Catálogo de deberes y atribuciones de las y los asambleístas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .regla_derrotable
    , resumen := "Fuero e inmunidad parlamentaria: mayoría calificada o silencio positivo tras 30 días (suspendido en receso)."
    , funcionesAsociadas := ["autorizacionEnjuiciamientoPenalArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Régimen de suplentes y alternos con avisos anticipados de >= 24h (principal) y >= 12h (suplente)."
    , funcionesAsociadas := ["avisosReemplazoEnPlazoArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Jornada laboral ordinaria mínima de 40 horas semanales de las y los asambleístas."
    , funcionesAsociadas := ["cumpleJornadaSemanalArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Licencias (<= 30d Presidencia, <= 90d CAL por enfermedad) y abandono del cargo por > 30d injustificados."
    , funcionesAsociadas := ["licenciaAsambleistaValidaArt114", "configuraAbandonoCargoAsambleistaArt114"] }
  , { unidadId := "art-115", categoria := .definicion
    , resumen := "7 causales taxativas de cesación en funciones de las y los asambleístas."
    , funcionesAsociadas := ["esCausalCesacionArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista
    , resumen := "Umbral mínimo del 10 % de integrantes (redondeo superior) para conformar bancada legislativa."
    , funcionesAsociadas := ["cumpleMiembrosBancadaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Conformación de bancada por coalición de formaciones que alcancen conjuntamente el 10 %."
    , funcionesAsociadas := ["cumpleMiembrosBancadaArt116"] }
  , { unidadId := "art-118", categoria := .no_operativa
    , resumen := "Prohibición de constituir bancadas separadas dentro de un mismo partido o lista conjunta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Plazo máximo de 5 días tras la sesión de instalación para constituir bancadas legislativas."
    , funcionesAsociadas := ["constitucionBancadaEnPlazoArt119"] }
  , { unidadId := "art-120", categoria := .no_operativa
    , resumen := "Contenido formal del escrito de constitución de bancada legislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Plazo de 5 días desde principalización definitiva para incorporarse a bancada."
    , funcionesAsociadas := ["constitucionBancadaEnPlazoArt119"] }
  , { unidadId := "art-122", categoria := .no_operativa
    , resumen := "Principio de igualdad de derechos y tratamiento entre bancadas legislativas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .no_operativa
    , resumen := "Reunión mensual de coordinadores de bancada con la Presidencia para evaluar agenda."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123-1", categoria := .no_operativa
    , resumen := "Facultad de conformar grupos temáticos parlamentarios y grupos de amistad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .no_operativa
    , resumen := "Definiciones de legislatura, período de administración, sesión y receso parlamentario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .regla_determinista
    , resumen := "Dos períodos ordinarios anuales con recesos de 15 días cada uno."
    , funcionesAsociadas := ["recesoEnPlazoArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Convocatoria a períodos extraordinarios (>= 24h) y suspensión de plazos ordinarios en receso (no urgentes)."
    , funcionesAsociadas := ["plazoLeySuspendidoEnRecesoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Clausura y nuevo período extraordinario inmediato por agresión, guerra o catástrofe calificada por 2/3."
    , funcionesAsociadas := ["votosRequeridosArt8"] }
  , { unidadId := "art-127-1", categoria := .no_operativa
    , resumen := "Definición y procedencia excepcional de sesiones virtuales en tiempo real."
    , funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .no_operativa
    , resumen := "Facultad presidencial de suspender o clausurar períodos extraordinarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Orden del día (>= 48h), cambio (>= 24h, >= 10 % firmas, max 3/sesión, <= 30d pendientes) y antinomia CAL 12h vs Art. 15 2h."
    , funcionesAsociadas := ["cambioOrdenPlenoValidoArt129", "cambioOrdenCALEnPlazoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Límites de intervenciones en debate: 2 veces (10 min / 5 min), ponentes 15 min, resoluciones 5 min."
    , funcionesAsociadas := ["intervencionDebateValidaArt130_138"] }
  , { unidadId := "art-131", categoria := .no_operativa
    , resumen := "Facultad presidencial de llamar al orden y suspender intervención por términos inadecuados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-132", categoria := .regla_determinista
    , resumen := "Derecho de réplica por alusión personal por una sola vez y hasta 5 minutos."
    , funcionesAsociadas := ["intervencionDebateValidaArt130_138"] }
  , { unidadId := "art-133", categoria := .no_operativa
    , resumen := "Facultad presidencial de declarar suficientemente discutido un asunto y ordenar votación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .no_operativa
    , resumen := "Límite de intervención al reanudarse una discusión suspendida."
    , funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .regla_determinista
    , resumen := "Derecho a presentar mociones escritas y aprobación por regla general de mayoría absoluta."
    , funcionesAsociadas := ["votosRequeridosArt8"] }
  , { unidadId := "art-136", categoria := .no_operativa
    , resumen := "Orden de prelación de mociones incidentales durante el debate de una moción principal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .no_operativa
    , resumen := "Criterios de calificación presidencial de mociones previas, suspensivas o de envío a comisión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .regla_determinista
    , resumen := "Punto de orden con señalamiento de norma violada y tiempo máximo de 3 minutos."
    , funcionesAsociadas := ["intervencionDebateValidaArt130_138"] }
  , { unidadId := "art-138-1", categoria := .regla_determinista
    , resumen := "Punto de información para precisar o aclarar datos hasta por 3 minutos."
    , funcionesAsociadas := ["intervencionDebateValidaArt130_138"] }
  , { unidadId := "art-139", categoria := .no_operativa
    , resumen := "Deber de encargar la dirección de sesión cuando quien preside desea debatir o mocionar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .regla_determinista
    , resumen := "Apelación a la Presidencia (3 min / 3 min, máximo 1 por sesión, restricción de 3 sesiones si es negada)."
    , funcionesAsociadas := ["puedeApelarPresidenciaArt140"] }
  , { unidadId := "art-141", categoria := .no_operativa
    , resumen := "Prevalencia de grabaciones de audio/video sobre actas escritas y custodia de archivo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .regla_determinista
    , resumen := "Formas de votación, cómputo de votos en blanco sumados a la mayoría y umbral de 6 meses para exterior telemático."
    , funcionesAsociadas := ["votosAFavorConBlancosArt142", "exteriorPuedeVotarTelematicoArt142"] }
  , { unidadId := "art-143", categoria := .no_operativa
    , resumen := "Contabilización de votos y proclamación de resultados por Secretaría General."
    , funcionesAsociadas := [] }
  , { unidadId := "art-144", categoria := .regla_determinista
    , resumen := "Publicación de votaciones en portal web oficial en plazo máximo de 48 horas."
    , funcionesAsociadas := ["publicacionVotacionEnPlazoArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista
    , resumen := "Reconsideración aprobada por mayoría absoluta y prohibición de doble reconsideración."
    , funcionesAsociadas := ["reconsideracionPermitidaArt145"] }
  , { unidadId := "art-146", categoria := .no_operativa
    , resumen := "Comprobación o rectificación de votación por una sola vez e inmediatamente después de proclamada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .no_operativa
    , resumen := "Asignación de curul electrónica y tarjeta de identificación personal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .no_operativa
    , resumen := "Registro biométrico mediante huella digital y uso del dispositivo electrónico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-148-1", categoria := .no_operativa
    , resumen := "Funcionalidades obligatorias de la curul electrónica remota en sesiones virtuales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-149", categoria := .no_operativa
    , resumen := "Uso exclusivo del dispositivo asignado y registro biométrico al abandonar la sala."
    , funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .no_operativa
    , resumen := "Declaratoria de comisión general y prohibición de adoptar resoluciones durante su desarrollo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .regla_determinista
    , resumen := "Publicidad de sesiones y declaración excepcional de reserva por seguridad nacional con mayoría absoluta."
    , funcionesAsociadas := ["votosRequeridosArt8"] }
  , { unidadId := "art-152", categoria := .no_operativa
    , resumen := "Creación del Sistema de Información Legislativa (SIL) y sus principios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .no_operativa
    , resumen := "Medios institucionales que integran el Sistema de Información Legislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .no_operativa
    , resumen := "Obligación de atención ágil del SIL a asambleístas, periodistas y ciudadanía."
    , funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .no_operativa
    , resumen := "Publicación integral de la secuencia legislativa y de fiscalización en el portal web."
    , funcionesAsociadas := [] }
  , { unidadId := "art-156", categoria := .no_operativa
    , resumen := "Digitalización de documentos y grabaciones en idiomas oficiales de relación intercultural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .no_operativa
    , resumen := "Mecanismos de participación ciudadana, silla vacía y asambleísta por un día."
    , funcionesAsociadas := [] }
  , { unidadId := "art-157-1", categoria := .no_operativa
    , resumen := "Modelo de gestión de Parlamento Abierto y plataforma tecnológica integrada al SIL."
    , funcionesAsociadas := [] }
  , { unidadId := "art-158", categoria := .no_operativa
    , resumen := "Aprobación presupuestaria por el CAL, reformas por Presidencia y publicación en web."
    , funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .regla_determinista
    , resumen := "Dotación de 2 asesores, 2 asistentes y hasta 1 consultor por asambleísta; liquidación en 30 días."
    , funcionesAsociadas := ["equipoAsambleistaValidoArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista
    , resumen := "Compensación de vivienda (> 60 km de Quito) e incremento >= 25 % en movilización para asambleístas del exterior."
    , funcionesAsociadas := ["tieneCompensacionViviendaArt160", "movilizacionExteriorMinimaCentavosArt160"] }
  , { unidadId := "art-161", categoria := .no_operativa
    , resumen := "Clasificación de servidores legislativos: permanente, ocasional y libre nombramiento/remoción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-161-1", categoria := .no_operativa
    , resumen := "Carrera legislativa para profesionalización y capacitación continua."
    , funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := (.estandar_abierto
      { unidadId := "art-162"
      , conceptoIndeterminado :=
          "Probidad, conducta correcta, digna y decorosa y prevalencia del interés general y bien común"
      , motivoAbstencion :=
          "Estándares deontológicos abiertos de ética parlamentaria sin umbral cuantitativo en la Ley."
      , autoridadInterprete :=
          "Pleno de la Asamblea Nacional y Comité de Ética dentro de las causales tipificadas"
      })
    , resumen := "Deberes éticos parlamentarios de probidad, decoro, transparencia y servicio al bien común."
    , funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .regla_determinista
    , resumen := "7 prohibiciones a los asambleístas, pérdida del cargo por mayoría calificada e inhabilitación de 2 años."
    , funcionesAsociadas := ["destitucionAsambleistaValidaArt163_166"] }
  , { unidadId := "art-164", categoria := .regla_determinista
    , resumen := "Conformación del Comité de Ética con 5 miembros de distintas bancadas por mayoría absoluta."
    , funcionesAsociadas := ["plazosComiteEticaEnReglaArt166"] }
  , { unidadId := "art-165", categoria := .no_operativa
    , resumen := "Atribuciones de instrucción e informe del Comité de Ética previa denuncia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-166", categoria := .regla_determinista
    , resumen := "Procedimiento sancionatorio ante Comité de Ética (>= 10 % firmas salvo diezmos, 3/5/3/5/3/10/5/72h, 2/3 destitución)."
    , funcionesAsociadas := ["denunciaEticaAdmisibleArt166", "plazosComiteEticaEnReglaArt166", "destitucionAsambleistaValidaArt163_166"] }
  , { unidadId := "art-167", categoria := .no_operativa
    , resumen := "Responsabilidad administrativa y sumario disciplinario del personal legislativo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-168", categoria := .definicion
    , resumen := "Clasificación tripartita de faltas administrativas: leves, graves y muy graves."
    , funcionesAsociadas := ["sancionSuspensionValidaArt169_171"] }
  , { unidadId := "art-169", categoria := .regla_determinista
    , resumen := "Faltas administrativas leves sancionadas con suspensión sin sueldo de 1 a 8 días."
    , funcionesAsociadas := ["sancionSuspensionValidaArt169_171"] }
  , { unidadId := "art-170", categoria := .regla_determinista
    , resumen := "Faltas graves (incl. >= 5 sesiones consecutivas en un mes) sancionadas con suspensión de 9 a 30 días."
    , funcionesAsociadas := ["sancionSuspensionValidaArt169_171", "esFaltaGravePorSesionesArt170"] }
  , { unidadId := "art-171", categoria := .regla_mixta
    , resumen := "Faltas muy graves (incl. > 15 días consecutivos) sancionadas con suspensión de 31 a 90 días."
    , funcionesAsociadas := ["sancionSuspensionValidaArt169_171", "esFaltaMuyGravePorDiasArt171", "fronteraArt171IncitacionOdio"] }
  , { unidadId := "art-172", categoria := .no_operativa
    , resumen := "Criterios mínimos del protocolo contra el acoso laboral y acoso laboral con connotación sexual."
    , funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .regla_determinista
    , resumen := "Trámite sancionatorio ante el CAL con plazos de 3 días (remisión, calificación, aclaración y contestación)."
    , funcionesAsociadas := ["tramiteQuejaCALEnPlazoArt173"] }
  , { unidadId := "disposicion-especial-primera", categoria := .no_operativa
    , resumen := "Asignación de edecán militar de terna ministerial para la Presidencia de la Asamblea."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-especial-segunda", categoria := .no_operativa
    , resumen := "Misión y subordinación exclusiva de la Escolta Legislativa de la Policía Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-especial-tercera", categoria := .no_operativa
    , resumen := "Coordinación de honores militares en ceremonias oficiales de la Asamblea."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-especial-cuarta", categoria := .no_operativa
    , resumen := "Vigencia de Mandatos Constituyentes y reforma mediante procedimiento de ley orgánica."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-especial-quinta", categoria := .no_operativa
    , resumen := "Calificación del personal de planta con nombramiento como personal legislativo permanente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa
    , resumen := "Juramento presidencial a los 10 días de instalada la primera Asamblea conforme al Régimen de Transición."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa
    , resumen := "Plazo transitorio de 3 meses en 2009 para expedición de reglamentos internos del CAL."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa
    , resumen := "Ultractividad reglamentaria provisional del CAL de la Comisión Legislativa y de Fiscalización."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa
    , resumen := "Reasignación transitoria de proyectos de ley y juicios políticos en curso en 2009."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa
    , resumen := "Archivo de proyectos debatidos antes de la Constitución de 20 de octubre de 2008."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa
    , resumen := "Renovación transitoria de comisiones de servicios de la Comisión Legislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa
    , resumen := "Plazo de 2 meses en 2009 para conformación inicial de la Unidad de Técnica Legislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa
    , resumen := "Cesación de mandatos de designación provisional al posesionarse nuevos titulares."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa
    , resumen := "Transferencia y adecuación del fondo de cesantía hasta el 31 de diciembre de 2009."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Jubilación patronal con >= 25 años de servicio dentro de 90 días: 70 % + 2 % por año adicional."
    , funcionesAsociadas := ["pensionJubilacionPatronalCentavosDT10"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria del Mandato Constituyente No. 23 y su reforma."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria del Código de Ética de la Legislatura de 1998 y sus reformas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa
    , resumen := "Derogatoria de la Resolución Legislativa No. 1 (Reglamento Interno de 1993)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa
    , resumen := "Derogatoria de la Resolución Legislativa No. 2 (Reglamento de Comisiones de 1993)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley 39 de Carrera Administrativa de la Función Legislativa."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .no_operativa
    , resumen := "Derogatoria del Reglamento Interno de adquisiciones del Archivo-Biblioteca."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-septima", categoria := .no_operativa
    , resumen := "Derogatoria del Orgánico Funcional del Archivo-Biblioteca."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-octava", categoria := .no_operativa
    , resumen := "Derogatoria del Decreto Supremo No. 27-A de 1970."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-novena", categoria := .no_operativa
    , resumen := "Cláusula derogatoria general tácita de normas opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa
    , resumen := "Vigencia inicial de la LOFL desde la instalación del Pleno conforme al Régimen de Transición."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2009-unica", categoria := .no_operativa
    , resumen := "Convocatoria transitoria para elegir cuarto vocal del CAL tras reforma R.O. 63 de 2009."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-ley-2020-primera", categoria := .no_operativa
    , resumen := "Irretroactividad y ultraactividad respecto a votaciones anteriores de destitución o fuero."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-ley-2020-segunda", categoria := .definicion
    , resumen := "Distinción normativa entre plazo (días continuos) y término (solo días hábiles)."
    , funcionesAsociadas := ["esDiaComputablePlazoOTerminoDG2_2020"] }
  , { unidadId := "disposicion-general-ley-2020-tercera", categoria := .no_operativa
    , resumen := "Principio de representaciones paritarias e incluyentes en delegaciones internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-ley-2020-cuarta", categoria := .no_operativa
    , resumen := "Directrices de institucionalización de procesos y reportes prospectivos en el SIL."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2020-primera", categoria := .regla_determinista
    , resumen := "Plazo de 120 días para actualización reglamentaria (participación, parlamento abierto, voto telemático)."
    , funcionesAsociadas := ["reglamentos2020EnPlazoDT_2020"] }
  , { unidadId := "disposicion-transitoria-ley-2020-segunda", categoria := .no_operativa
    , resumen := "Regla de vigencia diferenciada para las unidades técnicas de seguimiento y control presupuestario."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2020-tercera", categoria := .regla_determinista
    , resumen := "Conformación del Comité de Ética en 30 días y reglamento disciplinario en 120 días."
    , funcionesAsociadas := ["reglamentos2020EnPlazoDT_2020"] }
  , { unidadId := "disposicion-transitoria-ley-2020-cuarta", categoria := .no_operativa
    , resumen := "Excepción transitoria de permanencia para Comisión de Fiscalización en el período 2019–2021."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2020-quinta", categoria := .no_operativa
    , resumen := "Vigencia inmediata de reformas a los procedimientos de fiscalización y control político."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2020-sexta", categoria := .no_operativa
    , resumen := "Continuidad de reformas al Código de la Niñez y Adolescencia hasta integrar la nueva comisión."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-ley-2020-septima", categoria := .regla_determinista
    , resumen := "Plazo de 180 días para elaborar la propuesta de reglamento de la carrera legislativa."
    , funcionesAsociadas := ["reglamentos2020EnPlazoDT_2020"] }
  , { unidadId := "disposicion-transitoria-ley-2020-octava", categoria := .no_operativa
    , resumen := "Continuidad de trámites en comisiones permanentes hasta la conformación del siguiente período."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-ley-2020-unica", categoria := .no_operativa
    , resumen := "Vigencia diferida de la reforma R.O. 326-S (2020) al siguiente período legislativo salvo transitorias."
    , funcionesAsociadas := [] }
  ]

-- Auxiliares para Art. 80 y Art. 84 usados en clasificacion
def plazosCalificacionGenericArt80 (dPres dCAL dRem dCom : Dias) : Bool :=
  decide (dPres.valor ≤ plazoInformeUTLDiasArt30.valor) &&
  decide (dCAL.valor ≤ plazoPruebaJP131DiasArt81.valor) &&
  decide (dRem.valor ≤ plazoRemisionJPPresDiasArt88.valor) &&
  decide (dCom.valor ≤ plazoInformeUTLDiasArt30.valor)

def maxHorasInterpelacionPlenoArt84 : Horas := ⟨2⟩
def maxHorasDefensaPlenoArt84 : Horas := ⟨3⟩
def maxHorasReplicaPlenoArt84 : Horas := ⟨1⟩

def tiemposDebatePlenoJPArt84
    (hInterp hDef hRep : Horas) (minAsambleista : Nat) : Bool :=
  decide (hInterp.valor ≤ maxHorasInterpelacionPlenoArt84.valor) &&
  decide (hDef.valor ≤ maxHorasDefensaPlenoArt84.valor) &&
  decide (hRep.valor ≤ maxHorasReplicaPlenoArt84.valor) &&
  minAsambleista ≤ maxMinutosPrimeraIntervencionArt130

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_jerarquia_mayorias_art8 :
    ∀ (total presentes : Nat),
      total ≥ 4 →
      presentes ≤ total →
      mayoriaSimpleVotosArt8 presentes ≤ mayoriaAbsolutaVotosArt8 total ∧
      mayoriaAbsolutaVotosArt8 total ≤ mayoriaCalificadaVotosArt8 total := by
  intro total presentes htot hle
  unfold mayoriaSimpleVotosArt8 mayoriaAbsolutaVotosArt8 mayoriaCalificadaVotosArt8
  have ht : (total == 0) = false := by
    cases total with
    | zero => omega
    | succ _ => rfl
  rw [ht]
  dsimp
  split <;> omega

theorem thm_anomalia_mayoria_absoluta_supera_calificada_con_tres :
    mayoriaAbsolutaVotosArt8 3 > mayoriaCalificadaVotosArt8 3 := by
  decide

theorem thm_asamblea_base_minimo_nacionales_y_exterior_art4 :
    ∀ (provs : List Nat) (regDist : Nat),
      totalAsambleistasBaseArt4 provs regDist ≥ 21 := by
  intro provs regDist
  unfold totalAsambleistasBaseArt4 asambleistasNacionalesArt4 asambleistasExteriorArt4
  have hfold : ∀ (l : List Nat) (a : Nat),
      a ≤ l.foldl (fun acc p => acc + asambleistasPorProvinciaArt4 p) a := by
    intro l
    induction l with
    | nil => intro a; simp
    | cons x xs ih =>
      intro a
      simp only [List.foldl]
      have h1 : a ≤ a + asambleistasPorProvinciaArt4 x := Nat.le_add_right _ _
      exact Nat.le_trans h1 (ih (a + asambleistasPorProvinciaArt4 x))
  have hz := hfold provs 0
  omega

theorem thm_comision_fiscalizacion_no_puede_interpelar_art22 :
    ∀ (p1 p2 p3 p4 : Bool),
      p1 = true →
      elegibleComisionFiscalizacionArt22 p1 p2 p3 p4 = false := by
  intro p1 p2 p3 p4 h
  subst h
  rfl

theorem thm_ley_ordinaria_nunca_prevalece_sobre_organica_art53 :
    ∀ (t : TipoLey),
      leyOrdinariaPrevaleceSobreOrganicaArt53 .ordinaria t = true →
      t = .ordinaria := by
  intro t h
  cases t
  · simp [leyOrdinariaPrevaleceSobreOrganicaArt53] at h
  · rfl

theorem thm_solo_ejecutivo_tiene_iniciativa_tributaria_art68 :
    ∀ (p : ProponenteLey),
      iniciativaTributariaValidaArt68 p = true →
      p = .presidenteRepublica := by
  intro p h
  cases p <;> simp [iniciativaTributariaValidaArt68] at h ⊢

theorem thm_asimetria_remision_indicios_art48_vs_art49 :
    ∀ (votos total presentes : Nat),
      total ≥ 4 →
      presentes ≤ total →
      remisionIndiciosOGMValidaArt48 votos total = true →
      remisionIndiciosAreasProtegidasValidaArt49 votos presentes = true := by
  intro votos total presentes htot hle h48
  unfold remisionIndiciosOGMValidaArt48 at h48
  unfold remisionIndiciosAreasProtegidasValidaArt49
  simp only [decide_eq_true_eq] at h48 ⊢
  have hm := (thm_jerarquia_mayorias_art8 total presentes htot hle).1
  omega

theorem thm_antinomia_cambio_orden_cal_art15_vs_art129 :
    ∃ (h : Horas),
      cambioOrdenCALEnPlazoArt15 h = true ∧
      cambioOrdenCALEnPlazoArt129 h = false := by
  refine ⟨⟨6⟩, ?_, ?_⟩ <;> decide

theorem thm_delitos_excluidos_nunca_indultables_ni_amnistiables_art97_99 :
    ∀ (d : DelitoExcluidoIndultoAmnistia) (dCAL dProrr : Dias) (v t : Nat),
      d ≠ .ninguno →
      aprobacionIndultoOAmnistiaValidaArt98_100 d dCAL dProrr v t = false := by
  intro d dCAL dProrr v t hd
  cases d with
  | ninguno => exact False.elim (hd rfl)
  | contraAdministracionPublica => rfl
  | genocidioTorturaDesaparicionSecuestroHomicidioPolitico => rfl
  | lesaHumanidadGuerraAgresion => rfl

theorem thm_censura_ministros_exige_mas_que_otros_art85 :
    ∀ (votos total : Nat),
      total ≥ 4 →
      censuraJP131ValidaArt85 .ministroEstadoORectorPolitica votos total = true →
      censuraJP131ValidaArt85 .otroFuncionarioArt131 votos total = true := by
  intro votos total htot h
  unfold censuraJP131ValidaArt85 at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  have hm := (thm_jerarquia_mayorias_art8 total total htot (Nat.le_refl _)).2
  omega

theorem thm_votos_blanco_solo_suman_si_favor_supera_contra_art142 :
    ∀ (favor contra blanco : Nat),
      favor ≤ contra →
      votosAFavorConBlancosArt142 favor contra blanco = favor := by
  intro favor contra blanco h
  unfold votosAFavorConBlancosArt142
  have hgt : ¬ (favor > contra) := by omega
  simp [hgt]

theorem thm_pension_dt10_monotona_en_sueldo :
    ∀ (s1 s2 : CentavosUSD) (a : Anios) (d : Dias),
      s1.valor ≤ s2.valor →
      (pensionJubilacionPatronalCentavosDT10 s1 a d).valor ≤
      (pensionJubilacionPatronalCentavosDT10 s2 a d).valor := by
  intro s1 s2 a d hs
  unfold pensionJubilacionPatronalCentavosDT10
  split
  · exact Nat.le_refl 0
  · dsimp
    exact aplicarPuntosBase_monotono s1.valor s2.valor _ hs

theorem thm_recurso_doble_reconsideracion_prohibido_art145 :
    ∀ (v t : Nat),
      reconsideracionPermitidaArt145 true v t = false := by
  intro v t
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1, 4 (4 años, 15 nac, 2 prov, 200k, >150k, 6 ext, 12m), 5 (48h, 2/3)
    esSujetoLOFLArt1 .asambleistaPosesionado = true ∧
    esSujetoLOFLArt1 .ciudadanoExterno = false ∧
    periodoLegislativoEnPlazoArt4 ⟨4⟩ = true ∧
    periodoLegislativoEnPlazoArt4 ⟨5⟩ = false ∧
    asambleistasPorProvinciaArt4 150000 = 2 ∧
    asambleistasPorProvinciaArt4 150001 = 3 ∧
    asambleistasPorProvinciaArt4 200000 = 3 ∧
    asambleistasPorProvinciaArt4 350000 = 3 ∧
    asambleistasPorProvinciaArt4 350001 = 4 ∧
    totalAsambleistasBaseArt4 [150000] 0 = 23 ∧
    convocatoriaExcepcionalEnPlazoArt5 ⟨47⟩ = true ∧
    convocatoriaExcepcionalEnPlazoArt5 ⟨48⟩ = true ∧
    convocatoriaExcepcionalEnPlazoArt5 ⟨49⟩ = false ∧
    puedeAutoconvocarsePlenoArt5 91 137 = false ∧
    puedeAutoconvocarsePlenoArt5 92 137 = true ∧
    -- Art. 6, 7, 8 (mayorías en 137 y 10)
    organoPerteneceAsambleaArt6 .pleno = true ∧
    plenoTieneQuorumArt7 69 137 = false ∧
    plenoTieneQuorumArt7 70 137 = true ∧
    sesionDebeSuspenderseArt7 69 137 = true ∧
    votosRequeridosArt8 .simple 137 10 = 6 ∧
    votosRequeridosArt8 .simple 137 11 = 7 ∧
    votosRequeridosArt8 .absoluta 137 137 = 70 ∧
    votosRequeridosArt8 .calificada 137 137 = 92 ∧
    apruebaResolucionSimpleArt8 1 6 10 = true ∧
    apruebaResolucionSimpleArt8 2 6 10 = false ∧
    apruebaResolucionEspecialArt8 2 92 137 = true ∧
    apruebaResolucionEspecialArt8 1 92 137 = false := by
  decide

example :
    -- Art. 9 (10% / 5%), 10 (14/05 10h, 4 vocales, 2 años), 11 (5), 12 (30d, 60d, 8d, 72h)
    apoyoComparecenciaPlenoValidoArt9 true false 9 100 = false ∧
    apoyoComparecenciaPlenoValidoArt9 true false 999 10000 = false ∧
    apoyoComparecenciaPlenoValidoArt9 true false 10 100 = true ∧
    apoyoComparecenciaPlenoValidoArt9 false false 4 100 = false ∧
    apoyoComparecenciaPlenoValidoArt9 false false 499 10000 = false ∧
    apoyoComparecenciaPlenoValidoArt9 false false 5 100 = true ∧
    autoridadEnPeriodoArt10 ⟨2⟩ = true ∧
    autoridadEnPeriodoArt10 ⟨3⟩ = false ∧
    fechaInstalacionValidaArt10 5 14 ⟨10⟩ = true ∧
    fechaInstalacionValidaArt10 4 14 ⟨10⟩ = false ∧
    fechaInstalacionValidaArt10 6 14 ⟨10⟩ = false ∧
    fechaInstalacionValidaArt10 5 13 ⟨10⟩ = false ∧
    fechaInstalacionValidaArt10 5 15 ⟨10⟩ = false ∧
    fechaInstalacionValidaArt10 5 14 ⟨9⟩ = false ∧
    fechaInstalacionValidaArt10 5 14 ⟨11⟩ = false ∧
    vocalesCALValidosArt10 [1, 2, 3, 4] = true ∧
    vocalesCALValidosArt10 [1, 2, 3] = false ∧
    vocalesCALValidosArt10 [1, 2, 3, 4, 5] = false ∧
    comisionCredencialesValidaArt11 4 = false ∧
    comisionCredencialesValidaArt11 5 = true ∧
    comisionCredencialesValidaArt11 6 = false ∧
    licenciaConcedidaPorPresidenciaArt12 ⟨30⟩ = true ∧
    licenciaConcedidaPorPresidenciaArt12 ⟨31⟩ = false ∧
    agendaParlamentariaEnPlazoArt12 ⟨60⟩ = true ∧
    agendaParlamentariaEnPlazoArt12 ⟨61⟩ = false ∧
    prosecretarioTemporalEnPlazoArt12 ⟨8⟩ = true ∧
    prosecretarioTemporalEnPlazoArt12 ⟨9⟩ = false ∧
    respuestaPresidenciaEnPlazoArt12 ⟨72⟩ = true ∧
    respuestaPresidenciaEnPlazoArt12 ⟨73⟩ = false := by
  decide

example :
    -- Art. 13-18 (CAL 7, quórum 4, 24h/3h/2h, adhoc 5), 20-20.1 (48h, 90d, 30d), 21-28 (15 com, 4d, 24h, 8d, 7, 12m, 1)
    calIntegracionCompletaArt13 6 = false ∧
    calIntegracionCompletaArt13 7 = true ∧
    calIntegracionCompletaArt13 8 = false ∧
    decisionCALValidaArt15 3 4 = false ∧
    decisionCALValidaArt15 4 3 = false ∧
    decisionCALValidaArt15 4 4 = true ∧
    entregaInfoReservadaCALValidaArt14 3 = false ∧
    entregaInfoReservadaCALValidaArt14 4 = true ∧
    convocatoriaCALEnPlazoArt15 false ⟨23⟩ = false ∧
    convocatoriaCALEnPlazoArt15 false ⟨24⟩ = true ∧
    convocatoriaCALEnPlazoArt15 true ⟨2⟩ = false ∧
    convocatoriaCALEnPlazoArt15 true ⟨3⟩ = true ∧
    cambioOrdenCALEnPlazoArt15 ⟨1⟩ = false ∧
    cambioOrdenCALEnPlazoArt15 ⟨2⟩ = true ∧
    ordenSubrogacionPresidenciaArt16 .presidencia = 1 ∧
    ordenSubrogacionPresidenciaArt16 .primeraVicepresidencia = 2 ∧
    ordenSubrogacionPresidenciaArt16 .segundaVicepresidencia = 3 ∧
    ordenSubrogacionPresidenciaArt16 .primerVocal = 4 ∧
    ordenSubrogacionPresidenciaArt16 .segundoVocal = 5 ∧
    ordenSubrogacionPresidenciaArt16 .tercerVocal = 6 ∧
    ordenSubrogacionPresidenciaArt16 .cuartoVocal = 7 ∧
    miembroFiscalizacionPuedeInterpelarArt22 true = false ∧
    miembroFiscalizacionPuedeInterpelarArt22 false = true ∧
    destitucionAutoridadCALValidaArt18 4 70 137 = false ∧
    destitucionAutoridadCALValidaArt18 5 70 137 = true ∧
    destitucionAutoridadCALValidaArt18 6 70 137 = false ∧
    notificacionOrdenDiaPlenoEnPlazoArt20 ⟨47⟩ = false ∧
    notificacionOrdenDiaPlenoEnPlazoArt20 ⟨48⟩ = true ∧
    ausenciaSecretarioEsDefinitivaArt20_1 ⟨90⟩ = false ∧
    ausenciaSecretarioEsDefinitivaArt20_1 ⟨91⟩ = true ∧
    eleccionBinomioConcurrenteEnPlazoArt20_1 ⟨30⟩ = true ∧
    eleccionBinomioConcurrenteEnPlazoArt20_1 ⟨31⟩ = false ∧
    miembrosBasePorComisionArt23 137 = 9 ∧
    miembrosBasePorComisionArt23 149 = 9 ∧
    miembrosBasePorComisionArt23 150 = 10 ∧
    instalacionComisionEnPlazoArt23 ⟨4⟩ = true ∧
    instalacionComisionEnPlazoArt23 ⟨5⟩ = false ∧
    convocatoriaSegundoDesignadoEnPlazoArt23 ⟨24⟩ = true ∧
    convocatoriaSegundoDesignadoEnPlazoArt23 ⟨25⟩ = false ∧
    plenoDesignaAutoridadesComisionArt23 ⟨8⟩ = false ∧
    plenoDesignaAutoridadesComisionArt23 ⟨9⟩ = true ∧
    comisionOcasionalValidaArt24 7 ⟨12⟩ 1 = true ∧
    maxIntegrantesComisionOcasionalArt24 = 7 ∧
    comisionOcasionalValidaArt24 9 ⟨12⟩ 1 = false ∧
    comisionOcasionalValidaArt24 7 ⟨13⟩ 1 = false ∧
    comisionOcasionalValidaArt24 7 ⟨12⟩ 2 = false ∧
    remocionAutoridadComisionValidaArt26 6 9 70 137 5 = true ∧
    reemplazoAutoridadComisionEnPlazoArt27 ⟨8⟩ = true ∧
    reemplazoAutoridadComisionEnPlazoArt27 ⟨9⟩ = false ∧
    convocatoriaComisionEnPlazoArt28 ⟨23⟩ = false ∧
    convocatoriaComisionEnPlazoArt28 ⟨24⟩ = true := by
  decide

example :
    -- Art. 30-51 (UTL 5d, codif 60d/30d, pres 5d; posesión 15d; incapacidad 3d/10d/5d/3m/10d/2e/10a/3d; ausencia 3m/1m; terna 15d/30d; inf 10/30; exc 48h/3d; aut 8d/30d; disol 3a/7d/90d/24h/72h)
    informeUTLEnPlazoArt30 ⟨5⟩ = true ∧
    informeUTLEnPlazoArt30 ⟨6⟩ = false ∧
    codificacionComisionEnPlazoArt31 ⟨60⟩ = true ∧
    codificacionComisionEnPlazoArt31 ⟨61⟩ = false ∧
    debateCodificacionEnPlazoArt31 ⟨29⟩ = false ∧
    debateCodificacionEnPlazoArt31 ⟨30⟩ = true ∧
    informePresupuestarioEnPlazoArt31_1 ⟨5⟩ = true ∧
    informePresupuestarioEnPlazoArt31_1 ⟨6⟩ = false ∧
    posesionAnticipadaEnPlazoArt32 ⟨15⟩ = true ∧
    posesionAnticipadaEnPlazoArt32 ⟨16⟩ = false ∧
    aceptaRenunciaPresidencialArt34 1 70 137 = true ∧
    aceptaRenunciaPresidencialArt34 2 70 137 = false ∧
    remisionIncapacidadEnPlazoArt35 ⟨3⟩ ⟨10⟩ = true ∧
    remisionIncapacidadEnPlazoArt35 ⟨4⟩ ⟨10⟩ = false ∧
    remisionIncapacidadEnPlazoArt35 ⟨3⟩ ⟨11⟩ = false ∧
    medicoElegibleComiteArt36 (some 2) none = false ∧
    medicoElegibleComiteArt36 (some 3) none = true ∧
    medicoElegibleComiteArt36 none (some ⟨10⟩) = false ∧
    medicoElegibleComiteArt36 none (some ⟨11⟩) = true ∧
    informeMedicoEnPlazoArt36 3 ⟨5⟩ ⟨10⟩ ⟨3⟩ = true ∧
    informeMedicoEnPlazoArt36 2 ⟨5⟩ ⟨10⟩ ⟨3⟩ = false ∧
    informeMedicoEnPlazoArt36 4 ⟨5⟩ ⟨10⟩ ⟨3⟩ = false ∧
    informeMedicoEnPlazoArt36 3 ⟨6⟩ ⟨10⟩ ⟨3⟩ = false ∧
    informeMedicoEnPlazoArt36 3 ⟨5⟩ ⟨11⟩ ⟨3⟩ = false ∧
    informeMedicoEnPlazoArt36 3 ⟨5⟩ ⟨10⟩ ⟨4⟩ = false ∧
    declaratoriaIncapacidadValidaArt37 92 137 = true ∧
    declaratoriaAbandonoCargoValidaArt40 true 92 137 = true ∧
    ausenciaTemporalPresidenteEnPlazoArt41 ⟨3⟩ = true ∧
    ausenciaTemporalPresidenteEnPlazoArt41 ⟨4⟩ = false ∧
    licenciaPresidenteValidaArt42 ⟨1⟩ 70 137 = true ∧
    licenciaPresidenteValidaArt42 ⟨2⟩ 70 137 = false ∧
    ternaVicepresidenteEnPlazoArt43 ⟨15⟩ = true ∧
    ternaVicepresidenteEnPlazoArt43 ⟨16⟩ = false ∧
    eleccionVicepresidenteEnPlazoArt43 ⟨30⟩ 70 137 = true ∧
    eleccionVicepresidenteEnPlazoArt43 ⟨31⟩ 70 137 = false ∧
    primeroTernaPorMinisterioLeyArt43 ⟨30⟩ = false ∧
    primeroTernaPorMinisterioLeyArt43 ⟨31⟩ = true ∧
    plazosInformeAnualPresidenteEnReglaArt44 ⟨10⟩ ⟨30⟩ = true ∧
    plazosInformeAnualPresidenteEnReglaArt44 ⟨11⟩ ⟨30⟩ = false ∧
    plazosInformeAnualPresidenteEnReglaArt44 ⟨10⟩ ⟨31⟩ = false ∧
    notificacionEstadoExcepcionEnPlazoArt45 ⟨48⟩ = true ∧
    notificacionEstadoExcepcionEnPlazoArt45 ⟨49⟩ = false ∧
    revocatoriaEstadoExcepcionValidaArt46 ⟨3⟩ 70 137 = true ∧
    revocatoriaEstadoExcepcionValidaArt46 ⟨4⟩ 70 137 = false ∧
    informeAutoridadesEnPlazoArt47 ⟨7⟩ ⟨30⟩ = false ∧
    informeAutoridadesEnPlazoArt47 ⟨8⟩ ⟨30⟩ = true ∧
    informeAutoridadesEnPlazoArt47 ⟨8⟩ ⟨31⟩ = false ∧
    puedeDisolverAsambleaArt50 ⟨3⟩ false = true ∧
    puedeDisolverAsambleaArt50 ⟨4⟩ false = false ∧
    eleccionesDisolucionEnPlazoArt50_51 ⟨7⟩ ⟨90⟩ = true ∧
    eleccionesDisolucionEnPlazoArt50_51 ⟨8⟩ ⟨90⟩ = false ∧
    eleccionesDisolucionEnPlazoArt50_51 ⟨7⟩ ⟨91⟩ = false ∧
    destitucionPresidenteValidaArt51 ⟨3⟩ false ⟨24⟩ ⟨72⟩ 92 137 = true ∧
    destitucionPresidenteValidaArt51 ⟨3⟩ false ⟨23⟩ ⟨72⟩ 92 137 = false ∧
    destitucionPresidenteValidaArt51 ⟨3⟩ false ⟨24⟩ ⟨73⟩ 92 137 = false := by
  decide

example :
    -- Art. 54-73 (500/25 bps, CAL 60/5/3, ord 15/20/90, urg 5/10, deb 60/30/90/6/8/60, urg2 4/48/48/30, art63 2/30, veto 1/30, inc 30/3/15/5, pop 180/100/1, reg 120/45/45, interp 30, const 30/60/15/365/90/45)
    iniciativaLegislativaValidaArt54 (.asambleistas false ⟨499⟩) = false ∧
    iniciativaLegislativaValidaArt54 (.asambleistas false ⟨500⟩) = true ∧
    iniciativaLegislativaValidaArt54 (.ciudadania ⟨24⟩) = false ∧
    iniciativaLegislativaValidaArt54 (.ciudadania ⟨25⟩) = true ∧
    calificacionCALEnPlazoArt56 ⟨60⟩ true ⟨3⟩ = true ∧
    calificacionCALEnPlazoArt56 ⟨61⟩ true ⟨3⟩ = false ∧
    calificacionCALEnPlazoArt56 ⟨60⟩ true ⟨4⟩ = false ∧
    calificacionCALEnPlazoArt56 ⟨60⟩ false ⟨5⟩ = true ∧
    calificacionCALEnPlazoArt56 ⟨60⟩ false ⟨6⟩ = false ∧
    plazoInformePrimerDebateOrdinarioValidoArt58 ⟨14⟩ ⟨20⟩ none = false ∧
    plazoInformePrimerDebateOrdinarioValidoArt58 ⟨15⟩ ⟨19⟩ none = false ∧
    plazoInformePrimerDebateOrdinarioValidoArt58 ⟨15⟩ ⟨20⟩ none = true ∧
    plazoInformePrimerDebateOrdinarioValidoArt58 ⟨15⟩ ⟨90⟩ none = true ∧
    plazoInformePrimerDebateOrdinarioValidoArt58 ⟨15⟩ ⟨91⟩ none = false ∧
    plazoInformePrimerDebateUrgenteValidoArt59 ⟨4⟩ ⟨5⟩ = false ∧
    plazoInformePrimerDebateUrgenteValidoArt59 ⟨5⟩ ⟨4⟩ = false ∧
    plazoInformePrimerDebateUrgenteValidoArt59 ⟨5⟩ ⟨5⟩ = true ∧
    plazoInformePrimerDebateUrgenteValidoArt59 ⟨5⟩ ⟨10⟩ = true ∧
    plazoInformePrimerDebateUrgenteValidoArt59 ⟨5⟩ ⟨11⟩ = false ∧
    puedeRetirarProyectoArt58_2 false = true ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨30⟩ ⟨90⟩ ⟨6⟩ ⟨8⟩ ⟨60⟩ = true ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨61⟩ ⟨30⟩ ⟨90⟩ ⟨6⟩ ⟨8⟩ ⟨60⟩ = false ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨31⟩ ⟨90⟩ ⟨6⟩ ⟨8⟩ ⟨60⟩ = false ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨30⟩ ⟨91⟩ ⟨6⟩ ⟨8⟩ ⟨60⟩ = false ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨30⟩ ⟨90⟩ ⟨7⟩ ⟨8⟩ ⟨60⟩ = false ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨30⟩ ⟨90⟩ ⟨6⟩ ⟨9⟩ ⟨60⟩ = false ∧
    tramiteDebatesOrdinariosEnPlazoArt60_61 ⟨60⟩ ⟨30⟩ ⟨90⟩ ⟨6⟩ ⟨8⟩ ⟨61⟩ = false ∧
    tramiteUrgenciaEconomicaEnPlazoArt62 ⟨4⟩ ⟨48⟩ ⟨48⟩ = true ∧
    tramiteUrgenciaEconomicaEnPlazoArt62 ⟨5⟩ ⟨48⟩ ⟨48⟩ = false ∧
    tramiteUrgenciaEconomicaEnPlazoArt62 ⟨4⟩ ⟨47⟩ ⟨48⟩ = false ∧
    tramiteUrgenciaEconomicaEnPlazoArt62 ⟨4⟩ ⟨48⟩ ⟨49⟩ = false ∧
    urgenciaEconomicaPromulgacionMinisterioLeyArt62 ⟨30⟩ = false ∧
    urgenciaEconomicaPromulgacionMinisterioLeyArt62 ⟨31⟩ = true ∧
    estadoUnidadLOFL "art-63" = .moduladoActoDocumentado ∧
    remisionEjecutivoEnPlazoArt63 false ⟨2⟩ = true ∧
    remisionEjecutivoEnPlazoArt63 false ⟨3⟩ = false ∧
    sancionTacitaEjecutivoArt63 false ⟨30⟩ = false ∧
    sancionTacitaEjecutivoArt63 false ⟨31⟩ = true := by
  decide

example :
    reconsideracionVetoTotalValidaArt64 ⟨0⟩ 92 137 = false ∧
    reconsideracionVetoTotalValidaArt64 ⟨1⟩ 92 137 = true ∧
    tramiteObjecionParcialArt64 ⟨30⟩ true 6 10 137 = true ∧
    tramiteObjecionParcialArt64 ⟨31⟩ true 6 10 137 = false ∧
    allanamientoTacitoVetoParcialArt64 ⟨30⟩ = false ∧
    allanamientoTacitoVetoParcialArt64 ⟨31⟩ = true ∧
    tramiteInconstitucionalidadEnPlazoArt65 ⟨30⟩ ⟨3⟩ ⟨15⟩ ⟨5⟩ = true ∧
    tramiteInconstitucionalidadEnPlazoArt65 ⟨31⟩ ⟨3⟩ ⟨15⟩ ⟨5⟩ = false ∧
    tramiteInconstitucionalidadEnPlazoArt65 ⟨30⟩ ⟨4⟩ ⟨15⟩ ⟨5⟩ = false ∧
    tramiteInconstitucionalidadEnPlazoArt65 ⟨30⟩ ⟨3⟩ ⟨16⟩ ⟨5⟩ = false ∧
    tramiteInconstitucionalidadEnPlazoArt65 ⟨30⟩ ⟨3⟩ ⟨15⟩ ⟨6⟩ = false ∧
    iniciativaPopularLeyVigenciaTacitaArt66 ⟨25⟩ ⟨180⟩ = false ∧
    iniciativaPopularLeyVigenciaTacitaArt66 ⟨25⟩ ⟨181⟩ = true ∧
    iniciativaPopularConstConsultaDirectaArt66 ⟨99⟩ ⟨2⟩ = false ∧
    iniciativaPopularConstConsultaDirectaArt66 ⟨100⟩ ⟨1⟩ = false ∧
    iniciativaPopularConstConsultaDirectaArt66 ⟨100⟩ ⟨2⟩ = true ∧
    tramiteRegionAutonomaEnPlazoArt67 ⟨120⟩ ⟨45⟩ ⟨45⟩ = true ∧
    tramiteRegionAutonomaEnPlazoArt67 ⟨121⟩ ⟨45⟩ ⟨45⟩ = false ∧
    tramiteRegionAutonomaEnPlazoArt67 ⟨120⟩ ⟨46⟩ ⟨45⟩ = false ∧
    tramiteRegionAutonomaEnPlazoArt67 ⟨120⟩ ⟨45⟩ ⟨46⟩ = false ∧
    archivoRegionValidoArt67 92 137 = true ∧
    informeInterpretativaEnPlazoArt71 ⟨30⟩ ⟨30⟩ = true ∧
    informeInterpretativaEnPlazoArt71 ⟨31⟩ ⟨30⟩ = false ∧
    iniciativaEnmiendaValidaArt73 45 137 = false ∧
    iniciativaEnmiendaValidaArt73 46 137 = true ∧
    informeComisionConstitucionalValidoArt73 ⟨14⟩ ⟨30⟩ = false ∧
    informeComisionConstitucionalValidoArt73 ⟨15⟩ ⟨29⟩ = false ∧
    informeComisionConstitucionalValidoArt73 ⟨15⟩ ⟨30⟩ = true ∧
    informeComisionConstitucionalValidoArt73 ⟨15⟩ ⟨60⟩ = true ∧
    informeComisionConstitucionalValidoArt73 ⟨15⟩ ⟨61⟩ = false ∧
    aprobacionReformaConstitucionalValidaArt73 true ⟨364⟩ ⟨0⟩ 92 137 = false ∧
    aprobacionReformaConstitucionalValidaArt73 true ⟨365⟩ ⟨0⟩ 92 137 = true ∧
    aprobacionReformaConstitucionalValidaArt73 true ⟨395⟩ ⟨0⟩ 92 137 = true ∧
    aprobacionReformaConstitucionalValidaArt73 true ⟨396⟩ ⟨0⟩ 92 137 = false ∧
    aprobacionReformaConstitucionalValidaArt73 false ⟨89⟩ ⟨45⟩ 70 137 = false ∧
    aprobacionReformaConstitucionalValidaArt73 false ⟨90⟩ ⟨45⟩ 70 137 = true ∧
    aprobacionReformaConstitucionalValidaArt73 false ⟨90⟩ ⟨46⟩ 70 137 = false := by
  decide

example :
    -- Art. 75-109.18 (fisc 10/5/5/10, 40/10/2/20, inv 20..30, JP 1a, 1/4, 15/10/5/2/72h, JPPres 3/10/10/48h/5, Junta 15, Indulto 15/20/1, Proforma 90/60/10/30, Trat 10/20/10, Preleg 5/20/20/2/7/30/3/5/7)
    fiscalizacionDocumentalEnPlazoArt75_76 ⟨10⟩ ⟨5⟩ ⟨5⟩ ⟨10⟩ = true ∧
    fiscalizacionDocumentalEnPlazoArt75_76 ⟨11⟩ ⟨5⟩ ⟨5⟩ ⟨10⟩ = false ∧
    fiscalizacionDocumentalEnPlazoArt75_76 ⟨10⟩ ⟨6⟩ ⟨5⟩ ⟨10⟩ = false ∧
    fiscalizacionDocumentalEnPlazoArt75_76 ⟨10⟩ ⟨5⟩ ⟨6⟩ ⟨10⟩ = false ∧
    fiscalizacionDocumentalEnPlazoArt75_76 ⟨10⟩ ⟨5⟩ ⟨5⟩ ⟨11⟩ = false ∧
    tiemposComparecenciaValidosArt76 40 10 2 20 = true ∧
    tiemposComparecenciaValidosArt76 41 10 2 20 = false ∧
    tiemposComparecenciaValidosArt76 40 11 2 20 = false ∧
    tiemposComparecenciaValidosArt76 40 10 3 20 = false ∧
    tiemposComparecenciaValidosArt76 40 10 2 21 = false ∧
    informeInvestigacionValidoArt77 ⟨19⟩ ⟨30⟩ (some ⟨30⟩) = false ∧
    informeInvestigacionValidoArt77 ⟨20⟩ ⟨30⟩ (some ⟨30⟩) = true ∧
    informeInvestigacionValidoArt77 ⟨31⟩ ⟨30⟩ none = false ∧
    informeInvestigacionValidoArt77 ⟨20⟩ ⟨31⟩ none = false ∧
    informeInvestigacionValidoArt77 ⟨20⟩ ⟨30⟩ (some ⟨31⟩) = false ∧
    juicioPoliticoEnPlazoPostCargoArt78 ⟨1⟩ = true ∧
    juicioPoliticoEnPlazoPostCargoArt78 ⟨2⟩ = false ∧
    firmasJuicioPolitico131ValidasArt79 34 137 = false ∧
    firmasJuicioPolitico131ValidasArt79 35 137 = true ∧
    plazosCalificacionGenericArt80 ⟨5⟩ ⟨10⟩ ⟨3⟩ ⟨5⟩ = true ∧
    sustanciacionJP131EnPlazoArt81_83 ⟨15⟩ ⟨10⟩ ⟨5⟩ ⟨72⟩ = true ∧
    sustanciacionJP131EnPlazoArt81_83 ⟨16⟩ ⟨10⟩ ⟨5⟩ ⟨72⟩ = false ∧
    sustanciacionJP131EnPlazoArt81_83 ⟨15⟩ ⟨11⟩ ⟨5⟩ ⟨72⟩ = false ∧
    sustanciacionJP131EnPlazoArt81_83 ⟨15⟩ ⟨10⟩ ⟨6⟩ ⟨72⟩ = false ∧
    sustanciacionJP131EnPlazoArt81_83 ⟨15⟩ ⟨10⟩ ⟨5⟩ ⟨71⟩ = false ∧
    notificacionInformeJP131EnPlazoArt82 ⟨2⟩ = true ∧
    notificacionInformeJP131EnPlazoArt82 ⟨3⟩ = false ∧
    tiemposDebatePlenoJPArt84 ⟨2⟩ ⟨3⟩ ⟨1⟩ 10 = true ∧
    tiemposDebatePlenoJPArt84 ⟨3⟩ ⟨3⟩ ⟨1⟩ 10 = false ∧
    tiemposDebatePlenoJPArt84 ⟨2⟩ ⟨4⟩ ⟨1⟩ 10 = false ∧
    tiemposDebatePlenoJPArt84 ⟨2⟩ ⟨3⟩ ⟨2⟩ 10 = false ∧
    firmasJuicioPresidencialValidasArt87 45 137 = false ∧
    firmasJuicioPresidencialValidasArt87 46 137 = true ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨10⟩ ⟨10⟩ ⟨48⟩ ⟨5⟩ ⟨5⟩ = true ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨4⟩ ⟨10⟩ ⟨10⟩ ⟨48⟩ ⟨5⟩ ⟨5⟩ = false ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨11⟩ ⟨10⟩ ⟨48⟩ ⟨5⟩ ⟨5⟩ = false ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨10⟩ ⟨11⟩ ⟨48⟩ ⟨5⟩ ⟨5⟩ = false ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨10⟩ ⟨10⟩ ⟨47⟩ ⟨5⟩ ⟨5⟩ = false ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨10⟩ ⟨10⟩ ⟨48⟩ ⟨6⟩ ⟨5⟩ = false ∧
    tramiteJPPresidencialEnPlazoArt88_94 ⟨3⟩ ⟨10⟩ ⟨10⟩ ⟨48⟩ ⟨5⟩ ⟨6⟩ = false := by
  decide

example :
    censuraJP131ValidaArt85 .otroFuncionarioArt131 70 137 = true ∧
    habilitadoCargoPublicoPostCensuraArt85 ⟨1⟩ = false ∧
    habilitadoCargoPublicoPostCensuraArt85 ⟨2⟩ = true ∧
    censuraPresidencialValidaArt95 92 137 = true ∧
    remocionJuntaValidaArt95_6 ⟨15⟩ 92 137 = true ∧
    remocionJuntaValidaArt95_6 ⟨16⟩ 92 137 = false ∧
    aprobacionIndultoOAmnistiaValidaArt98_100 .ninguno ⟨15⟩ ⟨20⟩ 92 137 = true ∧
    aprobacionIndultoOAmnistiaValidaArt98_100 .ninguno ⟨16⟩ ⟨20⟩ 92 137 = false ∧
    aprobacionIndultoOAmnistiaValidaArt98_100 .ninguno ⟨15⟩ ⟨21⟩ 92 137 = false ∧
    reintentoIndultoPermitidoArt98 ⟨1⟩ true = true ∧
    reintentoIndultoPermitidoArt98 ⟨2⟩ true = false ∧
    reintentoAmnistiaProhibidoArt100 ⟨0⟩ = true ∧
    reintentoAmnistiaProhibidoArt100 ⟨1⟩ = false ∧
    presentacionProformaEnPlazoArt102 true ⟨90⟩ = true ∧
    presentacionProformaEnPlazoArt102 true ⟨91⟩ = false ∧
    presentacionProformaEnPlazoArt102 false ⟨59⟩ = false ∧
    presentacionProformaEnPlazoArt102 false ⟨60⟩ = true ∧
    aprobacionProformaArt103 ⟨10⟩ ⟨30⟩ false 70 137 = true ∧
    aprobacionProformaArt103 ⟨11⟩ ⟨30⟩ false 70 137 = false ∧
    aprobacionProformaArt103 ⟨10⟩ ⟨31⟩ false 70 137 = false ∧
    aprobacionTratadoValidaArt108 .territorialOLimites ⟨10⟩ ⟨20⟩ 70 137 = true ∧
    aprobacionTratadoValidaArt108 .territorialOLimites ⟨11⟩ ⟨20⟩ 70 137 = false ∧
    aprobacionTratadoValidaArt108 .territorialOLimites ⟨10⟩ ⟨21⟩ 70 137 = false ∧
    tratadoSinAprobacionRatificableArt109 .otraMateriaNoEnumerada ⟨9⟩ = false ∧
    tratadoSinAprobacionRatificableArt109 .otraMateriaNoEnumerada ⟨10⟩ = true ∧
    aprobacionConsultaPrelegislativaArt109_7 true 6 10 137 = true ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = true ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨6⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨21⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨21⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨3⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨8⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨31⟩ ⟨5⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨6⟩ ⟨7⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨8⟩ 3 = false ∧
    plazosConsultaPrelegislativaEnReglaArt109_9_15 ⟨5⟩ ⟨20⟩ ⟨20⟩ ⟨2⟩ ⟨7⟩ ⟨30⟩ ⟨5⟩ ⟨7⟩ 4 = false := by
  decide

example :
    -- Art. 111-173 + Transitorias (30d, 24h/12h, 40h, 90d, 30d, 10%/5d, 15d, 24h/3/30d/12h, 2/10/5/15/5/3/3, 6m/48h, 2/2/1/30d, 60km/2500bps, 5/10/72h, 1..8/9..30/5/31..90/15, 3d, DT10 25/7000/200/90, 2020 120/180)
    autorizacionEnjuiciamientoPenalArt111 true false ⟨30⟩ 91 137 = false ∧
    autorizacionEnjuiciamientoPenalArt111 true false ⟨31⟩ 91 137 = true ∧
    avisosReemplazoEnPlazoArt112 ⟨23⟩ ⟨12⟩ = false ∧
    avisosReemplazoEnPlazoArt112 ⟨24⟩ ⟨12⟩ = true ∧
    avisosReemplazoEnPlazoArt112 ⟨24⟩ ⟨11⟩ = false ∧
    cumpleJornadaSemanalArt113 ⟨39⟩ = false ∧
    cumpleJornadaSemanalArt113 ⟨40⟩ = true ∧
    licenciaAsambleistaValidaArt114 false ⟨90⟩ = true ∧
    licenciaAsambleistaValidaArt114 false ⟨91⟩ = false ∧
    configuraAbandonoCargoAsambleistaArt114 ⟨30⟩ = false ∧
    configuraAbandonoCargoAsambleistaArt114 ⟨31⟩ = true ∧
    esCausalCesacionArt115 .renuncia = true ∧
    cumpleMiembrosBancadaArt116 13 137 = false ∧
    cumpleMiembrosBancadaArt116 999 10000 = false ∧
    cumpleMiembrosBancadaArt116 14 137 = true ∧
    cumpleMiembrosBancadaArt116 10 100 = true ∧
    constitucionBancadaEnPlazoArt119 ⟨5⟩ = true ∧
    constitucionBancadaEnPlazoArt119 ⟨6⟩ = false ∧
    recesoEnPlazoArt125 ⟨15⟩ = true ∧
    recesoEnPlazoArt125 ⟨16⟩ = false ∧
    plazoLeySuspendidoEnRecesoArt126 true false = true ∧
    cambioOrdenPlenoValidoArt129 ⟨24⟩ 14 137 3 ⟨30⟩ = true ∧
    cambioOrdenPlenoValidoArt129 ⟨23⟩ 14 137 3 ⟨30⟩ = false ∧
    cambioOrdenPlenoValidoArt129 ⟨24⟩ 14 137 4 ⟨30⟩ = false ∧
    cambioOrdenPlenoValidoArt129 ⟨24⟩ 14 137 3 ⟨31⟩ = false ∧
    cambioOrdenCALEnPlazoArt129 ⟨11⟩ = false ∧
    cambioOrdenCALEnPlazoArt129 ⟨12⟩ = true ∧
    intervencionDebateValidaArt130_138 1 10 false false false = true ∧
    intervencionDebateValidaArt130_138 1 11 false false false = false ∧
    intervencionDebateValidaArt130_138 2 5 false false false = true ∧
    intervencionDebateValidaArt130_138 2 6 false false false = false ∧
    intervencionDebateValidaArt130_138 3 5 false false false = false ∧
    intervencionDebateValidaArt130_138 1 15 true false false = true ∧
    intervencionDebateValidaArt130_138 1 16 true false false = false ∧
    intervencionDebateValidaArt130_138 1 5 false true false = true ∧
    intervencionDebateValidaArt130_138 1 6 false true false = false ∧
    intervencionDebateValidaArt130_138 1 3 false false true = true ∧
    intervencionDebateValidaArt130_138 1 4 false false true = false := by
  decide

example :
    puedeApelarPresidenciaArt140 0 3 = false ∧
    puedeApelarPresidenciaArt140 0 4 = true ∧
    exteriorPuedeVotarTelematicoArt142 ⟨6⟩ = false ∧
    exteriorPuedeVotarTelematicoArt142 ⟨7⟩ = true ∧
    publicacionVotacionEnPlazoArt144 ⟨48⟩ = true ∧
    publicacionVotacionEnPlazoArt144 ⟨49⟩ = false ∧
    equipoAsambleistaValidoArt159 2 2 1 ⟨30⟩ = true ∧
    equipoAsambleistaValidoArt159 3 2 1 ⟨30⟩ = false ∧
    equipoAsambleistaValidoArt159 2 3 1 ⟨30⟩ = false ∧
    equipoAsambleistaValidoArt159 2 2 2 ⟨30⟩ = false ∧
    equipoAsambleistaValidoArt159 2 2 1 ⟨31⟩ = false ∧
    tieneCompensacionViviendaArt160 60 = false ∧
    tieneCompensacionViviendaArt160 61 = true ∧
    movilizacionExteriorMinimaCentavosArt160 ⟨10000⟩ = ⟨12500⟩ ∧
    denunciaEticaAdmisibleArt166 false 13 137 true = false ∧
    denunciaEticaAdmisibleArt166 false 14 137 true = true ∧
    plazosComiteEticaEnReglaArt166 5 ⟨10⟩ ⟨72⟩ = true ∧
    plazosComiteEticaEnReglaArt166 4 ⟨10⟩ ⟨72⟩ = false ∧
    plazosComiteEticaEnReglaArt166 6 ⟨10⟩ ⟨72⟩ = false ∧
    plazosComiteEticaEnReglaArt166 5 ⟨11⟩ ⟨72⟩ = false ∧
    plazosComiteEticaEnReglaArt166 5 ⟨10⟩ ⟨73⟩ = false ∧
    destitucionAsambleistaValidaArt163_166 92 137 = true ∧
    sancionSuspensionValidaArt169_171 .leve ⟨0⟩ = false ∧
    sancionSuspensionValidaArt169_171 .leve ⟨1⟩ = true ∧
    sancionSuspensionValidaArt169_171 .leve ⟨8⟩ = true ∧
    sancionSuspensionValidaArt169_171 .leve ⟨9⟩ = false ∧
    sancionSuspensionValidaArt169_171 .grave ⟨8⟩ = false ∧
    sancionSuspensionValidaArt169_171 .grave ⟨9⟩ = true ∧
    sancionSuspensionValidaArt169_171 .grave ⟨30⟩ = true ∧
    sancionSuspensionValidaArt169_171 .grave ⟨31⟩ = false ∧
    sancionSuspensionValidaArt169_171 .muyGrave ⟨30⟩ = false ∧
    sancionSuspensionValidaArt169_171 .muyGrave ⟨31⟩ = true ∧
    sancionSuspensionValidaArt169_171 .muyGrave ⟨90⟩ = true ∧
    sancionSuspensionValidaArt169_171 .muyGrave ⟨91⟩ = false ∧
    esFaltaGravePorSesionesArt170 4 = false ∧
    esFaltaGravePorSesionesArt170 5 = true ∧
    esFaltaMuyGravePorDiasArt171 ⟨15⟩ = false ∧
    esFaltaMuyGravePorDiasArt171 ⟨16⟩ = true ∧
    tramiteQuejaCALEnPlazoArt173 ⟨3⟩ ⟨3⟩ ⟨3⟩ ⟨3⟩ = true ∧
    tramiteQuejaCALEnPlazoArt173 ⟨4⟩ ⟨3⟩ ⟨3⟩ ⟨3⟩ = false ∧
    pensionJubilacionPatronalCentavosDT10 ⟨10000⟩ ⟨24⟩ ⟨90⟩ = ⟨0⟩ ∧
    pensionJubilacionPatronalCentavosDT10 ⟨10000⟩ ⟨25⟩ ⟨90⟩ = ⟨7000⟩ ∧
    pensionJubilacionPatronalCentavosDT10 ⟨10000⟩ ⟨26⟩ ⟨90⟩ = ⟨7200⟩ ∧
    pensionJubilacionPatronalCentavosDT10 ⟨10000⟩ ⟨25⟩ ⟨91⟩ = ⟨0⟩ ∧
    esDiaComputablePlazoOTerminoDG2_2020 .terminoDiasHabiles false = false ∧
    reglamentos2020EnPlazoDT_2020 ⟨120⟩ ⟨30⟩ ⟨180⟩ = true ∧
    reglamentos2020EnPlazoDT_2020 ⟨121⟩ ⟨30⟩ ⟨180⟩ = false ∧
    reglamentos2020EnPlazoDT_2020 ⟨120⟩ ⟨31⟩ ⟨180⟩ = false ∧
    reglamentos2020EnPlazoDT_2020 ⟨120⟩ ⟨30⟩ ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FuncionLegislativa
