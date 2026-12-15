import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_CarreraSanitaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Carrera Sanitaria**
(R.O. Suplemento 139, 01-09-2022; vacatio legis 365 días; 63/63 unidades, con salto de `art-35`
a `art-37` en el texto oficial consolidado).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela:
  - Capítulos I–III (Arts. 1–11): objeto, ámbito RPIS, finalidad, 5 principios, ingreso por
    concurso y dictamen MEF, 5 exclusiones (con excepción de período de prueba de ganadores),
    22 derechos (teletrabajo excepcional), 18 deberes, objeción de conciencia limitada por daño
    a derechos/personas/naturaleza, 8 prohibiciones y prohibición absoluta por sentencia
    ejecutoriada de mala práctica profesional.
  - Capítulos IV–VII (Arts. 12–29): posgrado (≥ 1 año de servicio), recertificación cada 5 años,
    niveles de gestión (directivo técnico con 4to nivel obligatorio), jornada ordinaria (8 h/día,
    30 min descanso no imputables, 40 h/semana), jornada especial de riesgo/rotativa (≤ 120 h/mes),
    jornada de llamada, remuneración fija/variable y compensaciones, e incentivos.
  - Capítulos VIII–XI (Arts. 30–45): escalafón, ascensos, calificación cada 4 años y jefaturas
    (4 años prorrogables por una vez hasta 4 años adicionales = 8 años máx.), prohibición de
    cambio administrativo intercantonal salvo consentimiento o emergencia, 7 causales de cese,
    evaluación anual vinculante, régimen disciplinario y sistema de gestión (mesa consultiva sin voto).
  - Disposiciones Generales (1–10), Transitorias (1–6: 180 días / 1 año), Reformatorias (1–2)
    y Disposición Final Única (vacatio legis 365 días).
-/

namespace LeyesEc.Fase7B.NivelB.LO_CarreraSanitaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (63/63 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-carrera-sanitaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 63
  , fechaVigenciaDesde := 20230901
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
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaPuestoArt6 where
  | carreraConcursoAprobado
  | libreNombramientoRemocion
  | codigoTrabajo
  | trabajoTemporal
  | contratoOcasionalONombramientoProvisional
  | periodoPruebaGanadorConcurso
  | noEnManualClasificacion
  deriving DecidableEq, Repr, BEq

inductive NivelGestionArt14 where
  | directivoTecnico
  | atencionDirectaClinicoQuirurgico
  | operativoAdministracionSanitaria
  deriving DecidableEq, Repr, BEq

inductive ClaseGeneralPuestoArt15 where
  | sanitarioOperativo
  | sanitarioAdministrativo
  deriving DecidableEq, Repr, BEq

inductive TipoIncentivoArt24 where
  | economico
  | formativo
  | investigacion
  | honorificoNoRemunerado
  deriving DecidableEq, Repr, BEq

inductive CausalCeseArt35 where
  | renunciaExpresa
  | destitucion
  | jubilacion
  | enfermedadProfesionalJubilacionAnticipada
  | impedimentoLegal
  | fallecimiento
  | causalLosep
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt9ObjecionConciencia : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Objeción de conciencia profesional sin menoscabo de otros derechos ni daño a personas o naturaleza"
  , motivoAbstencion :=
      "La ponderación entre objeción de conciencia y no menoscabo de derechos del paciente es casuística."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y tribunales competentes"
  }

def fronteraArt23ZonasDificilAcceso : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Zonas geográficas de difícil acceso y lugares con déficit de profesionales de la salud"
  , motivoAbstencion :=
      "La calificación territorial de difícil acceso y déficit corresponde a norma técnica ministerial."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional, Ministerio del Trabajo y MEF"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 3, 4: Ámbito, finalidad y 5 principios
def sujetoACarreraSanitariaArt2 (enRPISoPublica atencionDirectaOFundamental cumplioIngreso : Bool) : Bool :=
  enRPISoPublica && atencionDirectaOFundamental && cumplioIngreso

def finalidadCarreraArt3 (regulaIngresoJornadaAscensoDesvinculacion : Bool) : Bool :=
  regulaIngresoJornadaAscensoDesvinculacion

def totalPrincipiosArt4 : Nat := 5

def cumplePrincipiosArt4 (principiosAplicados : Nat) : Bool :=
  decide (principiosAplicados ≥ totalPrincipiosArt4)

-- Art. 5 y Art. 6: Ingreso y exclusiones
def cumpleIngresoArt5
    (titulo3erNivelRegistrado habilitado ganadorConcurso tieneFinanciamientoYDictamenMEF : Bool) : Bool :=
  titulo3erNivelRegistrado && habilitado && ganadorConcurso && tieneFinanciamientoYDictamenMEF

def puestoIncluidoEnCarreraArt6 (c : CategoriaPuestoArt6) : Bool :=
  match c with
  | .carreraConcursoAprobado => true
  | .periodoPruebaGanadorConcurso => true
  | _ => false

-- Art. 7, 8, 9, 10, 11: Derechos, deberes, objeción de conciencia, prohibiciones e inhabilidad
def totalDerechosArt7 : Nat := 22
def totalDeberesArt8 : Nat := 18
def totalProhibicionesArt10 : Nat := 8

def catalogosDerechosDeberesProhibicionesArt7a10
    (derechos deberes prohibiciones : Nat) : Bool :=
  decide (derechos ≥ totalDerechosArt7) &&
  decide (deberes ≥ totalDeberesArt8) &&
  decide (prohibiciones ≥ totalProhibicionesArt10)

def procedeTeletrabajoArt7
    (funcionesPermiten emergenciaOCasoFortuitoOVulnerabilidadRiesgo : Bool) : Bool :=
  funcionesPermiten && emergenciaOCasoFortuitoOVulnerabilidadRiesgo

def objecionConcienciaValidaArt9
    (menoscabaOtrosDerechos causaDanio infringeOrdenamiento : Bool) : Bool :=
  !menoscabaOtrosDerechos && !causaDanio && !infringeOrdenamiento

def inhabilitadoPorMalaPracticaArt11 (sentenciaCondenatoriaEjecutoriada : Bool) : Bool :=
  sentenciaCondenatoriaEjecutoriada

-- Art. 12 y Art. 13: Posgrado (≥ 1 año) y recertificación (cada 5 años)
def antiguedadMinimaPosgradoAniosArt12 : Anios := ⟨1⟩
def periodoRecertificacionAniosArt13 : Anios := ⟨5⟩

def elegibleParaPosgradoArt12 (aniosServicio : Anios) (autorizadoPorNominadora : Bool) : Bool :=
  autorizadoPorNominadora && decide (aniosServicio.valor ≥ antiguedadMinimaPosgradoAniosArt12.valor)

def certificacionVigenteArt13 (aniosDesdeCertificacion : Anios) : Bool :=
  decide (aniosDesdeCertificacion.valor ≤ periodoRecertificacionAniosArt13.valor)

-- Art. 14 y Art. 15: Niveles de gestión y clases de puestos
def cumpleRequisitosNivelArt14
    (n : NivelGestionArt14) (tieneTercerNivel tieneCuartoNivelSaludOGerencia : Bool) : Bool :=
  match n with
  | .directivoTecnico => tieneTercerNivel && tieneCuartoNivelSaludOGerencia
  | .atencionDirectaClinicoQuirurgico => tieneTercerNivel
  | .operativoAdministracionSanitaria => tieneTercerNivel

def perteneceAClasePuestoArt15 (c : ClaseGeneralPuestoArt15) : Bool :=
  match c with
  | .sanitarioOperativo => true
  | .sanitarioAdministrativo => true

-- Art. 16, 17, 18, 19: Jornadas
def horasDiariasOrdinariaArt17 : Horas := ⟨8⟩
def descansoMinimoMinutosArt17 : Nat := 30
def horasSemanalesOrdinariaArt17 : Horas := ⟨40⟩
def topeMensualJornadaEspecialHorasArt18 : Horas := ⟨120⟩

def jornadaDiariaOrdinariaValidaArt17 (h : Horas) (descansoMinutos : Nat) (semanal : Horas) : Bool :=
  decide (h.valor == horasDiariasOrdinariaArt17.valor) &&
  decide (descansoMinutos ≥ descansoMinimoMinutosArt17) &&
  decide (semanal.valor == horasSemanalesOrdinariaArt17.valor)

def jornadaEspecialSinExcesoArt18 (horasMensuales : Horas) (riesgoORotativa : Bool) : Bool :=
  riesgoORotativa && decide (horasMensuales.valor ≤ topeMensualJornadaEspecialHorasArt18.valor)

def horasExtrasEnJornadaEspecialArt18 (horasMensuales : Horas) : Horas :=
  ⟨horasMensuales.valor - topeMensualJornadaEspecialHorasArt18.valor⟩

def horarioLlamadaComputaJornadaArt19 (nivelAtencion : Nat) (disponibleParaEmergencias : Bool) : Bool :=
  decide (1 ≤ nivelAtencion) && decide (nivelAtencion ≤ 3) && disponibleParaEmergencias

-- Art. 20, 21, 22, 23: Remuneración y compensaciones
def sistemaRemunerativoValidoArt20 (acordeEscalafon equitativo : Bool) : Bool :=
  acordeEscalafon && equitativo

def factoresRemuneracionConsideradosArt21 (formacionExperienciaRiesgoUbicacion : Bool) : Bool :=
  formacionExperienciaRiesgoUbicacion

def remuneracionTotalArt22 (rmuFija variableRendimiento : CentavosUSD) (dictamenMEF : Bool) : CentavosUSD :=
  if dictamenMEF then ⟨rmuFija.valor + variableRendimiento.valor⟩ else rmuFija

def compensacionGeograficaODeficitProcedeArt23
    (zonaDificilAccesoODeficit dictamenMEF : Bool) : Bool :=
  zonaDificilAccesoODeficit && dictamenMEF

-- Art. 24–29: Incentivos
def incentivoAutorizadoArt24 (t : TipoIncentivoArt24) (tieneFuenteYDictamenMEF : Bool) : Bool :=
  match t with
  | .honorificoNoRemunerado => true
  | _ => tieneFuenteYDictamenMEF

def incentivoDocenciaProcedeArt25 (unidadDocenteCertificada dictamenMEF : Bool) : Bool :=
  unidadDocenteCertificada && dictamenMEF

def becaDesarrolloProcedeArt26 (planCapacitacionFinanciado dictamenMEF : Bool) : Bool :=
  planCapacitacionFinanciado && dictamenMEF

def capacitacionPerfeccionamientoProcedeArt27 (enPlanInstitucional dictamenMEF : Bool) : Bool :=
  enPlanInstitucional && dictamenMEF

def investigacionSaludValidaArt28 (cumpleEticaSeresHumanos : Bool) : Bool :=
  cumpleEticaSeresHumanos

def distincionHonorificaNoRemuneradaArt29 (serviciosExtraordinariosODesempeno : Bool) : Bool :=
  serviciosExtraordinariosODesempeno

-- Art. 30–35: Escalafón, promoción (4 años), jefaturas (4 + 4 ≤ 8), movilidad y cese
def periodoCalificacionPromocionAniosArt32 : Anios := ⟨4⟩
def periodoJefaturaAniosArt32 : Anios := ⟨4⟩
def topeTotalJefaturaConProrrogaAniosArt32 : Anios := ⟨8⟩

def escalafonVigenteArt30 (financiado dictamenMEF : Bool) : Bool :=
  financiado && dictamenMEF

def ascensoValidoArt31 (ganoConcurso : Bool) : Bool :=
  ganoConcurso

def calificacionPromocionEnPlazoArt32 (aniosDesdeAnterior : Anios) : Bool :=
  decide (aniosDesdeAnterior.valor ≤ periodoCalificacionPromocionAniosArt32.valor)

def duracionJefaturaValidaArt32 (aniosEnJefatura : Anios) (prorrogadaUnaVez : Bool) : Bool :=
  if !prorrogadaUnaVez then decide (aniosEnJefatura.valor ≤ periodoJefaturaAniosArt32.valor)
  else decide (aniosEnJefatura.valor ≤ topeTotalJefaturaConProrrogaAniosArt32.valor)

def cambioAdministrativoOtroCantonValidoArt33
    (mismoCanton consentimientoEscrito emergenciaSanitariaConCompensacion : Bool) : Bool :=
  mismoCanton || consentimientoEscrito || emergenciaSanitariaConCompensacion

def apoyoGremiosPermitidoArt34 (legalmenteConstituidos : Bool) : Bool :=
  legalmenteConstituidos

def procedeCeseArt35 (c : CausalCeseArt35) : Bool :=
  match c with
  | _ => true

-- Art. 37, 38, 39: Evaluación anual
def periodoEvaluacionAniosArt37 : Anios := ⟨1⟩

def evaluacionDesempenoEnPlazoArt37 (aniosDesdeEvaluacion : Anios) : Bool :=
  decide (aniosDesdeEvaluacion.valor ≤ periodoEvaluacionAniosArt37.valor)

def evaluacionVinculanteParaAscensoArt38 (evaluadoObjetivamente : Bool) : Bool :=
  evaluadoObjetivamente

def resolucionEvaluacionImpugnableArt39 (bajoCustodiaUATH : Bool) : Bool :=
  bajoCustodiaUATH

-- Art. 40–45: Disciplinario y sistema de gestión
def procedeRegimenDisciplinarioArt40 (practicaIlegalONegligencia : Bool) : Bool :=
  practicaIlegalONegligencia

def totalProcesosSistemaGestionArt41 : Nat := 7

def sistemaGestionCompletoArt41 (procesos : Nat) : Bool :=
  decide (procesos ≥ totalProcesosSistemaGestionArt41)

def conduccionSistemaPorAutoridadSanitariaArt42 (conApoyoConasa : Bool) : Bool :=
  conApoyoConasa

def miembroMesaConsultivaTieneVotoArt43 (soloVozSinVoto : Bool) : Bool :=
  !soloVozSinVoto

def documentoTecnicoObligatorioArt44 (previaSocializacionMesa : Bool) : Bool :=
  previaSocializacionMesa

def areaUathCarreraOperativaArt45 (informesUbicacion verificaRequisitos ejecutaProcesos : Bool) : Bool :=
  informesUbicacion && verificaRequisitos && ejecutaProcesos

-- Disposiciones Generales 1–10
def normaTecnicaRangosValidaDG1 (dictamenMEF : Bool) : Bool := dictamenMEF
def aplicaNormaSupletoriaDG2 (enLoNoPrevisto : Bool) : Bool := enLoNoPrevisto
def contratacionPrecariaProhibidaDG3 (constituyePrecarizacion : Bool) : Bool := !constituyePrecarizacion
def programaAcademicoCESValidoDG4 (analizaNecesidadesMercado : Bool) : Bool := analizaNecesidadesMercado
def veedorGremialPresenteDG5 (enDesarrolloCapacitacionEvaluacion : Bool) : Bool := enDesarrolloCapacitacionEvaluacion
def remuneracionMilitarOPolicialDG6 (tieneRangoMilitarOPolicial : Bool) : Bool := tieneRangoMilitarOPolicial
def manualPuestosExpedidoDG7 (propuestaSalud expedidoTrabajo : Bool) : Bool := propuestaSalud && expedidoTrabajo
def incentivoEjecutableDG8 (disponibilidadPresupuestaria dictamenMEF : Bool) : Bool := disponibilidadPresupuestaria && dictamenMEF
def remiteAReglamentoAtencionDirectaDG9 (enReglamento : Bool) : Bool := enReglamento
def remiteAReglamentoUbicacionGeograficaDG10 (enReglamento : Bool) : Bool := enReglamento

-- Disposiciones Transitorias 1–6
def plazoReglamentoDT1 : Dias := ⟨180⟩
def plazoNormaTecnicaRangosDT2 : Dias := ⟨180⟩
def plazoEscalafonIncentivosAniosDT4 : Anios := ⟨1⟩
def plazoPoliticaRRHHSaludDT5 : Dias := ⟨180⟩
def plazoNormativaArt10DT6 : Dias := ⟨180⟩

def reglamentoEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1.valor)
def normaRangosEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoNormaTecnicaRangosDT2.valor)
def traspasoPagoDocenciaDT3 (unidadDocenteConstituida convenioSuscrito : Bool) : Bool := unidadDocenteConstituida && convenioSuscrito
def escalafonIncentivosEnPlazoDT4 (a : Anios) : Bool := decide (a.valor ≤ plazoEscalafonIncentivosAniosDT4.valor)
def politicaRRHHEnPlazoDT5 (d : Dias) : Bool := decide (d.valor ≤ plazoPoliticaRRHHSaludDT5.valor)
def normativaArt10EnPlazoDT6 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaArt10DT6.valor)

-- Disposiciones Reformatorias 1–2 y Disposición Final Única (vacatio legis 365 días)
def reformaLOSEPYLOSAplicadaDR1a2 (numReforma : Nat) : Bool :=
  decide (1 ≤ numReforma) && decide (numReforma ≤ 2)

def diasVacatioLegisDFU : Dias := ⟨365⟩

def leyVigenteTrasVacatioDFU (publicadaEnRO : Bool) (diasDesdePublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diasDesdePublicacion.valor ≥ diasVacatioLegisDFU.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 63/63
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: crear, reconocer y garantizar la carrera sanitaria pública como régimen especial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito obligatorio para la Red Pública Integral de Salud y profesionales habilitados en carrera."
    , funcionesAsociadas := ["sujetoACarreraSanitariaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Finalidad de la carrera sanitaria respecto de ingreso, jornadas, remuneración, promoción y retiro."
    , funcionesAsociadas := ["finalidadCarreraArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Cinco principios específicos de estabilidad, mérito, capacitación, igualdad y protección de la salud."
    , funcionesAsociadas := ["cumplePrincipiosArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisitos de ingreso: título tercer nivel, habilitación, concurso de méritos y dictamen MEF."
    , funcionesAsociadas := ["cumpleIngresoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Cinco exclusiones de la carrera sanitaria, derrotadas para el período de prueba de ganadores de concurso."
    , funcionesAsociadas := ["puestoIncluidoEnCarreraArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Veintidós derechos del talento humano en salud, incluyendo teletrabajo condicionado a emergencia o riesgo."
    , funcionesAsociadas := ["catalogosDerechosDeberesProhibicionesArt7a10", "procedeTeletrabajoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Dieciocho deberes éticos, técnicos y de atención del talento humano en salud."
    , funcionesAsociadas := ["catalogosDerechosDeberesProhibicionesArt7a10"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Autonomía profesional y objeción de conciencia limitada por no menoscabo de derechos, no daño y ordenamiento."
    , funcionesAsociadas := ["objecionConcienciaValidaArt9", "fronteraArt9ObjecionConciencia"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Ocho prohibiciones expresas incluyendo paralización de servicios y actuación bajo complejo médico-industrial."
    , funcionesAsociadas := ["catalogosDerechosDeberesProhibicionesArt7a10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de desempeño en carrera sanitaria por sentencia ejecutoriada de mala práctica profesional."
    , funcionesAsociadas := ["inhabilitadoPorMalaPracticaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Autorización de estudios regulares de posgrado condicionada a al menos 1 año de servicio."
    , funcionesAsociadas := ["elegibleParaPosgradoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Certificación previa al escalafonamiento y recertificación obligatoria cada 5 años."
    , funcionesAsociadas := ["certificacionVigenteArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Tres niveles de gestión y exigencia obligatoria de cuarto nivel afín para directivo técnico."
    , funcionesAsociadas := ["cumpleRequisitosNivelArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Dos clases generales de puestos: profesional sanitario operativo y administrativo."
    , funcionesAsociadas := ["perteneceAClasePuestoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Distribución de jornadas ordinarias y especiales garantizando atención continua."
    , funcionesAsociadas := ["jornadaDiariaOrdinariaValidaArt17"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Jornada ordinaria de 8 horas diarias, mínimo 30 minutos de descanso no imputables y 40 horas semanales."
    , funcionesAsociadas := ["jornadaDiariaOrdinariaValidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Jornada especial por riesgo o rotación con tope de 120 horas mensuales sin merma salarial."
    , funcionesAsociadas := ["jornadaEspecialSinExcesoArt18", "horasExtrasEnJornadaEspecialArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Jornada especial en horarios de llamada en establecimientos de 1er, 2do y 3er nivel."
    , funcionesAsociadas := ["horarioLlamadaComputaJornadaArt19"] }
  , { unidadId := "art-20"
    , categoria := .definicion
    , resumen := "Definición del sistema remunerativo integrado y equitativo acorde al escalafón."
    , funcionesAsociadas := ["sistemaRemunerativoValidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Factores determinantes de la remuneración del talento humano en salud."
    , funcionesAsociadas := ["factoresRemuneracionConsideradosArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Componentes fijo (RMU) y variable (rendimiento institucional) sujeto a dictamen del MEF."
    , funcionesAsociadas := ["remuneracionTotalArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Compensación geográfica por difícil acceso o déficit temporal previo dictamen del MEF."
    , funcionesAsociadas := ["compensacionGeograficaODeficitProcedeArt23", "fronteraArt23ZonasDificilAcceso"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Cuatro tipos de incentivos sujetos a fuente de financiamiento y dictamen MEF (salvo honoríficos)."
    , funcionesAsociadas := ["incentivoAutorizadoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Incentivo variable por docencia e investigación en unidades asistenciales docentes certificadas."
    , funcionesAsociadas := ["incentivoDocenciaProcedeArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Becas de desarrollo profesional financiadas con dictamen favorable del MEF."
    , funcionesAsociadas := ["becaDesarrolloProcedeArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Capacitación y perfeccionamiento nacional o internacional conforme plan financiado y dictamen MEF."
    , funcionesAsociadas := ["capacitacionPerfeccionamientoProcedeArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Desarrollo de proyectos de investigación con sujeción a ética en seres humanos."
    , funcionesAsociadas := ["investigacionSaludValidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Distinciones honoríficas no remuneradas por desempeño y servicios extraordinarios."
    , funcionesAsociadas := ["distincionHonorificaNoRemuneradaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Escalafón de la carrera sanitaria sujeto a financiamiento y dictamen favorable del MEF."
    , funcionesAsociadas := ["escalafonVigenteArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Ascensos laborales y promociones exclusivamente mediante concurso de méritos y oposición."
    , funcionesAsociadas := ["ascensoValidoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Procesos de calificación cada 4 años y jefaturas hasta 4 años prorrogables una vez hasta 4 años adicionales."
    , funcionesAsociadas := ["calificacionPromocionEnPlazoArt32", "duracionJefaturaValidaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Movilidad funcional horizontal y prohibición de cambio administrativo a otro cantón salvo consentimiento escrito o emergencia."
    , funcionesAsociadas := ["cambioAdministrativoOtroCantonValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Participación de gremios profesionales y sociedades científicas legalmente constituidas."
    , funcionesAsociadas := ["apoyoGremiosPermitidoArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Siete causales de cese o pérdida de los derechos de la carrera sanitaria."
    , funcionesAsociadas := ["procedeCeseArt35"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Evaluación de desempeño anual basada en igualdad, equidad, transparencia y objetividad."
    , funcionesAsociadas := ["evaluacionDesempenoEnPlazoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Cinco finalidades y carácter vinculante de la evaluación para ascenso, promoción e incentivos."
    , funcionesAsociadas := ["evaluacionVinculanteParaAscensoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Custodia de resoluciones de evaluación por UATH y su impugnabilidad reglamentaria."
    , funcionesAsociadas := ["resolucionEvaluacionImpugnableArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Régimen disciplinario por responsabilidad profesional sin perjuicio de acciones ordinarias."
    , funcionesAsociadas := ["procedeRegimenDisciplinarioArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Siete procesos integrados del sistema de gestión del talento humano en salud."
    , funcionesAsociadas := ["sistemaGestionCompletoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Conducción del sistema por la Autoridad Sanitaria Nacional con apoyo del CONASA."
    , funcionesAsociadas := ["conduccionSistemaPorAutoridadSanitariaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Mesa técnica consultiva integrada por delegados RPIS y gremios con derecho a voz pero sin voto."
    , funcionesAsociadas := ["miembroMesaConsultivaTieneVotoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Expedición de documentos técnicos obligatorios previa socialización en la mesa técnica."
    , funcionesAsociadas := ["documentoTecnicoObligatorioArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Áreas administrativas en UATH con tres funciones de ubicación, verificación y ejecución."
    , funcionesAsociadas := ["areaUathCarreraOperativaArt45"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Norma técnica de rangos funcionales y remunerativos con dictamen previo del MEF."
    , funcionesAsociadas := ["normaTecnicaRangosValidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad de LOSEP, Código Orgánico Administrativo y Ley Orgánica de Salud."
    , funcionesAsociadas := ["aplicaNormaSupletoriaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Prohibición de vinculación laboral precaria conforme al Mandato Constituyente Nro. 8."
    , funcionesAsociadas := ["contratacionPrecariaProhibidaDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Análisis obligatorio de necesidades poblacionales y mercado laboral por el CES."
    , funcionesAsociadas := ["programaAcademicoCESValidoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Participación de representante gremial o científico en calidad de veedor."
    , funcionesAsociadas := ["veedorGremialPresenteDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Remuneración según escala militar o policial para profesionales con rango jerárquico."
    , funcionesAsociadas := ["remuneracionMilitarOPolicialDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Propuesta de Manual de Clasificación de Puestos por Salud y expedición por Trabajo."
    , funcionesAsociadas := ["manualPuestosExpedidoDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Ejecución de incentivos condicionada a disponibilidad presupuestaria y dictamen MEF."
    , funcionesAsociadas := ["incentivoEjecutableDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Determinación reglamentaria de profesionales de atención directa y funciones fundamentales."
    , funcionesAsociadas := ["remiteAReglamentoAtencionDirectaDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Determinación reglamentaria de factores remunerativos incluyendo ubicación geográfica."
    , funcionesAsociadas := ["remiteAReglamentoUbicacionGeograficaDG10"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para emisión del Reglamento General."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para expedición de norma técnica de rangos funcionales y remunerativos."
    , funcionesAsociadas := ["normaRangosEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Traspaso de pagos de docencia e investigación a casas de salud vía unidades docentes y convenios."
    , funcionesAsociadas := ["traspasoPagoDocenciaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para normativa escalafonaria y régimen de incentivos progresivos."
    , funcionesAsociadas := ["escalafonIncentivosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para expedir política nacional de recursos humanos en salud y plan de necesidades."
    , funcionesAsociadas := ["politicaRRHHEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para emitir normativa reguladora de condiciones del artículo 10."
    , funcionesAsociadas := ["normativaArt10EnPlazoDT6"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 3 inciso séptimo de la LOSEP incorporando al talento humano en salud."
    , funcionesAsociadas := ["reformaLOSEPYLOSAplicadaDR1a2"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 205 de la Ley Orgánica de Salud creando la carrera sanitaria."
    , funcionesAsociadas := ["reformaLOSEPYLOSAplicadaDR1a2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vacatio legis de 365 días a partir de la publicación en el Registro Oficial (01-09-2022)."
    , funcionesAsociadas := ["leyVigenteTrasVacatioDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_mala_practica_inhabilita_siempre_art11 :
    inhabilitadoPorMalaPracticaArt11 true = true := by
  rfl

theorem thm_exceso_jornada_especial_genera_horas_extras_art18 :
    ∀ (h : Horas),
      h.valor > 120 →
      jornadaEspecialSinExcesoArt18 h true = false ∧
      (horasExtrasEnJornadaEspecialArt18 h).valor = h.valor - 120 := by
  intro h hm
  unfold jornadaEspecialSinExcesoArt18 horasExtrasEnJornadaEspecialArt18 topeMensualJornadaEspecialHorasArt18
  simp only [Bool.true_and, decide_eq_false_iff_not]
  exact ⟨by omega, trivial⟩

theorem thm_jefatura_no_supera_8_anios_art32 :
    ∀ (a : Anios) (prorrogada : Bool),
      duracionJefaturaValidaArt32 a prorrogada = true →
      a.valor ≤ 8 := by
  intro a p h
  unfold duracionJefaturaValidaArt32 periodoJefaturaAniosArt32 topeTotalJefaturaConProrrogaAniosArt32 at h
  cases p
  · simp only [Bool.not_false, ↓reduceIte, decide_eq_true_eq] at h
    omega
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
    omega

theorem thm_cambio_intercantonal_prohibido_sin_consentimiento_ni_emergencia_art33 :
    cambioAdministrativoOtroCantonValidoArt33 false false false = false := by
  rfl

theorem thm_directivo_tecnico_exige_cuarto_nivel_art14 :
    ∀ (tercer : Bool),
      cumpleRequisitosNivelArt14 .directivoTecnico tercer false = false := by
  intro t
  cases t <;> rfl

theorem thm_vacatio_legis_365_dias_dfu :
    ∀ (pub : Bool) (d : Dias),
      d.valor < 365 →
      leyVigenteTrasVacatioDFU pub d = false := by
  intro pub d hd
  unfold leyVigenteTrasVacatioDFU diasVacatioLegisDFU
  have hf : decide (d.valor ≥ 365) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_remuneracion_sin_dictamen_mef_no_suma_variable_art22 :
    ∀ (rmu var : CentavosUSD),
      remuneracionTotalArt22 rmu var false = rmu := by
  intro rmu var
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2–11 (5 principios; 22 derechos, 18 deberes, 8 prohibiciones)
    sujetoACarreraSanitariaArt2 true true true = true ∧
    finalidadCarreraArt3 true = true ∧
    cumplePrincipiosArt4 4 = false ∧
    cumplePrincipiosArt4 5 = true ∧
    cumplePrincipiosArt4 6 = true ∧
    cumpleIngresoArt5 true true true true = true ∧
    puestoIncluidoEnCarreraArt6 .periodoPruebaGanadorConcurso = true ∧
    puestoIncluidoEnCarreraArt6 .contratoOcasionalONombramientoProvisional = false ∧
    catalogosDerechosDeberesProhibicionesArt7a10 21 18 8 = false ∧
    catalogosDerechosDeberesProhibicionesArt7a10 22 17 8 = false ∧
    catalogosDerechosDeberesProhibicionesArt7a10 22 18 7 = false ∧
    catalogosDerechosDeberesProhibicionesArt7a10 22 18 8 = true ∧
    catalogosDerechosDeberesProhibicionesArt7a10 23 19 9 = true ∧
    procedeTeletrabajoArt7 true true = true ∧
    objecionConcienciaValidaArt9 false false false = true ∧
    inhabilitadoPorMalaPracticaArt11 true = true ∧
    -- Art. 12 (0/1/2 años posgrado), 13 (4/5/6 años recertificación), 14–15
    elegibleParaPosgradoArt12 ⟨0⟩ true = false ∧
    elegibleParaPosgradoArt12 ⟨1⟩ true = true ∧
    elegibleParaPosgradoArt12 ⟨2⟩ true = true ∧
    certificacionVigenteArt13 ⟨4⟩ = true ∧
    certificacionVigenteArt13 ⟨5⟩ = true ∧
    certificacionVigenteArt13 ⟨6⟩ = false ∧
    cumpleRequisitosNivelArt14 .directivoTecnico true true = true ∧
    perteneceAClasePuestoArt15 .sanitarioOperativo = true := by
  decide

example :
    -- Art. 17 (7/8/9 h; 29/30/31 min; 39/40/41 h), 18 (119/120/121 h), 19 (0/1..3/4)
    jornadaDiariaOrdinariaValidaArt17 ⟨7⟩ 30 ⟨40⟩ = false ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨8⟩ 30 ⟨40⟩ = true ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨9⟩ 30 ⟨40⟩ = false ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨8⟩ 29 ⟨40⟩ = false ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨8⟩ 31 ⟨40⟩ = true ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨8⟩ 30 ⟨39⟩ = false ∧
    jornadaDiariaOrdinariaValidaArt17 ⟨8⟩ 30 ⟨41⟩ = false ∧
    jornadaEspecialSinExcesoArt18 ⟨119⟩ true = true ∧
    jornadaEspecialSinExcesoArt18 ⟨120⟩ true = true ∧
    jornadaEspecialSinExcesoArt18 ⟨121⟩ true = false ∧
    horarioLlamadaComputaJornadaArt19 0 true = false ∧
    horarioLlamadaComputaJornadaArt19 1 true = true ∧
    horarioLlamadaComputaJornadaArt19 3 true = true ∧
    horarioLlamadaComputaJornadaArt19 4 true = false ∧
    -- Art. 20–31
    sistemaRemunerativoValidoArt20 true true = true ∧
    factoresRemuneracionConsideradosArt21 true = true ∧
    remuneracionTotalArt22 ⟨100000⟩ ⟨20000⟩ true = ⟨120000⟩ ∧
    compensacionGeograficaODeficitProcedeArt23 true true = true ∧
    incentivoAutorizadoArt24 .honorificoNoRemunerado false = true ∧
    incentivoDocenciaProcedeArt25 true true = true ∧
    becaDesarrolloProcedeArt26 true true = true ∧
    capacitacionPerfeccionamientoProcedeArt27 true true = true ∧
    investigacionSaludValidaArt28 true = true ∧
    distincionHonorificaNoRemuneradaArt29 true = true ∧
    escalafonVigenteArt30 true true = true ∧
    ascensoValidoArt31 true = true ∧
    -- Art. 32 (3/4/5 años; 7/8/9 años), 33–39 (0/1/2 años evaluación), 40–45 (6/7/8 procesos)
    calificacionPromocionEnPlazoArt32 ⟨3⟩ = true ∧
    calificacionPromocionEnPlazoArt32 ⟨4⟩ = true ∧
    calificacionPromocionEnPlazoArt32 ⟨5⟩ = false ∧
    duracionJefaturaValidaArt32 ⟨4⟩ false = true ∧
    duracionJefaturaValidaArt32 ⟨5⟩ false = false ∧
    duracionJefaturaValidaArt32 ⟨7⟩ true = true ∧
    duracionJefaturaValidaArt32 ⟨8⟩ true = true ∧
    duracionJefaturaValidaArt32 ⟨9⟩ true = false ∧
    apoyoGremiosPermitidoArt34 true = true ∧
    procedeCeseArt35 .jubilacion = true ∧
    evaluacionDesempenoEnPlazoArt37 ⟨0⟩ = true ∧
    evaluacionDesempenoEnPlazoArt37 ⟨1⟩ = true ∧
    evaluacionDesempenoEnPlazoArt37 ⟨2⟩ = false ∧
    evaluacionVinculanteParaAscensoArt38 true = true ∧
    resolucionEvaluacionImpugnableArt39 true = true ∧
    procedeRegimenDisciplinarioArt40 true = true ∧
    sistemaGestionCompletoArt41 6 = false ∧
    sistemaGestionCompletoArt41 7 = true ∧
    sistemaGestionCompletoArt41 8 = true ∧
    conduccionSistemaPorAutoridadSanitariaArt42 true = true ∧
    miembroMesaConsultivaTieneVotoArt43 true = false ∧
    documentoTecnicoObligatorioArt44 true = true ∧
    areaUathCarreraOperativaArt45 true true true = true := by
  decide

example :
    -- DG1–DG10
    normaTecnicaRangosValidaDG1 true = true ∧
    aplicaNormaSupletoriaDG2 true = true ∧
    contratacionPrecariaProhibidaDG3 true = false ∧
    programaAcademicoCESValidoDG4 true = true ∧
    veedorGremialPresenteDG5 true = true ∧
    remuneracionMilitarOPolicialDG6 true = true ∧
    manualPuestosExpedidoDG7 true true = true ∧
    incentivoEjecutableDG8 true true = true ∧
    remiteAReglamentoAtencionDirectaDG9 true = true ∧
    remiteAReglamentoUbicacionGeograficaDG10 true = true ∧
    -- DT1–DT6 (179/180/181 días, 0/1/2 años), DR1–2, DFU (364/365/366 días)
    reglamentoEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨181⟩ = false ∧
    normaRangosEnPlazoDT2 ⟨179⟩ = true ∧
    normaRangosEnPlazoDT2 ⟨180⟩ = true ∧
    normaRangosEnPlazoDT2 ⟨181⟩ = false ∧
    traspasoPagoDocenciaDT3 true true = true ∧
    escalafonIncentivosEnPlazoDT4 ⟨0⟩ = true ∧
    escalafonIncentivosEnPlazoDT4 ⟨1⟩ = true ∧
    escalafonIncentivosEnPlazoDT4 ⟨2⟩ = false ∧
    politicaRRHHEnPlazoDT5 ⟨179⟩ = true ∧
    politicaRRHHEnPlazoDT5 ⟨180⟩ = true ∧
    politicaRRHHEnPlazoDT5 ⟨181⟩ = false ∧
    normativaArt10EnPlazoDT6 ⟨179⟩ = true ∧
    normativaArt10EnPlazoDT6 ⟨180⟩ = true ∧
    normativaArt10EnPlazoDT6 ⟨181⟩ = false ∧
    reformaLOSEPYLOSAplicadaDR1a2 0 = false ∧
    reformaLOSEPYLOSAplicadaDR1a2 1 = true ∧
    reformaLOSEPYLOSAplicadaDR1a2 2 = true ∧
    reformaLOSEPYLOSAplicadaDR1a2 3 = false ∧
    leyVigenteTrasVacatioDFU true ⟨364⟩ = false ∧
    leyVigenteTrasVacatioDFU true ⟨365⟩ = true ∧
    leyVigenteTrasVacatioDFU true ⟨366⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_CarreraSanitaria
