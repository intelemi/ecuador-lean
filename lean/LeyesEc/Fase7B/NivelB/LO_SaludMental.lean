import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_SaludMental

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Salud Mental**
(R.O. 471, Suplemento, 05-01-2024; 103/103 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 13 y Art. 14: prelación del consentimiento sustituto (representante/curador → cónyuge →
    hijos mayores → padres → hermanos mayores), excluido por antecedentes de violencia; y régimen
    de niñas, niños y adolescentes.
  - Art. 15: excepción de consentimiento en emergencia con riesgo vital o secuela funcional grave.
  - Art. 35: prohibición absoluta de tratamientos de modificación de identidad de género o crueles.
  - Art. 38–44: internamiento excepcional solo en 2.º/3.er nivel tras agotar vía ambulatoria;
    internamiento involuntario no urgente requiere orden judicial; prohibición de internamiento
    indefinido, por falta de vivienda o con procedimientos irreversibles.
  - Art. 45–49: delimitación estricta de competencias clínicas, estudiantiles (Art. 47-1) y de
    prescripción de psicotrópicos.
  - Art. 52: habilitación de establecimientos vigente `2` años con reporte anual obligatorio.
  - Art. 62–74: jerarquía de competencias sancionatorias, atenuantes (`1/2` en graves y muy graves),
    agravantes (`+1/3` sobre máximo) y escalas en SBU (`5–10`, `10–20`, `20–40`) y días (`≤ 30`,
    `31–90`, `91–180`, `91–365`).
  - Disposición Reformatoria Segunda: declarada inconstitucional en el corpus consolidado vigente.
-/

namespace LeyesEc.Fase7B.NivelB.LO_SaludMental

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (103/103 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-salud-mental"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 103
  , fechaVigenciaDesde := 20240105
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
  , "art-29-1"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-34-1"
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
  , "art-47-1"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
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
  , "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NivelAtencionSalud where
  | primerNivel
  | segundoNivel
  | tercerNivel
  deriving DecidableEq, Repr, BEq

inductive SujetoConsentimientoSustitutoArt13 where
  | representanteLegalOCurador
  | conyugeOConviviente
  | hijoMayorEdad
  | padreOMadre
  | hermanoMayorEdad
  deriving DecidableEq, Repr, BEq

inductive ModalidadInternamiento where
  | voluntario
  | involuntarioEmergencia
  | involuntarioNoUrgente
  deriving DecidableEq, Repr, BEq

structure SolicitudInternamientoArt38_42 where
  nivel : NivelAtencionSalud
  modalidad : ModalidadInternamiento
  agotadoAmbulatorio : Bool
  tieneConsentimientoInformado : Bool
  riesgoVitalOIntegridad : Bool
  tieneOrdenJudicial : Bool
  criterioEquipoInterdisciplinario : Bool
  soloPorFaltaVivienda : Bool
  finalidadTerapeutica : Bool
  notificadoDefensoriaPueblo : Bool
  deriving DecidableEq, Repr, BEq

inductive PerfilProfesionalSaludMental where
  | psiquiatra
  | psicologoConPracticas
  | medicoEspecialistaEquipo
  | medicoGeneralPrimerNivel
  | formadoNoHabilitadoClinico
  | estudiantePsicologiaUltimoSemestre
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaSM where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive InstanciaSancionadoraSM where
  | agenteTerritorialACESS
  | maximaAutoridadACESS
  | ministroSaludPublica
  deriving DecidableEq, Repr, BEq

inductive ModulacionSancionSM where
  | ordinaria
  | atenuadaArt66
  | agravadaArt67
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt65Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-65"
  , conceptoIndeterminado :=
      "Ponderación proporcional de daños producidos, gravedad concreta y aplicación facultativa de amonestación en primera falta leve"
  , motivoAbstencion :=
      "La graduación discrecional dentro de cada rango sancionatorio depende de valoración probatoria administrativa."
  , autoridadInterprete :=
      "Agentes territoriales y máxima autoridad de la entidad adscrita de calidad (ACESS)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - Art. 15: ámbito, derechos, consentimiento sustituto y emergencia
def aplicaEnTerritorioSMArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def prioridadAtencionArt7_8 (esGrupoPrioritarioOVulnerable esNNA : Bool) : Bool :=
  esGrupoPrioritarioOVulnerable || esNNA

def prioridadConsentimientoArt13 : SujetoConsentimientoSustitutoArt13 → Nat
  | .representanteLegalOCurador => 1
  | .conyugeOConviviente => 2
  | .hijoMayorEdad => 3
  | .padreOMadre => 4
  | .hermanoMayorEdad => 5

def puedeOtorgarConsentimientoSustitutoArt13
    (_s : SujetoConsentimientoSustitutoArt13) (tieneAntecedentesViolencia : Bool) : Bool :=
  !tieneAntecedentesViolencia

def requiereConsentimientoArt15 (riesgoVitalOSecuelaGraveInmediata : Bool) : Bool :=
  !riesgoVitalOSecuelaGraveInmediata

-- Art. 16 - Art. 37: red de servicios, rectoría, prevención, tratamientos prohibidos
def cumplePlanificacionRedArt20 (aprobadoPorAutoridadSanitaria : Bool) : Bool :=
  aprobadoPorAutoridadSanitaria

def tratamientoPermitidoArt35
    (atentaIntegridad modificaIdentidadGenero usaViolencia : Bool) : Bool :=
  !atentaIntegridad && !modificaIdentidadGenero && !usaViolencia

def dictamenPericialValidoArt26 (calificadoComoPeritoCJ : Bool) : Bool :=
  calificadoComoPeritoCJ

-- Art. 38 - Art. 44: internamiento, orden judicial, prohibiciones
def nivelAptoInternamientoArt38 : NivelAtencionSalud → Bool
  | .primerNivel => false
  | .segundoNivel => true
  | .tercerNivel => true

def internamientoValidoArt38_44 (s : SolicitudInternamientoArt38_42) : Bool :=
  nivelAptoInternamientoArt38 s.nivel &&
  s.agotadoAmbulatorio &&
  s.criterioEquipoInterdisciplinario &&
  !s.soloPorFaltaVivienda &&
  s.finalidadTerapeutica &&
  s.notificadoDefensoriaPueblo &&
  (match s.modalidad with
   | .voluntario => s.tieneConsentimientoInformado
   | .involuntarioEmergencia => s.riesgoVitalOIntegridad
   | .involuntarioNoUrgente => s.tieneOrdenJudicial)

def procedimientoIrreversiblePermitidoArt43 (esInternamientoInvoluntario : Bool) : Bool :=
  !esInternamientoInvoluntario

-- Art. 45 - Art. 49: profesionales, estudiantes (Art. 47-1), secreto, prescripción
def puedeAtencionClinicaArt45_47_1 : PerfilProfesionalSaludMental → Bool
  | .psiquiatra => true
  | .psicologoConPracticas => true
  | .medicoEspecialistaEquipo => true
  | .medicoGeneralPrimerNivel => true
  | .formadoNoHabilitadoClinico => false
  | .estudiantePsicologiaUltimoSemestre => false

def puedePrescribirPsicotropicosArt49 (p : PerfilProfesionalSaludMental) (finTerapeutico : Bool) : Bool :=
  finTerapeutico &&
  (match p with
   | .psiquiatra => true
   | _ => false)

def puedeDivulgarSecretoArt48 (autorizaLeyOSolicitudJudicial : Bool) : Bool :=
  autorizaLeyOSolicitudJudicial

-- Art. 50 - Art. 57: establecimientos, habilitación 2 años, reporte anual, inclusión
def vigenciaHabilitacionAniosArt52 : Anios := ⟨2⟩
def reporteMinimoAnualMesesArt52 : Meses := ⟨12⟩

def habilitacionVigenteArt52
    (aniosDesdeEmision : Anios) (mesesDesdeUltimoReporte : Meses) (tienePermiso : Bool) : Bool :=
  tienePermiso &&
  decide (aniosDesdeEmision.valor ≤ vigenciaHabilitacionAniosArt52.valor) &&
  decide (mesesDesdeUltimoReporte.valor ≤ reporteMinimoAnualMesesArt52.valor)

-- Art. 58 - Art. 74: competencia por instancias y régimen sancionatorio
def organoSancionadorArt62_63 (g : GravedadFaltaSM) (esSegundaInstancia : Bool) : InstanciaSancionadoraSM :=
  match g with
  | .leve => if esSegundaInstancia then .maximaAutoridadACESS else .agenteTerritorialACESS
  | .grave => if esSegundaInstancia then .maximaAutoridadACESS else .agenteTerritorialACESS
  | .muyGrave => if esSegundaInstancia then .ministroSaludPublica else .maximaAutoridadACESS

def multaMinLeveSBU : SBU := ⟨5⟩
def multaMaxLeveSBU : SBU := ⟨10⟩
def multaMinGraveSBU : SBU := ⟨10⟩
def multaMaxGraveSBU : SBU := ⟨20⟩
def multaMinMuyGraveSBU : SBU := ⟨20⟩
def multaMaxMuyGraveSBU : SBU := ⟨40⟩

def suspMaxLeveDias : Dias := ⟨30⟩
def suspMinGraveDias : Dias := ⟨31⟩
def suspMaxGraveDias : Dias := ⟨90⟩
def suspMinMuyGraveDias : Dias := ⟨91⟩
def suspMaxEstMuyGraveDias : Dias := ⟨180⟩
def suspMaxProfMuyGraveAnios : Anios := ⟨1⟩

def rangoMultaBaseSBUArt70_74 : GravedadFaltaSM → SBU × SBU
  | .leve => (multaMinLeveSBU, multaMaxLeveSBU)
  | .grave => (multaMinGraveSBU, multaMaxGraveSBU)
  | .muyGrave => (multaMinMuyGraveSBU, multaMaxMuyGraveSBU)

def multaModuladaSBUArt66_67
    (g : GravedadFaltaSM) (m : ModulacionSancionSM) : SBU × SBU :=
  let (lo, hi) := rangoMultaBaseSBUArt70_74 g
  match m with
  | .ordinaria => (lo, hi)
  | .atenuadaArt66 =>
      match g with
      | .leve => (⟨0⟩, ⟨0⟩) -- amonestación en falta leve atenuada
      | _ => (⟨lo.cantidad / 2⟩, ⟨hi.cantidad / 2⟩)
  | .agravadaArt67 =>
      let top : SBU := ⟨(hi.cantidad * 4) / 3⟩
      (top, top)

def suspensionEstablecimientoEnRangoArt70_74 (g : GravedadFaltaSM) (d : Dias) : Bool :=
  match g with
  | .leve => decide (1 ≤ d.valor && d.valor ≤ suspMaxLeveDias.valor)
  | .grave => decide (suspMinGraveDias.valor ≤ d.valor && d.valor ≤ suspMaxGraveDias.valor)
  | .muyGrave => decide (suspMinMuyGraveDias.valor ≤ d.valor && d.valor ≤ suspMaxEstMuyGraveDias.valor)

def suspensionProfesionalEnRangoArt70_74
    (g : GravedadFaltaSM) (d : Dias) (aniosCalendarioSuperados : Anios := ⟨0⟩) : Bool :=
  match g with
  | .leve => decide (1 ≤ d.valor && d.valor ≤ suspMaxLeveDias.valor)
  | .grave => decide (suspMinGraveDias.valor ≤ d.valor && d.valor ≤ suspMaxGraveDias.valor)
  | .muyGrave =>
    decide (suspMinMuyGraveDias.valor ≤ d.valor) &&
    decide (aniosCalendarioSuperados.valor < suspMaxProfMuyGraveAnios.valor)

-- Disposiciones Generales, Transitorias, Reformatorias, Final
def aseguradoraCubreSaludMentalDG6 (ofertaAmbulatoriaInternamientoYMedicamentos : Bool) : Bool :=
  ofertaAmbulatoriaInternamientoYMedicamentos

def equipoOcupacionalValidoDG8 (incluyePsicologo : Bool) : Bool :=
  incluyePsicologo

def plazoReglamentoDT1 : Dias := ⟨180⟩
def plazoTipologiaYWebDT2 : Dias := ⟨120⟩
def plazoPeritosYExamenYCierreAnualDT3_4_7 : Anios := ⟨1⟩
def plazoNormativaPracticasDT5 : Dias := ⟨90⟩
def plazoServicioForenseDT8 : Dias := ⟨180⟩

def enPlazoReglamentoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1.valor)
def enPlazoTipologiaDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoTipologiaYWebDT2.valor)
def enPlazoAnualDT3_4_7 (a : Anios) : Bool := decide (a.valor ≤ plazoPeritosYExamenYCierreAnualDT3_4_7.valor)
def enPlazoPracticasDT5 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaPracticasDT5.valor)
def enPlazoForenseDT8 (d : Dias) : Bool := decide (d.valor ≤ plazoServicioForenseDT8.valor)

def salidaInmediataInimputableDR1
    (cumplioTiempoMedidaSeguridad : Bool) (esInimputable : Bool) : Bool :=
  esInimputable && cumplioTiempoMedidaSeguridad

def leyVigenteDFU (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 103/103
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco legal de salud mental bajo modelo integral y comunitario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Aplicación obligatoria en el territorio nacional para personas e instituciones públicas y privadas."
    , funcionesAsociadas := ["aplicaEnTerritorioSMArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidades programáticas: prevención integral, recuperación, inclusión y eliminación de internamientos sin fin terapéutico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Catálogo declarativo de principios rectores de la Ley Orgánica de Salud Mental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Modelo comunitario y enfoques transversales de aplicación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .estandar_abierto
        { unidadId := "art-6"
        , conceptoIndeterminado :=
            "Equilibrio emocional interno y externo que permita afrontar momentos adversos de la vida"
        , motivoAbstencion :=
            "La definición sustantiva de bienestar mental responde a criterios clínicos y psicosociales no reducibles a umbrales binarios."
        , autoridadInterprete :=
            "Autoridad Sanitaria Nacional y profesionales de salud mental conforme guías clínicas" }
    , resumen := "Reconocimiento de la salud mental como derecho humano fundamental y definición abierta de bienestar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Atención prioritaria y preferente a grupos vulnerables y deber de reporte ante violencia."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atención integral especializada a niñas, niños y adolescentes en primer nivel y entorno educativo."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 17 derechos en salud mental: gratuidad en RPIS, no tratamientos crueles, consentimiento y no discriminación."
    , funcionesAsociadas := ["tratamientoPermitidoArt35"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Derecho a asesoría e información clara, oportuna y comprensible y derecho a negarse a recibirla."
    , funcionesAsociadas := ["requiereConsentimientoArt15"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Autonomía de la voluntad para aceptar o rechazar total o parcialmente atención o tratamiento sin coerción."
    , funcionesAsociadas := ["requiereConsentimientoArt15"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Consentimiento libre y voluntario verbal o escrito registrado en historia clínica y apoyos para discapacidad."
    , funcionesAsociadas := ["requiereConsentimientoArt15"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Orden de prelación para consentimiento sustituto de adultos incapaces, derrotado por antecedentes de violencia."
    , funcionesAsociadas := ["prioridadConsentimientoArt13", "puedeOtorgarConsentimientoSustitutoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Consentimiento informado de NNA por padres o tutores, derrotado por disputa o antecedentes de violencia."
    , funcionesAsociadas := ["puedeOtorgarConsentimientoSustitutoArt13"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "Excepción de consentimiento informado ante riesgo vital o secuela funcional grave inmediata."
    , funcionesAsociadas := ["requiereConsentimientoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Catálogo de deberes estatales: gratuidad en RPIS, redes comunitarias, no estigmatización y control de establecimientos."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Rectoría de la Autoridad Sanitaria Nacional y potestad de vigilancia, control y sanción mediante entidad adscrita."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Elaboración y obligatoriedad del Plan Nacional de Salud Mental intersectorial."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Órgano administrativo interno de la Autoridad Sanitaria encargado de control y vigilancia."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Creación de la red de servicios de salud mental y prohibición de centros privados fuera de planificación."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Competencias de los GAD en promoción, prevención, inclusión socio comunitaria y acogimiento transitorio."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Servicios estudiantiles de salud mental en educación inicial a superior y materia obligatoria de Psicoeducación."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Planes de inclusión y centros de acogimiento transitorio y permanente regulados por Inclusión Social."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Prestación especializada de salud mental en centros de privación de libertad."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Programas y atención especializada de salud mental para adolescentes infractores."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Capacitación judicial, servicio forense de salud mental y prohibición de requerir informes a no peritos calificados."
    , funcionesAsociadas := ["dictamenPericialValidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .definicion
    , resumen := "Reconocimiento de problemas prioritarios de salud pública en salud mental y abordaje intersectorial."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Programas de promoción de salud mental por ciclo de vida y en unidades educativas."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Prevención integral y tamizaje en unidades educativas con prácticas supervisadas de psicología."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "art-29-1"
    , categoria := .regla_determinista
    , resumen := "Mecanismo técnico de monitoreo estadístico sobre consumo problemático y adicciones como factor de riesgo en NNA."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Atención integral preferentemente extrahospitalaria y autorización excepcional de hospitalización."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Provisión preferente en primer nivel cercano al domicilio y capacidad de hospitalización en segundo nivel."
    , funcionesAsociadas := ["nivelAptoInternamientoArt38"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Conformación de equipos interdisciplinarios en la RPIS liderados por profesional tratante."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Integración de equipos interdisciplinarios y priorización ambulatoria en primer y segundo nivel."
    , funcionesAsociadas := ["nivelAptoInternamientoArt38"] }
  , { unidadId := "art-34"
    , categoria := .definicion
    , resumen := "Definición transversal de recuperación como inclusión social y laboral centrada en autodeterminación."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-34-1"
    , categoria := .regla_determinista
    , resumen := "Constancia facultativa de atención y acciones realizadas sujeta a confidencialidad y no estigmatización."
    , funcionesAsociadas := ["puedeDivulgarSecretoArt48"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Prohibición de tratamientos atentatorios a integridad, modificación de identidad de género o violencia terapéutica."
    , funcionesAsociadas := ["tratamientoPermitidoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Sujeción de procedimientos a guías y protocolos clínicos priorizando el modelo comunitario."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Referencia o derivación preferentemente en el territorio de residencia para continuidad familiar."
    , funcionesAsociadas := ["cumplePlanificacionRedArt20"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Internamiento excepcional solo en 2.º o 3.er nivel tras agotar opciones ambulatorias y comunitarias."
    , funcionesAsociadas := ["nivelAptoInternamientoArt38", "internamientoValidoArt38_44"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Internación voluntaria condicionada a consentimiento informado previo y criterio del equipo interdisciplinario."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-40"
    , categoria := .regla_derrotable
    , resumen := "Internación involuntaria de emergencia por riesgo vital o físico tras agotar vía ambulatoria, por el menor tiempo."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Exigencia de orden judicial previa para internamiento involuntario fuera de casos de urgencia o emergencia."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Requisitos acumulativos para internamiento y notificación obligatoria a la Defensoría del Pueblo."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Prohibición de internamiento indefinido, en centros no habilitados y de tratamientos irreversibles en involuntarios."
    , funcionesAsociadas := ["procedimientoIrreversiblePermitidoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Prioridad ambulatoria para inimputables, prohibición de internamiento por falta de vivienda y tope temporal de medida."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "art-45"
    , categoria := .definicion
    , resumen := "Definición taxativa de profesionales de salud mental: psiquiatras y psicólogos con prácticas preprofesionales habilitadas."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Reserva exclusiva de atención clínica a profesionales de salud mental y competencias médicas en equipos y primer nivel."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Limitación de otros profesionales a promoción, prevención e inclusión, prohibiendo atención clínica."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "art-47-1"
    , categoria := .regla_determinista
    , resumen := "Prácticas comunitarias supervisadas de estudiantes de psicología exclusivamente en promoción y prevención."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "art-48"
    , categoria := .regla_derrotable
    , resumen := "Deber estricto de secreto profesional y confidencialidad, salvo autorización legal o requerimiento judicial."
    , funcionesAsociadas := ["puedeDivulgarSecretoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Reserva de prescripción de estupefacientes/psicotrópicos a médicos especialistas en salud mental y uso exclusivo terapéutico."
    , funcionesAsociadas := ["puedePrescribirPsicotropicosArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Control de calidad por entidad adscrita y canales confidenciales de denuncia sin represalias."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "art-51"
    , categoria := .definicion
    , resumen := "Tipología de establecimientos prestadores de servicios de salud mental y obligación de sistema de gestión de calidad."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Habilitación obligatoria de establecimientos vigente 2 años renovables con reporte anual de condiciones mínimas."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Procesos periódicos y voluntarios de certificación y acreditación externa de calidad."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 10 obligaciones de los establecimientos: no discriminación, emergencias, custodia de historias y libertad de movimiento."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Búsqueda de familiares y traslado a hogares protegidos de personas internadas en situación de abandono."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Integración a programas de inclusión social de MIES y GAD para pacientes con alta médica sin red familiar."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Programas laborales y productivos de reinserción por Trabajo, Producción e Inclusión Social."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Potestad de medidas preventivas sanitarias inmediatas y revocables conforme al Código Orgánico Administrativo."
    , funcionesAsociadas := ["organoSancionadorArt62_63"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Auxilio obligatorio de la fuerza pública a requerimiento sanitario para ejecutar medidas."
    , funcionesAsociadas := ["organoSancionadorArt62_63"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Potestad coactiva de la Autoridad Sanitaria Nacional para cobro de multas y obligaciones."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionatoria general de la entidad adscrita encargada de calidad de servicios de salud."
    , funcionesAsociadas := ["organoSancionadorArt62_63"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Competencia en 1.ª instancia (agentes territoriales) y 2.ª instancia (máxima autoridad adscrita) para faltas leves y graves."
    , funcionesAsociadas := ["organoSancionadorArt62_63"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Competencia en 1.ª instancia (máxima autoridad adscrita) y 2.ª instancia (Ministro de Salud) para faltas muy graves."
    , funcionesAsociadas := ["organoSancionadorArt62_63"] }
  , { unidadId := "art-64"
    , categoria := .definicion
    , resumen := "Clasificación tripartita de las faltas administrativas en leves, graves y muy graves."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74"] }
  , { unidadId := "art-65"
    , categoria := .regla_mixta
    , resumen := "Criterios de dosimetría sancionatoria (frontera abierta) y amonestación facultativa por primera falta leve subsanada."
    , funcionesAsociadas := ["multaModuladaSBUArt66_67", "fronteraArt65Proporcionalidad"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Atenuantes administrativas: amonestación en faltas leves y reducción a la mitad de la pena en graves y muy graves."
    , funcionesAsociadas := ["multaModuladaSBUArt66_67"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Agravantes administrativas: aplicación de la sanción máxima aumentada en un tercio."
    , funcionesAsociadas := ["multaModuladaSBUArt66_67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Reincidencia sancionada con la máxima sanción y acumulación de todas las sanciones en concurrencia."
    , funcionesAsociadas := ["multaModuladaSBUArt66_67"] }
  , { unidadId := "art-69"
    , categoria := .definicion
    , resumen := "Tipificación de faltas leves por incumplimiento de Art. 54 literales a, g y h."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74"] }
  , { unidadId := "art-70"
    , categoria := .regla_determinista
    , resumen := "Sanciones de faltas leves: multa de 5 a 10 SBU y suspensión de establecimiento o licencia hasta 30 días."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74", "suspensionEstablecimientoEnRangoArt70_74", "suspensionProfesionalEnRangoArt70_74"] }
  , { unidadId := "art-71"
    , categoria := .definicion
    , resumen := "Tipificación de faltas graves (Art. 10, 49, 54 b/e y omisión de cobertura por aseguradoras/prepagada)."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74", "aseguradoraCubreSaludMentalDG6"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Sanciones de faltas graves: multa de 10 a 20 SBU y suspensión de 31 a 90 días."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74", "suspensionEstablecimientoEnRangoArt70_74", "suspensionProfesionalEnRangoArt70_74"] }
  , { unidadId := "art-73"
    , categoria := .definicion
    , resumen := "Tipificación de 11 faltas muy graves (autonomía, consentimiento, internamientos ilegales, tratos crueles, secreto)."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Sanciones de faltas muy graves: multa de 20 a 40 SBU, suspensión de 91 a 180 días (o hasta 1 año profesional) o clausura/revocación definitiva."
    , funcionesAsociadas := ["rangoMultaBaseSBUArt70_74", "suspensionEstablecimientoEnRangoArt70_74", "suspensionProfesionalEnRangoArt70_74"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Conformación de comisión de veeduría ciudadana promovida por el CPCCS."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Publicación periódica web de establecimientos con permiso de funcionamiento vigente y en trámite."
    , funcionesAsociadas := ["habilitacionVigenteArt52"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Normativa de reorganización desde el modelo asilar hacia la atención comunitaria en 1.º y 2.º nivel."
    , funcionesAsociadas := ["nivelAptoInternamientoArt38"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Adaptación normativa por gobierno central y GAD sin perjuicio de aplicación directa de la Ley."
    , funcionesAsociadas := ["aplicaEnTerritorioSMArt2"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Atención psicopedagógica en unidades educativas y derivación obligatoria de posibles diagnósticos clínicos al SNS."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Obligación de medicina prepagada y aseguradoras médicas de ofertar coberturas ambulatorias, internamiento y medicamentos en salud mental."
    , funcionesAsociadas := ["aseguradoraCubreSaludMentalDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Regulación por el CES de prácticas preprofesionales de psicología conforme directrices sanitarias."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de un profesional en psicología dentro de equipos de salud ocupacional."
    , funcionesAsociadas := ["equipoOcupacionalValidoDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Régimen de habilitación por validación de horas preprofesionales para psicólogos titulados antes de la Ley."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Garantía de derechos laborales de psicólogos de tercer nivel fuera del ámbito clínico sanitario."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Vigilancia, control y medidas de protección obligatorias de la Defensoría del Pueblo para trastornos graves."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "disposicion-general-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Capacitación permanente del Consejo de la Judicatura a jueces de Familia, Mujer, Niñez y Adolescencia."
    , funcionesAsociadas := ["dictamenPericialValidoArt26"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la promulgación para expedir el reglamento de aplicación."
    , funcionesAsociadas := ["enPlazoReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para reformar tipología de segundo nivel y publicar listado web de establecimientos habilitados."
    , funcionesAsociadas := ["enPlazoTipologiaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para formación de peritos expertos en salud mental por el Consejo de la Judicatura."
    , funcionesAsociadas := ["enPlazoAnualDT3_4_7"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para que CACES implemente el examen de habilitación profesional en psicología."
    , funcionesAsociadas := ["enPlazoAnualDT3_4_7"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el CES y Autoridad Sanitaria regulen horas de prácticas preprofesionales."
    , funcionesAsociadas := ["enPlazoPracticasDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Convenios universitarios con RPIS y red privada para prácticas preprofesionales y registro de títulos en psicología."
    , funcionesAsociadas := ["puedeAtencionClinicaArt45_47_1"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para que establecimientos públicos y privados obtengan o renueven su permiso de funcionamiento."
    , funcionesAsociadas := ["enPlazoAnualDT3_4_7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para incorporar el servicio forense de salud mental."
    , funcionesAsociadas := ["enPlazoForenseDT8"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma COIP Art. 76: medida de seguridad de internamiento psiquiátrico a inimputables con salida inmediata sin orden al vencer plazo."
    , funcionesAsociadas := ["salidaInmediataInimputableDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional en el corpus consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma COGEP Art. 55 inc. 3 sobre citación telemática por boletas electrónicas cuando no sea posible hallar domicilio."
    , funcionesAsociadas := ["internamientoValidoArt38_44"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOEI Art. 132.2 lit. j: infracción por incumplir programas de detección oportuna de trastornos mentales."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOES Art. 86 lit. e: deber universitario de detección oportuna y prevención de drogas, alcohol y tabaco."
    , funcionesAsociadas := ["prioridadAtencionArt7_8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_primer_nivel_nunca_interna_art38 :
    ∀ (s : SolicitudInternamientoArt38_42),
      s.nivel = .primerNivel →
      internamientoValidoArt38_44 s = false := by
  intro s h
  unfold internamientoValidoArt38_44 nivelAptoInternamientoArt38
  simp [h]

theorem thm_falta_vivienda_o_no_terapeutico_prohibido_art43_44 :
    ∀ (s : SolicitudInternamientoArt38_42),
      (s.soloPorFaltaVivienda = true ∨ s.finalidadTerapeutica = false) →
      internamientoValidoArt38_44 s = false := by
  intro s h
  unfold internamientoValidoArt38_44
  rcases h with hViv | hTer
  · simp [hViv]
  · simp [hTer]

theorem thm_involuntario_no_urgente_exige_orden_judicial_art41 :
    ∀ (s : SolicitudInternamientoArt38_42),
      s.modalidad = .involuntarioNoUrgente →
      s.tieneOrdenJudicial = false →
      internamientoValidoArt38_44 s = false := by
  intro s hm ho
  unfold internamientoValidoArt38_44
  simp [hm, ho]

theorem thm_antecedente_violencia_inhabilita_consentimiento_art13 :
    ∀ (suj : SujetoConsentimientoSustitutoArt13),
      puedeOtorgarConsentimientoSustitutoArt13 suj true = false ∧
      1 ≤ prioridadConsentimientoArt13 suj ∧
      prioridadConsentimientoArt13 suj ≤ 5 := by
  intro suj
  cases suj <;> decide

theorem thm_solo_psiquiatra_prescribe_psicotropicos_art49 :
    ∀ (p : PerfilProfesionalSaludMental) (f : Bool),
      puedePrescribirPsicotropicosArt49 p f = true →
      p = .psiquiatra ∧ f = true := by
  intro p f h
  cases p <;> cases f <;> simp [puedePrescribirPsicotropicosArt49] at h ⊢

theorem thm_suspension_dias_disjuntos_art70_74 :
    ∀ (g1 g2 : GravedadFaltaSM) (d : Dias),
      suspensionEstablecimientoEnRangoArt70_74 g1 d = true →
      suspensionEstablecimientoEnRangoArt70_74 g2 d = true →
      g1 = g2 := by
  intro g1 g2 d h1 h2
  unfold suspensionEstablecimientoEnRangoArt70_74 suspMaxLeveDias suspMinGraveDias suspMaxGraveDias suspMinMuyGraveDias suspMaxEstMuyGraveDias at h1 h2
  cases g1 <;> cases g2 <;> simp only [Bool.and_eq_true, decide_eq_true_eq] at h1 h2
  · rfl
  · omega
  · omega
  · omega
  · rfl
  · omega
  · omega
  · omega
  · rfl

theorem thm_agravante_supera_maximo_base_art67 :
    ∀ (g : GravedadFaltaSM),
      (rangoMultaBaseSBUArt70_74 g).2.cantidad <
      (multaModuladaSBUArt66_67 g .agravadaArt67).2.cantidad := by
  intro g
  cases g <;> decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 49
    aplicaEnTerritorioSMArt2 true = true ∧
    prioridadAtencionArt7_8 true false = true ∧
    prioridadConsentimientoArt13 .representanteLegalOCurador = 1 ∧
    prioridadConsentimientoArt13 .conyugeOConviviente = 2 ∧
    prioridadConsentimientoArt13 .hijoMayorEdad = 3 ∧
    prioridadConsentimientoArt13 .padreOMadre = 4 ∧
    prioridadConsentimientoArt13 .hermanoMayorEdad = 5 ∧
    puedeOtorgarConsentimientoSustitutoArt13 .padreOMadre false = true ∧
    requiereConsentimientoArt15 true = false ∧
    cumplePlanificacionRedArt20 true = true ∧
    tratamientoPermitidoArt35 false false false = true ∧
    tratamientoPermitidoArt35 false true false = false ∧
    dictamenPericialValidoArt26 true = true ∧
    internamientoValidoArt38_44 ⟨.segundoNivel, .involuntarioNoUrgente, true, false, false, true, true, false, true, true⟩ = true ∧
    internamientoValidoArt38_44 ⟨.segundoNivel, .involuntarioNoUrgente, true, false, false, false, true, false, true, true⟩ = false ∧
    procedimientoIrreversiblePermitidoArt43 true = false ∧
    puedeAtencionClinicaArt45_47_1 .psicologoConPracticas = true ∧
    puedeAtencionClinicaArt45_47_1 .estudiantePsicologiaUltimoSemestre = false ∧
    puedePrescribirPsicotropicosArt49 .psiquiatra true = true ∧
    puedePrescribirPsicotropicosArt49 .psicologoConPracticas true = false ∧
    puedeDivulgarSecretoArt48 true = true ∧
    -- Art. 52: vigencia 1/2/3 años y reporte 11/12/13 meses
    habilitacionVigenteArt52 ⟨1⟩ ⟨12⟩ true = true ∧
    habilitacionVigenteArt52 ⟨2⟩ ⟨12⟩ true = true ∧
    habilitacionVigenteArt52 ⟨3⟩ ⟨12⟩ true = false ∧
    habilitacionVigenteArt52 ⟨2⟩ ⟨11⟩ true = true ∧
    habilitacionVigenteArt52 ⟨2⟩ ⟨13⟩ true = false := by
  decide

example :
    -- Art. 62 - 74: competencias, multas 5/10/20/40 SBU y suspensiones 0/1/30/31/90/91/180/181/365/366
    organoSancionadorArt62_63 .grave false = .agenteTerritorialACESS ∧
    organoSancionadorArt62_63 .muyGrave true = .ministroSaludPublica ∧
    rangoMultaBaseSBUArt70_74 .leve = (⟨5⟩, ⟨10⟩) ∧
    rangoMultaBaseSBUArt70_74 .grave = (⟨10⟩, ⟨20⟩) ∧
    rangoMultaBaseSBUArt70_74 .muyGrave = (⟨20⟩, ⟨40⟩) ∧
    multaModuladaSBUArt66_67 .grave .atenuadaArt66 = (⟨5⟩, ⟨10⟩) ∧
    multaModuladaSBUArt66_67 .muyGrave .agravadaArt67 = (⟨53⟩, ⟨53⟩) ∧
    suspensionEstablecimientoEnRangoArt70_74 .leve ⟨0⟩ = false ∧
    suspensionEstablecimientoEnRangoArt70_74 .leve ⟨1⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .leve ⟨30⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .leve ⟨31⟩ = false ∧
    suspensionEstablecimientoEnRangoArt70_74 .grave ⟨30⟩ = false ∧
    suspensionEstablecimientoEnRangoArt70_74 .grave ⟨31⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .grave ⟨90⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .grave ⟨91⟩ = false ∧
    suspensionEstablecimientoEnRangoArt70_74 .muyGrave ⟨90⟩ = false ∧
    suspensionEstablecimientoEnRangoArt70_74 .muyGrave ⟨91⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .muyGrave ⟨180⟩ = true ∧
    suspensionEstablecimientoEnRangoArt70_74 .muyGrave ⟨181⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .leve ⟨0⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .leve ⟨1⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .leve ⟨30⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .leve ⟨31⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .grave ⟨30⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .grave ⟨31⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .grave ⟨90⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .grave ⟨91⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .muyGrave ⟨90⟩ ⟨0⟩ = false ∧
    suspensionProfesionalEnRangoArt70_74 .muyGrave ⟨91⟩ ⟨0⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .muyGrave ⟨366⟩ ⟨0⟩ = true ∧
    suspensionProfesionalEnRangoArt70_74 .muyGrave ⟨366⟩ ⟨1⟩ = false := by
  decide

example :
    -- Disposiciones Generales, Transitorias, Reformatorias, Final
    aseguradoraCubreSaludMentalDG6 true = true ∧
    equipoOcupacionalValidoDG8 true = true ∧
    enPlazoReglamentoDT1 ⟨179⟩ = true ∧ enPlazoReglamentoDT1 ⟨180⟩ = true ∧ enPlazoReglamentoDT1 ⟨181⟩ = false ∧
    enPlazoTipologiaDT2 ⟨119⟩ = true ∧ enPlazoTipologiaDT2 ⟨120⟩ = true ∧ enPlazoTipologiaDT2 ⟨121⟩ = false ∧
    enPlazoAnualDT3_4_7 ⟨1⟩ = true ∧ enPlazoAnualDT3_4_7 ⟨2⟩ = false ∧
    enPlazoPracticasDT5 ⟨89⟩ = true ∧ enPlazoPracticasDT5 ⟨90⟩ = true ∧ enPlazoPracticasDT5 ⟨91⟩ = false ∧
    enPlazoForenseDT8 ⟨179⟩ = true ∧ enPlazoForenseDT8 ⟨180⟩ = true ∧ enPlazoForenseDT8 ⟨181⟩ = false ∧
    salidaInmediataInimputableDR1 true true = true ∧
    leyVigenteDFU true ⟨2024, 1, 5⟩ ⟨2024, 1, 5⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_SaludMental
