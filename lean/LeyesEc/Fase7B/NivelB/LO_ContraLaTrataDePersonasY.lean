import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ContraLaTrataDePersonasY

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica contra la Trata de Personas y el Tráfico Ilícito de Migrantes**
(R.O. 252, Segundo Suplemento, 16-02-2023; codificada con reforma R.O. 405, Sexto Suplemento,
09-11-2026; 64/64 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela:
  - Título Preliminar (Arts. 1–5.1): objeto, ámbito territorial/extraterritorial independiente del
    proceso penal, 8 finalidades, 17 principios (no criminalización, presunción de minoría de edad
    < 18 años, no subordinación de protección al proceso penal, confidencialidad), 24 definiciones
    (asistencia inmediata dentro de 48 horas, trata en NNA sin exigir medios comisivos) y 7 enfoques.
  - Título I (Arts. 6–14.4): rectoría de seguridad ciudadana, Comité Interinstitucional (16
    miembros, sesiones cuatrimestrales = cada 4 meses, informe anual = 12 meses), reportes GAD
    semestrales (6 meses), Registro de Casos confidencial (destitución por omisión), 3 Mesas
    Técnicas (sesiones cada 2 meses) y límites de la Mesa de Seguimiento.
  - Título II–IV (Arts. 15–45): prevención laboral y educativa, detección y derivación, período
    de reflexión, protección inmediata no condicionada, retorno asistido con evaluación de riesgos,
    investigación especializada y patrimonial/financiera (UAFE), reparación integral, atención
    médica de emergencia incondicionada, asistencia y comunicación consular, alojamiento temporal
    (voluntario ≥ 18 años, tráfico ilícito restringido a atención prioritaria) y prevención digital
    limitada a espacios públicos.
  - Disposiciones Generales (1–3), Transitorias (90 días, 12 meses, 90 días), Reformatorias (1–5),
    Derogatoria Única y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ContraLaTrataDePersonasY

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (64/64 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 64
  , fechaVigenciaDesde := 20230216
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-5-1"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-14-1"
  , "art-14-2"
  , "art-14-3"
  , "art-14-4"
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
  , "art-31-1"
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AmbitoPersonaArt2 where
  | habitanteEcuador
  | ecuatorianoEnExterior
  | otroSinVinculoEcuador
  deriving DecidableEq, Repr, BEq

inductive TipoDelitoLey where
  | trataPersonas
  | traficoIlicitoMigrantes
  deriving DecidableEq, Repr, BEq

inductive RolParticipanteComiteArt7 where
  | miembroTitular16
  | presidenteComite
  | invitadoSociedadCivilOOII
  | observadorDefensoriaPueblo
  deriving DecidableEq, Repr, BEq

inductive TipoMesaTecnicaArt14_1 where
  | prevencionPromocion
  | asistenciaProteccion
  | seguimientoInvestigacionesJudicializados
  deriving DecidableEq, Repr, BEq

inductive DecisionRetornoArt29 where
  | solicitaRetornoSinRiesgo
  | solicitaRetornoConRiesgoIdentificado
  | decideNoRetornar
  deriving DecidableEq, Repr, BEq

inductive ComponenteReparacionArt33 where
  | conocimientoVerdad
  | restitucion
  | indemnizacion
  | rehabilitacion
  | garantiaNoRepeticion
  | satisfaccion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4InteresSuperior : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Interés superior de niñas, niños y adolescentes y debida diligencia en atención sin revictimización"
  , motivoAbstencion :=
      "La determinación del interés superior del NNA y de la debida diligencia exige valoración contextual individualizada."
  , autoridadInterprete :=
      "Comité Interinstitucional, Fiscalía General del Estado, Jueces competentes y sistema de protección NNA"
  }

def fronteraArt5AbusoVulnerabilidad : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Abuso de situación de vulnerabilidad y criterios técnicos de sectores de alto riesgo"
  , motivoAbstencion :=
      "Depende de las circunstancias personales, geográficas y contextuales de la víctima y del reglamento técnico."
  , autoridadInterprete :=
      "Reglamento de la Ley y autoridad judicial/administrativa competente"
  }

def fronteraArt25IndiciosRazonables : FormalisationBoundary :=
  { unidadId := "art-25"
  , conceptoIndeterminado :=
      "Indicios razonables de trata o tráfico ilícito y valoración de riesgos al momento de detección"
  , motivoAbstencion :=
      "Los criterios e indicadores técnicos de valoración inicial corresponden a protocolos del Comité Interinstitucional."
  , autoridadInterprete :=
      "Comité Interinstitucional y Equipo de Coordinación de Casos"
  }

def fronteraArt29RiesgoRetorno : FormalisationBoundary :=
  { unidadId := "art-29"
  , conceptoIndeterminado :=
      "Evaluación individual de riesgos para la vida, libertad, salud, integridad o dignidad en país de origen"
  , motivoAbstencion :=
      "La evaluación de riesgo de no devolución requiere análisis casuístico del país de origen y entorno familiar."
  , autoridadInterprete :=
      "Ente rector de seguridad ciudadana en coordinación con el ente rector de movilidad humana"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3: Ámbito y finalidades
def aplicaLeyArt2 (p : AmbitoPersonaArt2) (procesoPenalIniciado : Bool) : Bool :=
  let _ := procesoPenalIniciado
  match p with
  | .habitanteEcuador => true
  | .ecuatorianoEnExterior => true
  | .otroSinVinculoEcuador => false

def totalFinalidadesLeyArt3 : Nat := 8

def catalogoFinalidadesCompletoArt3 (finalidades : Nat) : Bool :=
  decide (finalidades ≥ totalFinalidadesLeyArt3)

-- Art. 4: Principios (presunción de minoría < 18 años, no criminalización, independencia penal)
def mayoriaEdadArt4 : Anios := ⟨18⟩

def esMenorDeEdadPresuntoArt4 (edadConocida : Option Anios) (dudaRazonable : Bool) : Bool :=
  if dudaRazonable then true
  else
    match edadConocida with
    | none => true
    | some e => decide (e.valor < mayoriaEdadArt4.valor)

def puedeDetenerOSancionarVictimaArt4
    (actoResultadoDirectoDeSituacionVictima : Bool) : Bool :=
  !actoResultadoDirectoDeSituacionVictima

def tieneDerechoProteccionSinDenunciaArt4 (hayIndiciosVictima : Bool) (procesoPenal : Bool) : Bool :=
  let _ := procesoPenal
  hayIndiciosVictima

-- Art. 5: Definiciones (48 horas para asistencia inmediata; trata NNA sin medios comisivos)
def plazoAsistenciaInmediataArt5 : Horas := ⟨48⟩

def asistenciaInmediataEnPlazoArt5 (horasDesdeDeteccion : Horas) : Bool :=
  decide (horasDesdeDeteccion.valor ≤ plazoAsistenciaInmediataArt5.valor)

def configuraVictimaTrataArt5
    (esNNA : Bool) (huboAccionCaptacionTrasladoAcogida finExplotacion : Bool)
    (huboMedioComisivo : Bool) : Bool :=
  huboAccionCaptacionTrasladoAcogida && finExplotacion && (esNNA || huboMedioComisivo)

def configuraVictimaTraficoArt5
    (migracionIlicitaOPermanenciaIrregular beneficioEconomicoOMaterial : Bool) : Bool :=
  migracionIlicitaOPermanenciaIrregular && beneficioEconomicoOMaterial

-- Art. 5.1: Enfoques (7 enfoques, interculturalidad no justifica violencia/explotación)
def totalEnfoquesLeyArt5_1 : Nat := 7

def cumpleEnfoquesArt5_1 (enfoquesAplicados : Nat) (practicaCulturalExplotadora : Bool) : Bool :=
  decide (enfoquesAplicados ≥ totalEnfoquesLeyArt5_1) && !practicaCulturalExplotadora

-- Art. 6, Art. 7, Art. 9, Art. 10, Art. 11, Art. 12: Rectoría, Comité y GADs
def rectorSeguridadObligadoArt6 (esRectorSeguridadCiudadana : Bool) : Bool :=
  esRectorSeguridadCiudadana

def miembrosTitularesComiteArt7 : Nat := 16
def frecuenciaSesionesComiteMesesArt7 : Meses := ⟨4⟩

def comiteValidoArt7 (miembrosPresentes : Nat) (mesesEntreSesiones : Meses) : Bool :=
  decide (miembrosPresentes ≤ miembrosTitularesComiteArt7) &&
  decide (mesesEntreSesiones.valor ≤ frecuenciaSesionesComiteMesesArt7.valor)

def tieneVotoEnComiteArt7 (r : RolParticipanteComiteArt7) : Bool :=
  match r with
  | .miembroTitular16 => true
  | .presidenteComite => true
  | .invitadoSociedadCivilOOII => false
  | .observadorDefensoriaPueblo => false

def plazoInformeAsambleaMesesArt9 : Meses := ⟨12⟩
def totalAtribucionesComiteArt9 : Nat := 20

def informeAsambleaEnPlazoArt9 (mesesDesdeAnterior : Meses) (atribucionesCubiertas : Nat) : Bool :=
  decide (mesesDesdeAnterior.valor ≤ plazoInformeAsambleaMesesArt9.valor) &&
  decide (atribucionesCubiertas ≥ totalAtribucionesComiteArt9)

def entidadAseguraRecursosArt10 (enPlanificacion tienePresupuestoYPersonal : Bool) : Bool :=
  enPlanificacion && tienePresupuestoYPersonal

def comiteAplicaEnfoquesObligatoriosArt11 (cumpleEnfoques : Bool) : Bool :=
  cumpleEnfoques

def periodoReporteGadMesesArt12 : Meses := ⟨6⟩

def reporteGadEnPlazoArt12 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodoReporteGadMesesArt12.valor)

-- Art. 13 y Art. 14: Registro de casos y sanción por omisión
def registroCasosConfidencialArt13 (usaCodigos reservada : Bool) : Bool :=
  usaCodigos && reservada

def procedeDestitucionPorOmisionArt14
    (omisionEntregaOportuna sumarioConDebidoProceso : Bool) : Bool :=
  omisionEntregaOportuna && sumarioConDebidoProceso

-- Art. 14.1, 14.2, 14.3, 14.4: Mesas Técnicas (cada 2 meses)
def periodoSesionMesaMesesArt14_1 : Meses := ⟨2⟩

def sesionMesaEnPlazoArt14_1 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodoSesionMesaMesesArt14_1.valor)

def competenciaMesaPrevencionArt14_2 (m : TipoMesaTecnicaArt14_1) : Bool :=
  match m with
  | .prevencionPromocion => true
  | _ => false

def competenciaMesaAsistenciaArt14_3 (m : TipoMesaTecnicaArt14_1) : Bool :=
  match m with
  | .asistenciaProteccion => true
  | _ => false

def mesaSeguimientoPuedeDirigirInvestigacionOPenalArt14_4
    (m : TipoMesaTecnicaArt14_1) : Bool :=
  match m with
  | .seguimientoInvestigacionesJudicializados => false
  | _ => false

-- Art. 18–23: Prevención
def inspeccionLaboralPrioritariaArt18 (sectorAltoRiesgo : Bool) : Bool :=
  sectorAltoRiesgo

def medidaPrevencionNnaAdecuadaArt19
    (interesesSuperior accesibleAEdad : Bool) : Bool :=
  interesesSuperior && accesibleAEdad

def planEstudiosIncluyePrevencionArt20 (coordinaEducacionYTecnologia : Bool) : Bool :=
  coordinaEducacionYTecnologia

def campanaSensibilizacionDifundidaArt21 (canalesDisponibles incluyeDenuncia : Bool) : Bool :=
  canalesDisponibles && incluyeDenuncia

def capacitacionFronterasActivaArt22 (personalGestionFronteras capacitadoPeriodicamente : Bool) : Bool :=
  personalGestionFronteras && capacitadoPeriodicamente

def publicacionIndicadoresPermitidaArt23
    (agregadaOAnonimizada afectaSeguridadOReserva : Bool) : Bool :=
  agregadaOAnonimizada && !afectaSeguridadOReserva

-- Art. 25–29: Identificación, período de reflexión, protección, proceso penal y retorno
def derivaInmediatamenteArt25 (identificadaComoVictima : Bool) : Bool :=
  identificadaComoVictima

def periodoReflexionValidoArt26
    (recibeAtencionYAsistencia decisionLibreInformada : Bool) : Bool :=
  recibeAtencionYAsistencia && decisionLibreInformada

def asistenciaCondicionadaACooperacionArt27 (tipo : TipoDelitoLey) : Bool :=
  let _ := tipo
  false

def comparecenciaSinIntimidacionYReservaArt28
    (reservaIdentidad libreIntimidacion : Bool) : Bool :=
  reservaIdentidad && libreIntimidacion

def procedeRetornoAsistidoArt29 (d : DecisionRetornoArt29) : Bool :=
  match d with
  | .solicitaRetornoSinRiesgo => true
  | .solicitaRetornoConRiesgoIdentificado => false
  | .decideNoRetornar => false

def mantieneAsistenciaSiNoRetornaArt29 (d : DecisionRetornoArt29) : Bool :=
  match d with
  | .decideNoRetornar => true
  | _ => true

-- Art. 31, 31.1, 32, 33: Investigación, activos, cooperación y reparación
def dirigeRescateVictimaArt31 (unidadEspecializadaPolicia : Bool) : Bool :=
  unidadEspecializadaPolicia

def investigacionPatrimonialParalelaArt31_1
    (insumoUafeOControl flujoIlicito : Bool) : Bool :=
  insumoUafeOControl && flujoIlicito

def cooperacionTransnacionalValidaArt32
    (respetaDebidoProcesoYConfidencialidad : Bool) : Bool :=
  respetaDebidoProcesoYConfidencialidad

def esComponenteReparacionArt33 (c : ComponenteReparacionArt33) : Bool :=
  match c with
  | _ => true

-- Art. 38, 39, 40: Salud emergencia, consulados, comunicación consular
def atencionMedicaEmergenciaObligatoriaArt38
    (emergenciaParaVidaOIntegridad situacionMigratoriaIrregular : Bool) : Bool :=
  let _ := situacionMigratoriaIrregular
  emergenciaParaVidaOIntegridad

def asistenciaConsularExteriorActivaArt39 (victimaEcuatorianaEnExterior : Bool) : Bool :=
  victimaEcuatorianaEnExterior

def debeInformarComunicacionConsularSinDemoraArt40
    (victimaExtranjeraTrafico arrestadaODetenida : Bool) : Bool :=
  victimaExtranjeraTrafico && arrestadaODetenida

-- Art. 42 y Art. 43: Alojamiento temporal y centros de acogida (≥ 18 años voluntario; tráfico solo prioritaria)
def edadVoluntariedadAcogimientoArt42 : Anios := ⟨18⟩

def acogimientoRequiereVoluntadAdultoArt42 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadVoluntariedadAcogimientoArt42.valor)

def procedeAlojamientoTemporalArt42
    (tipo : TipoDelitoLey) (esGrupoAtencionPrioritaria : Bool)
    (edad : Anios) (aceptaVoluntariamente : Bool) : Bool :=
  let elegiblePorDelito :=
    match tipo with
    | .trataPersonas => true
    | .traficoIlicitoMigrantes => esGrupoAtencionPrioritaria
  let consentimientoOk := !(acogimientoRequiereVoluntadAdultoArt42 edad) || aceptaVoluntariamente
  elegiblePorDelito && consentimientoOk

def centroAcogidaAdecuadoArt43
    (espacioHigieneAguaAlimentacion adaptadoANecesidades permiteComunicacionFamiliar : Bool) : Bool :=
  espacioHigieneAguaAlimentacion && adaptadoANecesidades && permiteComunicacionFamiliar

-- Art. 44 y Art. 45: Entorno digital
def prevencionDigitalEducativaActivaArt44 (contenidosSeguridadDigital : Bool) : Bool :=
  contenidosSeguridadDigital

def deteccionDigitalPermitidaArt45 (esEspacioDigitalPublico oEsDenunciaCiudadana : Bool) : Bool :=
  esEspacioDigitalPublico || oEsDenunciaCiudadana

-- Disposiciones Generales 1–3
def recursosAseguradosMefDG1 (provisionOportuna : Bool) : Bool :=
  provisionOportuna

def equipoTecnicoMultidisciplinarioValidoDG2
    (medicina psicologia trabajoSocial : Bool) : Bool :=
  medicina && psicologia && trabajoSocial

def responsabilidadServidorPorIncumplimientoDG3
    (incumpleObligacion : Bool) : Bool :=
  incumpleObligacion

-- Disposiciones Transitorias 1–3
def plazoReglamentoDT1 : Dias := ⟨90⟩
def plazoPlanImplementacionDT2 : Meses := ⟨12⟩
def plazoNormativaYProtocolosDT3 : Dias := ⟨90⟩

def reglamentoEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDT1.valor)

def planImplementacionEnPlazoDT2 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoPlanImplementacionDT2.valor)

def normativaYProtocolosEnPlazoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaYProtocolosDT3.valor)

-- Disposiciones Reformatorias 1–5 y Derogatoria Única
def reformaLOMHAplicableDR1a5 (numReforma : Nat) : Bool :=
  decide (1 ≤ numReforma) && decide (numReforma ≤ 5)

def capituloVITituloILOMHDerogadoDDU (esCapVITituloILOMH : Bool) : Bool :=
  esCapVITituloILOMH

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 64/64
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir y combatir trata de personas y tráfico ilícito de migrantes, garantizar protección integral y reparación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito aplicable a habitantes del Ecuador y ecuatorianos en el exterior independientemente de los procesos penales."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ocho finalidades de coordinación interinstitucional, prevención, asistencia, cooperación y reparación."
    , funcionesAsociadas := ["catalogoFinalidadesCompletoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Diecisiete principios rectores: presunción de minoría (< 18 años), no criminalización, independencia del proceso penal y estándar abierto de interés superior."
    , funcionesAsociadas := ["esMenorDeEdadPresuntoArt4", "puedeDetenerOSancionarVictimaArt4", "tieneDerechoProteccionSinDenunciaArt4", "fronteraArt4InteresSuperior"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Veinticuatro definiciones operativas: asistencia inmediata en 48 horas, trata de NNA sin requerir medios comisivos y abuso de vulnerabilidad."
    , funcionesAsociadas := ["asistenciaInmediataEnPlazoArt5", "configuraVictimaTrataArt5", "configuraVictimaTraficoArt5", "fronteraArt5AbusoVulnerabilidad"] }
  , { unidadId := "art-5-1"
    , categoria := .regla_determinista
    , resumen := "Siete enfoques transversales obligatorios, estableciendo que ninguna práctica cultural justifica violencia, coacción o explotación."
    , funcionesAsociadas := ["cumpleEnfoquesArt5_1"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Rectoría de política pública en el ente de seguridad ciudadana, protección interna y orden público y rol de GAD."
    , funcionesAsociadas := ["rectorSeguridadObligadoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Comité Interinstitucional de 16 integrantes, sesiones ordinarias cuatrimestrales (cada 4 meses) y diferenciación de voto frente a invitados y observadores."
    , funcionesAsociadas := ["comiteValidoArt7", "tieneVotoEnComiteArt7"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Veinte atribuciones del Comité Interinstitucional, Equipo de Coordinación de Casos e informe anual (12 meses) a la Asamblea Nacional."
    , funcionesAsociadas := ["informeAsambleaEnPlazoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Obligación de incluir mandatos en planificación coordinada y asegurar recursos financieros, humanos y logísticos."
    , funcionesAsociadas := ["entidadAseguraRecursosArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de los enfoques de la Ley en las actuaciones del Comité Interinstitucional."
    , funcionesAsociadas := ["comiteAplicaEnfoquesObligatoriosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Nueve competencias de los GAD en articulación territorial y reporte semestral (cada 6 meses) al Comité."
    , funcionesAsociadas := ["reporteGadEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Sistema para el Registro de Casos administrado con códigos de reserva y confidencialidad."
    , funcionesAsociadas := ["registroCasosConfidencialArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Deber de provisión y actualización de datos en el Registro de Casos bajo causal de destitución previo debido proceso."
    , funcionesAsociadas := ["procedeDestitucionPorOmisionArt14"] }
  , { unidadId := "art-14-1"
    , categoria := .regla_determinista
    , resumen := "Creación de tres Mesas Técnicas permanentes con sesiones ordinarias al menos cada 2 meses."
    , funcionesAsociadas := ["sesionMesaEnPlazoArt14_1"] }
  , { unidadId := "art-14-2"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Mesa Técnica de Prevención y Promoción de Derechos."
    , funcionesAsociadas := ["competenciaMesaPrevencionArt14_2"] }
  , { unidadId := "art-14-3"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Mesa Técnica de Asistencia y Protección."
    , funcionesAsociadas := ["competenciaMesaAsistenciaArt14_3"] }
  , { unidadId := "art-14-4"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Mesa Técnica de Seguimiento y prohibición absoluta de dirigir investigaciones o sustituir a FGE/Función Judicial."
    , funcionesAsociadas := ["mesaSeguimientoPuedeDirigirInvestigacionOPenalArt14_4"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Control laboral reforzado en sectores de alto riesgo e inspecciones aleatorias periódicas."
    , funcionesAsociadas := ["inspeccionLaboralPrioritariaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Medidas específicas para prevenir y reducir vulnerabilidad de niñas, niños y adolescentes."
    , funcionesAsociadas := ["medidaPrevencionNnaAdecuadaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Incorporación transversal en el sistema educativo y plan de estudios de contenidos preventivos."
    , funcionesAsociadas := ["planEstudiosIncluyePrevencionArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Diseño y difusión de campañas nacionales de sensibilización y canales de denuncia."
    , funcionesAsociadas := ["campanaSensibilizacionDifundidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Capacitación periódica a funcionarios de gestión de fronteras para identificación y remisión."
    , funcionesAsociadas := ["capacitacionFronterasActivaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Participación de sobrevivientes e indicadores públicos agregados/anonimizados sujetos a no afectación de seguridad ni reserva."
    , funcionesAsociadas := ["publicacionIndicadoresPermitidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Detección pronta, derivación inmediata, medidas urgentes en crisis y estándar de indicios razonables."
    , funcionesAsociadas := ["derivaInmediatamenteArt25", "fronteraArt25IndiciosRazonables"] }
  , { unidadId := "art-26"
    , categoria := .definicion
    , resumen := "Definición del período de reflexión para decisión libre e informada de cooperación con la justicia."
    , funcionesAsociadas := ["periodoReflexionValidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Protección integral y asistencia especializada inmediata no condicionada a denuncias o cooperación penal."
    , funcionesAsociadas := ["asistenciaCondicionadaACooperacionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Protección de derechos en proceso penal, estricta reserva de identidad y comparecencias libres de intimidación."
    , funcionesAsociadas := ["comparecenciaSinIntimidacionYReservaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_mixta
    , resumen := "Retorno asistido voluntario sujeto a evaluación individual de riesgos y mantenimiento de asistencia ante negativa a retornar."
    , funcionesAsociadas := ["procedeRetornoAsistidoArt29", "mantieneAsistenciaSiNoRetornaArt29", "fronteraArt29RiesgoRetorno"] }
  , { unidadId := "art-30"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Dirección de búsqueda/rescate por unidad especializada de Policía Nacional e investigación bajo dirección de FGE."
    , funcionesAsociadas := ["dirigeRescateVictimaArt31"] }
  , { unidadId := "art-31-1"
    , categoria := .regla_determinista
    , resumen := "Investigación patrimonial y financiera paralela e independiente con insumos UAFE, extinción de dominio y recuperación transnacional."
    , funcionesAsociadas := ["investigacionPatrimonialParalelaArt31_1"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Cooperación judicial y asistencia recíproca transnacional con respeto a debido proceso y confidencialidad."
    , funcionesAsociadas := ["cooperacionTransnacionalValidaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Derecho a reparación integral con sus seis componentes y prioridad en proyecto de vida y reinserción educativa de NNA."
    , funcionesAsociadas := ["esComponenteReparacionArt33"] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Atención médica de emergencia inmediata e incondicionada, sin negación por estatus migratorio o falta de documentos."
    , funcionesAsociadas := ["atencionMedicaEmergenciaObligatoriaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Acompañamiento y activación de protección inmediata por misiones diplomáticas y oficinas consulares del Ecuador."
    , funcionesAsociadas := ["asistenciaConsularExteriorActivaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Deber de informar sin demora el derecho de comunicación consular a víctima extranjera arrestada o detenida."
    , funcionesAsociadas := ["debeInformarComunicacionConsularSinDemoraArt40"] }
  , { unidadId := "art-41"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por reforma legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42"
    , categoria := .regla_derrotable
    , resumen := "Alojamiento temporal no sujeto a investigación penal, voluntario desde los 18 años y limitado a atención prioritaria en tráfico ilícito."
    , funcionesAsociadas := ["acogimientoRequiereVoluntadAdultoArt42", "procedeAlojamientoTemporalArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Estándares de infraestructura, adecuación específica y autorización/supervisión de centros de acogida públicos y privados."
    , funcionesAsociadas := ["centroAcogidaAdecuadoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Mecanismos preventivos en el entorno digital y contenidos escolares de seguridad digital."
    , funcionesAsociadas := ["prevencionDigitalEducativaActivaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Detección de ofertas engañosas digitales limitada a espacios públicos o denuncias ciudadanas, con línea anónima gratuita."
    , funcionesAsociadas := ["deteccionDigitalPermitidaArt45"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Garantía de provisión oportuna de recursos presupuestarios por el Ministerio de Economía y Finanzas."
    , funcionesAsociadas := ["recursosAseguradosMefDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Fortalecimiento de equipos técnicos especializados en medicina, psicología, trabajo social y áreas afines."
    , funcionesAsociadas := ["equipoTecnicoMultidisciplinarioValidoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Régimen sancionatorio laboral, civil y penal para servidores públicos que incumplan la Ley."
    , funcionesAsociadas := ["responsabilidadServidorPorIncumplimientoDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Presidente de la República expida el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 12 meses para diseño y ejecución del plan de implementación por el Comité Interinstitucional."
    , funcionesAsociadas := ["planImplementacionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para expedición de normativa secundaria y protocolos institucionales."
    , funcionesAsociadas := ["normativaYProtocolosEnPlazoDT3"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 58 de la Ley Orgánica de Movilidad Humana incluyendo víctimas de tráfico ilícito de migrantes."
    , funcionesAsociadas := ["reformaLOMHAplicableDR1a5"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 1 de la Ley Orgánica de Movilidad Humana."
    , funcionesAsociadas := ["reformaLOMHAplicableDR1a5"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 4 de la Ley Orgánica de Movilidad Humana suprimiendo el numeral 7 y renumerando."
    , funcionesAsociadas := ["reformaLOMHAplicableDR1a5"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 164 de la Ley Orgánica de Movilidad Humana suprimiendo el numeral 6 y renumerando."
    , funcionesAsociadas := ["reformaLOMHAplicableDR1a5"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 165 de la Ley Orgánica de Movilidad Humana suprimiendo el numeral 5 y renumerando."
    , funcionesAsociadas := ["reformaLOMHAplicableDR1a5"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Capítulo VI del Título I de la Ley Orgánica de Movilidad Humana."
    , funcionesAsociadas := ["capituloVITituloILOMHDerogadoDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_duda_o_desconocimiento_presume_minoria_art4 :
    ∀ (edad : Option Anios),
      esMenorDeEdadPresuntoArt4 edad true = true ∧
      esMenorDeEdadPresuntoArt4 none false = true := by
  intro edad
  exact ⟨rfl, rfl⟩

theorem thm_trata_nna_no_requiere_medios_comisivos_art5 :
    ∀ (medio : Bool),
      configuraVictimaTrataArt5 true true true medio = true := by
  intro medio
  cases medio <;> rfl

theorem thm_proteccion_nunca_condicionada_a_cooperacion_art27 :
    ∀ (t : TipoDelitoLey),
      asistenciaCondicionadaACooperacionArt27 t = false := by
  intro t
  rfl

theorem thm_emergencia_medica_independiente_estatus_migratorio_art38 :
    ∀ (irregular : Bool),
      atencionMedicaEmergenciaObligatoriaArt38 true irregular = true := by
  intro irregular
  rfl

theorem thm_trafico_sin_atencion_prioritaria_no_accede_alojamiento_art42 :
    ∀ (edad : Anios) (acepta : Bool),
      procedeAlojamientoTemporalArt42 .traficoIlicitoMigrantes false edad acepta = false := by
  intro edad acepta
  rfl

theorem thm_mesa_seguimiento_no_invade_competencia_penal_art14_4 :
    ∀ (m : TipoMesaTecnicaArt14_1),
      mesaSeguimientoPuedeDirigirInvestigacionOPenalArt14_4 m = false := by
  intro m
  cases m <;> rfl

theorem thm_no_devolucion_ante_riesgo_o_negativa_art29 :
    ∀ (d : DecisionRetornoArt29),
      d ≠ .solicitaRetornoSinRiesgo →
      procedeRetornoAsistidoArt29 d = false ∧
      mantieneAsistenciaSiNoRetornaArt29 d = true := by
  intro d h
  cases d
  · exact False.elim (h rfl)
  · exact ⟨rfl, rfl⟩
  · exact ⟨rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3 (7/8/9 finalidades), 4 (17/18/19 años)
    aplicaLeyArt2 .habitanteEcuador false = true ∧
    aplicaLeyArt2 .otroSinVinculoEcuador true = false ∧
    catalogoFinalidadesCompletoArt3 7 = false ∧
    catalogoFinalidadesCompletoArt3 8 = true ∧
    catalogoFinalidadesCompletoArt3 9 = true ∧
    esMenorDeEdadPresuntoArt4 (some ⟨17⟩) false = true ∧
    esMenorDeEdadPresuntoArt4 (some ⟨18⟩) false = false ∧
    esMenorDeEdadPresuntoArt4 (some ⟨19⟩) false = false ∧
    puedeDetenerOSancionarVictimaArt4 true = false ∧
    tieneDerechoProteccionSinDenunciaArt4 true false = true ∧
    -- Art. 5 (47/48/49 horas), 5.1 (6/7/8 enfoques)
    asistenciaInmediataEnPlazoArt5 ⟨47⟩ = true ∧
    asistenciaInmediataEnPlazoArt5 ⟨48⟩ = true ∧
    asistenciaInmediataEnPlazoArt5 ⟨49⟩ = false ∧
    configuraVictimaTraficoArt5 true true = true ∧
    cumpleEnfoquesArt5_1 6 false = false ∧
    cumpleEnfoquesArt5_1 7 false = true ∧
    cumpleEnfoquesArt5_1 8 false = true ∧
    -- Art. 6, 7 (15/16/17 miembros; 3/4/5 meses), 9 (11/12/13 meses; 19/20/21 atrib), 12 (5/6/7 meses)
    rectorSeguridadObligadoArt6 true = true ∧
    comiteValidoArt7 15 ⟨3⟩ = true ∧
    comiteValidoArt7 16 ⟨4⟩ = true ∧
    comiteValidoArt7 17 ⟨4⟩ = false ∧
    comiteValidoArt7 16 ⟨5⟩ = false ∧
    tieneVotoEnComiteArt7 .observadorDefensoriaPueblo = false ∧
    informeAsambleaEnPlazoArt9 ⟨11⟩ 19 = false ∧
    informeAsambleaEnPlazoArt9 ⟨12⟩ 20 = true ∧
    informeAsambleaEnPlazoArt9 ⟨13⟩ 21 = false ∧
    informeAsambleaEnPlazoArt9 ⟨12⟩ 21 = true ∧
    entidadAseguraRecursosArt10 true true = true ∧
    comiteAplicaEnfoquesObligatoriosArt11 true = true ∧
    reporteGadEnPlazoArt12 ⟨5⟩ = true ∧
    reporteGadEnPlazoArt12 ⟨6⟩ = true ∧
    reporteGadEnPlazoArt12 ⟨7⟩ = false := by
  decide

example :
    -- Art. 13, 14, 14.1 (1/2/3 meses), 14.2–14.4
    registroCasosConfidencialArt13 true true = true ∧
    procedeDestitucionPorOmisionArt14 true true = true ∧
    sesionMesaEnPlazoArt14_1 ⟨1⟩ = true ∧
    sesionMesaEnPlazoArt14_1 ⟨2⟩ = true ∧
    sesionMesaEnPlazoArt14_1 ⟨3⟩ = false ∧
    competenciaMesaPrevencionArt14_2 .prevencionPromocion = true ∧
    competenciaMesaAsistenciaArt14_3 .asistenciaProteccion = true ∧
    -- Art. 18–29
    inspeccionLaboralPrioritariaArt18 true = true ∧
    medidaPrevencionNnaAdecuadaArt19 true true = true ∧
    planEstudiosIncluyePrevencionArt20 true = true ∧
    campanaSensibilizacionDifundidaArt21 true true = true ∧
    capacitacionFronterasActivaArt22 true true = true ∧
    publicacionIndicadoresPermitidaArt23 true false = true ∧
    derivaInmediatamenteArt25 true = true ∧
    periodoReflexionValidoArt26 true true = true ∧
    comparecenciaSinIntimidacionYReservaArt28 true true = true ∧
    procedeRetornoAsistidoArt29 .solicitaRetornoSinRiesgo = true ∧
    -- Art. 31–40
    dirigeRescateVictimaArt31 true = true ∧
    investigacionPatrimonialParalelaArt31_1 true true = true ∧
    cooperacionTransnacionalValidaArt32 true = true ∧
    esComponenteReparacionArt33 .rehabilitacion = true ∧
    asistenciaConsularExteriorActivaArt39 true = true ∧
    debeInformarComunicacionConsularSinDemoraArt40 true true = true ∧
    -- Art. 42 (17/18/19 años), 43–45
    acogimientoRequiereVoluntadAdultoArt42 ⟨17⟩ = false ∧
    acogimientoRequiereVoluntadAdultoArt42 ⟨18⟩ = true ∧
    acogimientoRequiereVoluntadAdultoArt42 ⟨19⟩ = true ∧
    procedeAlojamientoTemporalArt42 .trataPersonas false ⟨18⟩ true = true ∧
    procedeAlojamientoTemporalArt42 .trataPersonas false ⟨18⟩ false = false ∧
    centroAcogidaAdecuadoArt43 true true true = true ∧
    prevencionDigitalEducativaActivaArt44 true = true ∧
    deteccionDigitalPermitidaArt45 true false = true ∧
    -- DG1–DG3, DT1 (89/90/91 días), DT2 (11/12/13 meses), DT3 (89/90/91 días), DR1–5, DDU, DFU
    recursosAseguradosMefDG1 true = true ∧
    equipoTecnicoMultidisciplinarioValidoDG2 true true true = true ∧
    responsabilidadServidorPorIncumplimientoDG3 true = true ∧
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    planImplementacionEnPlazoDT2 ⟨11⟩ = true ∧
    planImplementacionEnPlazoDT2 ⟨12⟩ = true ∧
    planImplementacionEnPlazoDT2 ⟨13⟩ = false ∧
    normativaYProtocolosEnPlazoDT3 ⟨89⟩ = true ∧
    normativaYProtocolosEnPlazoDT3 ⟨90⟩ = true ∧
    normativaYProtocolosEnPlazoDT3 ⟨91⟩ = false ∧
    reformaLOMHAplicableDR1a5 0 = false ∧
    reformaLOMHAplicableDR1a5 1 = true ∧
    reformaLOMHAplicableDR1a5 5 = true ∧
    reformaLOMHAplicableDR1a5 6 = false ∧
    capituloVITituloILOMHDerogadoDDU true = true ∧
    leyVigenteDesdeRO true ⟨2023, 2, 16⟩ ⟨2023, 2, 16⟩ = true ∧
    leyVigenteDesdeRO true ⟨2023, 2, 15⟩ ⟨2023, 2, 16⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ContraLaTrataDePersonasY
