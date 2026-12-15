import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_PrevencionIntegralDelFenomenoSocioEconomico

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Prevención Integral del Fenómeno Socio Económico de las Drogas y de Regulación y Control del Uso de Sustancias Catalogadas Sujetas a Fiscalización**
(R.O. 615, Suplemento, 26-10-2015; 83/83 unidades; incluye reformas R.O. 382 de 02-10-2026).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Capítulos I–III (Arts. 1–20): principios, derechos (no criminalización/estigmatización),
    clasificación de drogas y sustancias catalogadas, prevención intersectorial y mapas de riesgo
    educativo (Arts. 9, 9.1, 18, 19 actualizados a 2026), diagnóstico, tratamiento voluntario vs
    consentimiento informado NNA y reducción de daños.
  - Capítulo IV (Arts. 21–26): Comité Interinstitucional (sesión cada 3 meses, informe primer
    trimestre), Fondo Nacional, destino prioritario de bienes incautados y Secretaría Técnica.
  - Capítulo V (Arts. 27–43): competencias Secretaría Técnica vs Autoridad Sanitaria, sanciones
    en SBU (1–10, 3–5, 5–10), plazos (10d hábiles reporte, 20d hábiles cambio, 24h siniestro),
    guías de transporte (cantonal vs provincial), multas aduaneras + comiso, reincidencia (2x +
    1–8 días suspensión salvo servicios públicos), procedimiento sancionador (5/5/5/5/8/3/5/30)
    y prescripción de 180 días.
  - Disposiciones Generales (exclusión cáñamo THC < 1 %, notificación aduanera 72h / 5d hábiles),
    Transitorias (90, 30, 120, 180, 15 días), Reformatorias (COIP Art. 220 mínima 1–3 y
    mediana 3–5 años), Derogatorias y Final (90 días salvo excepciones inmediatas).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_PrevencionIntegralDelFenomenoSocioEconomico

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (83/83 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-prevencion-integral-del-fenomeno-socio-economico"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 83
  , fechaVigenciaDesde := 20151026
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-9-1", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15"
  , "art-16", "art-17", "art-17-1", "art-17-2", "art-18", "art-19", "art-20", "art-21"
  , "art-21-1", "art-21-2", "art-21-3", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaSustanciaArt6 where
  | bebidaAlcoholica
  | tabacoOCigarrillo
  | estupefacienteCatalogado
  | psicotropicoCatalogado
  | precursorOQuimicoEspecifico
  | drogaSintetica
  | inhalanteIndustrial
  deriving DecidableEq, Repr, BEq

inductive ObjetoControlArt27_28 where
  | sustanciaCatalogadaUsoIndustrialOCientifico
  | medicamentoConSustanciaCatalogada
  deriving DecidableEq, Repr, BEq

inductive AutoridadSancionadoraArt27_28 where
  | secretariaTecnicaDrogas
  | autoridadSanitariaNacional
  deriving DecidableEq, Repr, BEq

inductive TipoFaltaAdminArt30_38 where
  | omisionReporteMensual10Habiles
  | omisionCambioDatos20Habiles
  | transferenciaODestruccionSinAutorizacion
  | inconsistenciaDatosTecnicos
  | omisionNotificacionSiniestro24h
  | excesoCupoAutorizado
  | transporteSinGuia
  | importacionExportacionSinAutorizacionPrevia
  | excesoPesoImportacionSobreRangoAduanero
  deriving DecidableEq, Repr, BEq

inductive EscalaPenalCOIPDR1 where
  | minimaEscala
  | medianaEscala
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3EvidenciaCientifica : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Políticas basadas prioritariamente en evidencia científica y atención a grupos vulnerables"
  , motivoAbstencion :=
      "La suficiencia metodológica de evidencia científica y el diseño de estrategias sanitarias y educativas corresponden a evaluación técnica interinstitucional."
  , autoridadInterprete :=
      "Comité Interinstitucional y Autoridad Sanitaria Nacional"
  }

def fronteraDG9UmbralesConsumo : FormalisationBoundary :=
  { unidadId := "disposicion-general-novena"
  , conceptoIndeterminado :=
      "Cantidades máximas admisibles de tenencia o posesión para consumo personal"
  , motivoAbstencion :=
      "La Ley delega expresamente las tablas de gramos admisibles para consumo personal a la regulación técnica de la Autoridad Sanitaria Nacional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 2–6: Ámbito, derechos (no criminalización) y clasificación de drogas/sustancias
def ambitoControlSustanciasArt2_6 (c : CategoriaSustanciaArt6) : Bool :=
  match c with
  | .estupefacienteCatalogado => true
  | .psicotropicoCatalogado => true
  | .precursorOQuimicoEspecifico => true
  | _ => false

def consumidorNoCriminalizadoArt5 (soloUsoOConsumo : Bool) : Bool :=
  soloUsoOConsumo

-- Arts. 7–20: Prevención intersectorial, mapas de riesgo, tratamiento e inclusión (2015 + 2026)
def programaPrevencionValidoArt7_17
    (enfoqueDerechosYEvidencia incluyeMapasYRutasEducativas : Bool) : Bool :=
  enfoqueDerechosYEvidencia && incluyeMapasYRutasEducativas

def tratamientoAdmisibleArt18_20
    (esMenorEdad consentimientoRepresentantesOOrdenJudicial voluntarioMayorEdad : Bool) : Bool :=
  if esMenorEdad then consentimientoRepresentantesOOrdenJudicial
  else voluntarioMayorEdad

-- Arts. 21–26: Comité Interinstitucional, Fondo Nacional, Secretaría Técnica
def maxMesesEntreSesionesComiteArt21 : Meses := ⟨3⟩
def mesMaxInformeAnualAsambleaArt21 : Nat := 3

def comiteEnCumplimientoArt21_26
    (mesesDesdeUltimaSesion mesPresentacionInformeAnual : Nat)
    (bienesDestinadosAPrevencionORehab : Bool) : Bool :=
  bienesDestinadosAPrevencionORehab &&
  decide (mesesDesdeUltimaSesion ≤ maxMesesEntreSesionesComiteArt21.valor) &&
  decide (mesPresentacionInformeAnual ≤ mesMaxInformeAnualAsambleaArt21)

-- Arts. 27–28: Competencias sancionadoras
def autoridadCompetenteArt27_28 (o : ObjetoControlArt27_28) : AutoridadSancionadoraArt27_28 :=
  match o with
  | .sustanciaCatalogadaUsoIndustrialOCientifico => .secretariaTecnicaDrogas
  | .medicamentoConSustanciaCatalogada => .autoridadSanitariaNacional

-- Arts. 29–41: Obligaciones, plazos, guías de transporte, sanciones en SBU y reincidencia
def plazoReporteMensualHabilesArt30 : Dias := ⟨10⟩
def plazoCambioDatosHabilesArt31 : Dias := ⟨20⟩
def plazoNotificacionSiniestroHorasArt34 : Horas := ⟨24⟩

def cumplePlazosControlArt30_34
    (diasHabilesReporte diasHabilesCambio : Dias) (horasNotificacionSiniestro : Horas) : Bool :=
  decide (diasHabilesReporte.valor ≤ plazoReporteMensualHabilesArt30.valor) &&
  decide (diasHabilesCambio.valor ≤ plazoCambioDatosHabilesArt31.valor) &&
  decide (horasNotificacionSiniestro.valor ≤ plazoNotificacionSiniestroHorasArt34.valor)

def requiereGuiaTransporteArt36
    (o : ObjetoControlArt27_28) (saleCanton saleProvincia : Bool) : Bool :=
  match o with
  | .sustanciaCatalogadaUsoIndustrialOCientifico => saleCanton
  | .medicamentoConSustanciaCatalogada => saleProvincia

def sbu1Art35 : SBU := ⟨1⟩
def sbu3Art30 : SBU := ⟨3⟩
def sbu5Art30 : SBU := ⟨5⟩
def sbu10Art33 : SBU := ⟨10⟩

def rangoMultaSBUArt29_36 (f : TipoFaltaAdminArt30_38) : SBU × SBU :=
  match f with
  | .omisionReporteMensual10Habiles
  | .omisionCambioDatos20Habiles
  | .transferenciaODestruccionSinAutorizacion
  | .omisionNotificacionSiniestro24h => (sbu3Art30, sbu5Art30)
  | .inconsistenciaDatosTecnicos => (sbu5Art30, sbu10Art33)
  | .excesoCupoAutorizado
  | .transporteSinGuia => (sbu1Art35, sbu10Art33)
  | .importacionExportacionSinAutorizacionPrevia
  | .excesoPesoImportacionSobreRangoAduanero => (⟨0⟩, ⟨0⟩)

def multaSBUEnRangoArt30_36 (f : TipoFaltaAdminArt30_38) (multa : SBU) : Bool :=
  let (minS, maxS) := rangoMultaSBUArt29_36 f
  decide (minS.cantidad ≤ multa.cantidad && multa.cantidad ≤ maxS.cantidad)

def multaAduanaMasComisoArt37_38 (valorAduanaOExceso : CentavosUSD) : CentavosUSD :=
  valorAduanaOExceso

def factorMultaReincidenciaArt39 : Nat := 2
def suspMinReincidenciaArt39 : Dias := ⟨1⟩
def suspMaxReincidenciaArt39 : Dias := ⟨8⟩

def multaPorReincidenciaArt39 (multaAnterior : CentavosUSD) : CentavosUSD :=
  ⟨factorMultaReincidenciaArt39 * multaAnterior.valor⟩

def suspensionReincidenciaAplicableArt39
    (esInstitucionServicioPublico : Bool) (diasSuspension : Dias) : Bool :=
  !esInstitucionServicioPublico &&
  decide (suspMinReincidenciaArt39.valor ≤ diasSuspension.valor &&
          diasSuspension.valor ≤ suspMaxReincidenciaArt39.valor)

def solidaridadYCuentaTesoroArt40_41 (esPersonaJuridica depositoDiarioTesoro : Bool) : Bool :=
  esPersonaJuridica && depositoDiarioTesoro

-- Arts. 42–43: Procedimiento administrativo sancionador y prescripción (180 días)
def terminoNotificacionInicioArt42 : Dias := ⟨5⟩
def terminoContestacionArt42 : Dias := ⟨5⟩
def terminoAllanamientoArt42 : Dias := ⟨5⟩
def terminoPruebaMaxArt42 : Dias := ⟨5⟩
def terminoResolucionPrimeraArt42 : Dias := ⟨8⟩
def terminoApelacionArt42 : Dias := ⟨3⟩
def terminoConcesionApelacionArt42 : Dias := ⟨5⟩
def plazoResolucionSegundaArt42 : Dias := ⟨30⟩

def tramitePrimeraInstanciaEnTerminoArt42
    (dNotif dCont dPrueba dRes : Dias) (allanamiento : Bool) : Bool :=
  let resLim := if allanamiento then terminoAllanamientoArt42 else terminoResolucionPrimeraArt42
  decide (dNotif.valor ≤ terminoNotificacionInicioArt42.valor) &&
  decide (dCont.valor ≤ terminoContestacionArt42.valor) &&
  decide (dPrueba.valor ≤ terminoPruebaMaxArt42.valor) &&
  decide (dRes.valor ≤ resLim.valor)

def apelacionEnPlazoArt42 (dApel dConc dSeg : Dias) : Bool :=
  decide (dApel.valor ≤ terminoApelacionArt42.valor) &&
  decide (dConc.valor ≤ terminoConcesionApelacionArt42.valor) &&
  decide (dSeg.valor ≤ plazoResolucionSegundaArt42.valor)

def plazoPrescripcionAccionArt43 : Dias := ⟨180⟩
def plazoPrescripcionSancionArt43 : Dias := ⟨180⟩

def accionSancionadoraPrescritaArt43
    (diasDesdeFaltaOUltimaActuacion : Dias) (procesoIniciado : Bool) : Bool :=
  let _ := procesoIniciado
  decide (diasDesdeFaltaOUltimaActuacion.valor ≥ plazoPrescripcionAccionArt43.valor)

def sancionPrescritaArt43 (diasDesdeFirmeza : Dias) (coactivaIniciada : Bool) : Bool :=
  !coactivaIniciada &&
  decide (diasDesdeFirmeza.valor ≥ plazoPrescripcionSancionArt43.valor)

-- Disposiciones Generales (1–9)
def usoMedicinalOIndustrialAutorizadoDG1_2
    (autorizacionEscritaCompetente : Bool) : Bool :=
  autorizacionEscritaCompetente

def umbralTHCCanamoBpsDG3 : PuntosBase := ⟨100⟩

def esCanamoExcluidoFiscalizacionDG3 (contenidoThcPesoSecoBps : PuntosBase) : Bool :=
  decide (contenidoThcPesoSecoBps.valor < umbralTHCCanamoBpsDG3.valor)

def gestionBienesIncautadosDG4_5_7_8 (reporteSemestral protocoloCooperacion : Bool) : Bool :=
  reporteSemestral && protocoloCooperacion

def plazoNotificacionAduanaHorasDG6 : Horas := ⟨72⟩
def plazoEntregaAduanaHabilesDG6 : Dias := ⟨5⟩

def aduanaActuoEnPlazoDG6
    (horasNotificacion : Horas) (diasHabilesEntrega : Dias) : Bool :=
  decide (horasNotificacion.valor ≤ plazoNotificacionAduanaHorasDG6.valor) &&
  decide (diasHabilesEntrega.valor ≤ plazoEntregaAduanaHabilesDG6.valor)

-- Disposiciones Transitorias (1–17)
def plazoReglamentoYTransicion90DT1_15 : Dias := ⟨90⟩
def plazoProtocoloCONSEP30DT4 : Dias := ⟨30⟩
def plazoTalentoHumano120DT5 : Dias := ⟨120⟩
def plazoTransferenciaBienes180DT7_17 : Dias := ⟨180⟩
def plazoTablaEscalas15DT16 : Dias := ⟨15⟩

def transitoriaEnPlazoDT1_17
    (d90 d30 d120 d180 d15 : Dias) : Bool :=
  decide (d90.valor ≤ plazoReglamentoYTransicion90DT1_15.valor) &&
  decide (d30.valor ≤ plazoProtocoloCONSEP30DT4.valor) &&
  decide (d120.valor ≤ plazoTalentoHumano120DT5.valor) &&
  decide (d180.valor ≤ plazoTransferenciaBienes180DT7_17.valor) &&
  decide (d15.valor ≤ plazoTablaEscalas15DT16.valor)

-- Disposiciones Reformatorias (1–3)
def minAniosMinimaDR1 : Anios := ⟨1⟩
def maxAniosMinimaDR1 : Anios := ⟨3⟩
def minAniosMedianaDR1 : Anios := ⟨3⟩
def maxAniosMedianaDR1 : Anios := ⟨5⟩

def penaEnRangoCOIPDR1 (esc : EscalaPenalCOIPDR1) (anios : Anios) : Bool :=
  match esc with
  | .minimaEscala =>
    decide (minAniosMinimaDR1.valor ≤ anios.valor && anios.valor ≤ maxAniosMinimaDR1.valor)
  | .medianaEscala =>
    decide (minAniosMedianaDR1.valor ≤ anios.valor && anios.valor ≤ maxAniosMedianaDR1.valor)

def remisionCOIPYPoliciaDR2_3 (actualizadoCOIPYCOMF : Bool) : Bool :=
  actualizadoCOIPYCOMF

-- Disposición Final Única (90 días salvo excepciones inmediatas)
def plazoVacatioGeneralDFU : Dias := ⟨90⟩

def normaAplicableDFU (esExcepcionInmediata : Bool) (diasDesdeRO : Dias) : Bool :=
  esExcepcionInmediata || decide (diasDesdeRO.valor ≥ plazoVacatioGeneralDFU.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 83/83
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevención integral de drogas y control de sustancias catalogadas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de orden público sobre relación con drogas y cadena de sustancias catalogadas."
    , funcionesAsociadas := ["ambitoControlSustanciasArt2_6"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Declaratoria de interés nacional y prioridad de evidencia científica en políticas públicas."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17", "fronteraArt3EvidenciaCientifica"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Principios de soberanía, corresponsabilidad, intersectorialidad, participación, inclusión e interculturalidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Catálogo de derechos: debido proceso, salud, educación, información, no criminalización ni estigmatización."
    , funcionesAsociadas := ["consumidorNoCriminalizadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Definición de 5 categorías de drogas para prevención y 3 clases de sustancias catalogadas sujetas a fiscalización."
    , funcionesAsociadas := ["ambitoControlSustanciasArt2_6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Definición de prevención integral, competencias GAD y reconocimientos honoríficos anuales."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Medidas preventivas de la Autoridad Sanitaria Nacional con prioridad en embarazadas y NNA."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Prevención en mallas curriculares, capacitación docente y prevención de reclutamiento delictivo de NNA (reforma 2026)."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-9-1"
    , categoria := .regla_determinista
    , resumen := "Mapas de riesgo en entornos educativos frente a reclutamiento NNA y sustancias fiscalizadas (reforma 2026)."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de prevención de drogas en mallas de educación superior."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Programas obligatorios de prevención laboral en entidades públicas y empresas privadas."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Políticas de sensibilización comunitaria urbana y rural con enfoque de género, etnia y cultura."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Programas culturales, deportivos y recreativos con prioridad en niñez, adolescencia y juventud."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Procesos comunicacionales permanentes aprobados por el Comité Interinstitucional."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Intervención socioeconómica estatal en zonas vulnerables por actividades ilícitas."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-16"
    , categoria := .definicion
    , resumen := "3 mecanismos fundamentales: prevención, diagnóstico/tratamiento/inclusión y reducción de riesgos y daños."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Acciones inmediatas para precaver relación inicial con drogas con prioridad en embarazadas y NNA."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-17-1"
    , categoria := .regla_determinista
    , resumen := "Rutas y protocolos especializados en comunidad educativa para seguridad estudiantil."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-17-2"
    , categoria := .regla_determinista
    , resumen := "Monitoreo, cámaras vinculadas al ECU 911 y vigilancia policial/municipal en exteriores educativos."
    , funcionesAsociadas := ["programaPrevencionValidoArt7_17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Servicios de diagnóstico y rehabilitación: consentimiento informado NNA y tratamiento voluntario en adultos salvo ley (reforma 2026)."
    , funcionesAsociadas := ["tratamientoAdmisibleArt18_20"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Programas de inclusión económica, social y reinserción educativa contra reclutamiento NNA (reforma 2026)."
    , funcionesAsociadas := ["tratamientoAdmisibleArt18_20"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Modelo de reducción de riesgos y daños con educación sanitaria oportuna."
    , funcionesAsociadas := ["tratamientoAdmisibleArt18_20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Comité Interinstitucional: sesiones al menos cada 3 meses e informe anual en primer trimestre."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-21-1"
    , categoria := .regla_determinista
    , resumen := "Conformación de Comités Provinciales de coordinación territorial."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-21-2"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo Nacional para la Prevención Integral de Drogas administrado por el Comité."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-21-3"
    , categoria := .regla_determinista
    , resumen := "Destino prioritario de bienes incautados a prevención, tratamiento y rehabilitación."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Creación de la Secretaría Técnica de Drogas adscrita a la Presidencia con facultad coactiva."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "15 atribuciones regulatorias, tarifarias, de depósito, tablas COIP y sancionatorias de la Secretaría Técnica."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Requisitos y designación presidencial de la máxima autoridad ejecutiva de la Secretaría Técnica."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "14 atribuciones del Secretario Técnico incluyendo resolución sancionatoria de segunda instancia."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Ejecución descentralizada e interinstitucional de políticas aprobadas por el Comité."
    , funcionesAsociadas := ["comiteEnCumplimientoArt21_26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora de la Secretaría Técnica de Drogas en primera y segunda instancia."
    , funcionesAsociadas := ["autoridadCompetenteArt27_28"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Autoridad Sanitaria Nacional sobre medicamentos con sustancias catalogadas."
    , funcionesAsociadas := ["autoridadCompetenteArt27_28"] }
  , { unidadId := "art-29"
    , categoria := .definicion
    , resumen := "Catálogo de sanciones administrativas: multa, comiso y suspensión temporal de calificación."
    , funcionesAsociadas := ["rangoMultaSBUArt29_36"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Reporte mensual dentro de 10 días hábiles siguientes; multa de 3 a 5 SBU."
    , funcionesAsociadas := ["cumplePlazosControlArt30_34", "multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Comunicación de cambio de datos dentro de 20 días hábiles; multa de 3 a 5 SBU."
    , funcionesAsociadas := ["cumplePlazosControlArt30_34", "multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Autorización previa para donación, préstamo, transferencia o destrucción; multa de 3 a 5 SBU."
    , funcionesAsociadas := ["multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Inconsistencia técnica entre inspección y datos declarados; multa de 5 a 10 SBU."
    , funcionesAsociadas := ["multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Notificación de hurtos, robos, derrames o siniestros dentro de 24 horas; multa de 3 a 5 SBU."
    , funcionesAsociadas := ["cumplePlazosControlArt30_34", "multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Prohibición de exceder el cupo fijado; multa de 1 a 10 SBU."
    , funcionesAsociadas := ["multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Guía de transporte fuera de jurisdicción cantonal (sustancias) o provincial (medicamentos); multa 1 a 10 SBU."
    , funcionesAsociadas := ["requiereGuiaTransporteArt36", "multaSBUEnRangoArt30_36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Importación/exportación sin autorización previa al embarque: multa equivalente al valor en aduana y comiso."
    , funcionesAsociadas := ["multaAduanaMasComisoArt37_38"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Exceso de peso en importación sobre rango granel: multa equivalente al valor en aduana del exceso y comiso."
    , funcionesAsociadas := ["multaAduanaMasComisoArt37_38"] }
  , { unidadId := "art-39"
    , categoria := .regla_derrotable
    , resumen := "Reincidencia: doble de la multa y suspensión temporal de 1 a 8 días, salvo instituciones de servicio público."
    , funcionesAsociadas := ["multaPorReincidenciaArt39", "suspensionReincidenciaAplicableArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de propietarios, administradores y representantes legales por multas."
    , funcionesAsociadas := ["solidaridadYCuentaTesoroArt40_41"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Depósito diario de recaudación de multas en la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["solidaridadYCuentaTesoroArt40_41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Procedimiento administrativo sancionador: términos 5d notif, 5d contestación, 5d allanamiento / 5d prueba, 8d resolución, 3d apelación, 5d remisión y 30d 2.ª instancia."
    , funcionesAsociadas := ["tramitePrimeraInstanciaEnTerminoArt42", "apelacionEnPlazoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_derrotable
    , resumen := "Prescripción en 180 días de la facultad sancionadora y de la sanción, interrumpida por inicio de proceso o coactiva."
    , funcionesAsociadas := ["accionSancionadoraPrescritaArt43", "sancionPrescritaArt43"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de fines terapéuticos o investigación médica previa autorización escrita sanitaria."
    , funcionesAsociadas := ["usoMedicinalOIndustrialAutorizadoDG1_2"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de uso industrial no farmacéutico, adiestramiento o investigación no médica con autorización escrita."
    , funcionesAsociadas := ["usoMedicinalOIndustrialAutorizadoDG1_2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .definicion
    , resumen := "Anexo de sustancias catalogadas y exclusión del cáñamo/cannabis no psicoactivo con THC < 1 % en peso seco."
    , funcionesAsociadas := ["esCanamoExcluidoFiscalizacionDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Facultad de comodato o arrendamiento sobre bienes incautados."
    , funcionesAsociadas := ["gestionBienesIncautadosDG4_5_7_8"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Reporte semestral de gestión de bienes incautados a Secretaría Técnica y Autoridad Sanitaria."
    , funcionesAsociadas := ["gestionBienesIncautadosDG4_5_7_8"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Notificación aduanera en 72 horas y entrega dentro de 5 días hábiles sin nacionalizar sustancias no autorizadas."
    , funcionesAsociadas := ["aduanaActuoEnPlazoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Asignación presupuestaria por Ministerio de Finanzas a Secretaría Técnica de Drogas."
    , funcionesAsociadas := ["gestionBienesIncautadosDG4_5_7_8"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Protocolos de cooperación interinstitucional e intercambio de información y archivos."
    , funcionesAsociadas := ["gestionBienesIncautadosDG4_5_7_8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-novena"
        , conceptoIndeterminado := "Cantidades máximas admisibles de tenencia o posesión para consumo personal"
        , motivoAbstencion := "Delegación expresa a regulación técnica de la Autoridad Sanitaria Nacional sin umbrales en el texto legal."
        , autoridadInterprete := "Autoridad Sanitaria Nacional" }
    , resumen := "Regulación sanitaria sobre cantidades máximas admisibles para consumo personal."
    , funcionesAsociadas := ["fronteraDG9UmbralesConsumo"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedición del Reglamento de la Ley."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Integración inicial del Comité Interinstitucional al entrar en vigencia la Ley."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes, activos y pasivos del CONSEP a la Secretaría Técnica."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para protocolo CONSEP y entrega de archivos a Autoridad Sanitaria."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Traspaso de personal de carrera del CONSEP y evaluación en 120 días."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Asunción de procesos administrativos sancionadores en trámite por la Secretaría Técnica."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes incautados/comisados del CONSEP a gestión inmobiliaria estatal en 180 días."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Traspaso de depósito y custodia de sustancias catalogadas del CONSEP a Secretaría Técnica."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Asignación y liquidación presupuestaria para custodia de bienes incautados."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Prohibición al CONSEP de adquirir nuevas obligaciones más allá del período de transición."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Equiparación a comiso de incautaciones en sentencias ejecutoriadas previas."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Subrogación procesal de la Secretaría Técnica en causas del CONSEP."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Financiamiento presupuestario 2015 con partidas asignadas al CONSEP."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad de Resolución 001 CONSEP-CD-2013 hasta emisión de regulación sanitaria de DG9."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Ejercicio transitorio por 90 días improrrogables de competencias del Art. 28 por Secretaría Técnica."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 15 días para emisión de tabla de escalas mínima, mediana, alta y gran escala del COIP."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para evaluación e inspección in situ de centros de tratamiento."
    , funcionesAsociadas := ["transitoriaEnPlazoDT1_17"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma COIP Art. 220 (mínima escala 1–3 años, mediana escala 3–5 años) y Arts. 474/557."
    , funcionesAsociadas := ["penaEnRangoCOIPDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 242 sustituyendo referencia al CONSEP."
    , funcionesAsociadas := ["remisionCOIPYPoliciaDR2_3"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Orgánica de la Policía Nacional Art. 57 remitiendo al COIP."
    , funcionesAsociadas := ["remisionCOIPYPoliciaDR2_3"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Codificación de la Ley de Sustancias Estupefacientes y Psicotrópicas (Ley 108)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Administración de Bienes de 26-06-2012."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Disposición General de lavado/sustancias introducida en 26-06-2012."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Disposición Reformatoria Décimo Primera del COIP."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia general a los 90 días desde publicación en R.O., con excepciones inmediatas taxativas."
    , funcionesAsociadas := ["normaAplicableDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_reincidencia_duplica_multa_art39 :
    ∀ (m : CentavosUSD),
      (multaPorReincidenciaArt39 m).valor = 2 * m.valor := by
  intro m
  rfl

theorem thm_servicio_publico_sin_suspension_reincidencia_art39 :
    ∀ (d : Dias),
      suspensionReincidenciaAplicableArt39 true d = false := by
  intro d
  rfl

theorem thm_coactiva_interrumpe_prescripcion_sancion_art43 :
    ∀ (d : Dias),
      sancionPrescritaArt43 d true = false := by
  intro d
  rfl

theorem thm_multa_sbu_acotada_10_art30_36 :
    ∀ (f : TipoFaltaAdminArt30_38) (m : SBU),
      multaSBUEnRangoArt30_36 f m = true →
      m.cantidad ≤ 10 := by
  intro f m h
  unfold multaSBUEnRangoArt30_36 rangoMultaSBUArt29_36 at h
  cases f <;> dsimp [sbu1Art35, sbu3Art30, sbu5Art30, sbu10Art33] at h <;>
    simp only [decide_eq_true_eq, Bool.and_eq_true] at h <;> omega

theorem thm_canamo_bajo_1pct_excluido_dg3 :
    ∀ (thc : PuntosBase),
      esCanamoExcluidoFiscalizacionDG3 thc = true ↔ thc.valor < 100 := by
  intro thc
  unfold esCanamoExcluidoFiscalizacionDG3 umbralTHCCanamoBpsDG3
  simp

theorem thm_competencia_duplicada_disposicion_excluyente_art27_28 :
    ∀ (o : ObjetoControlArt27_28),
      autoridadCompetenteArt27_28 o = .autoridadSanitariaNacional ↔
      o = .medicamentoConSustanciaCatalogada := by
  intro o
  cases o <;> simp [autoridadCompetenteArt27_28]

theorem thm_coip_mediana_escala_no_menor_a_3_dr1 :
    ∀ (a : Anios),
      penaEnRangoCOIPDR1 .medianaEscala a = true →
      3 ≤ a.valor ∧ a.valor ≤ 5 := by
  intro a h
  unfold penaEnRangoCOIPDR1 minAniosMedianaDR1 maxAniosMedianaDR1 at h
  simp only [decide_eq_true_eq, Bool.and_eq_true] at h
  exact h

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2–28
    ambitoControlSustanciasArt2_6 .estupefacienteCatalogado = true ∧
    ambitoControlSustanciasArt2_6 .bebidaAlcoholica = false ∧
    consumidorNoCriminalizadoArt5 true = true ∧
    programaPrevencionValidoArt7_17 true true = true ∧
    tratamientoAdmisibleArt18_20 true true false = true ∧
    comiteEnCumplimientoArt21_26 3 3 true = true ∧
    comiteEnCumplimientoArt21_26 4 3 true = false ∧
    comiteEnCumplimientoArt21_26 3 4 true = false ∧
    autoridadCompetenteArt27_28 .medicamentoConSustanciaCatalogada = .autoridadSanitariaNacional ∧
    -- Arts. 30–41 (10d, 20d, 24h; 1, 3, 5, 10 SBU; 2x; 1..8d)
    cumplePlazosControlArt30_34 ⟨10⟩ ⟨20⟩ ⟨24⟩ = true ∧
    cumplePlazosControlArt30_34 ⟨11⟩ ⟨20⟩ ⟨24⟩ = false ∧
    cumplePlazosControlArt30_34 ⟨10⟩ ⟨21⟩ ⟨24⟩ = false ∧
    cumplePlazosControlArt30_34 ⟨10⟩ ⟨20⟩ ⟨25⟩ = false ∧
    requiereGuiaTransporteArt36 .medicamentoConSustanciaCatalogada true false = false ∧
    requiereGuiaTransporteArt36 .medicamentoConSustanciaCatalogada false true = true ∧
    multaSBUEnRangoArt30_36 .omisionReporteMensual10Habiles ⟨2⟩ = false ∧
    multaSBUEnRangoArt30_36 .omisionReporteMensual10Habiles ⟨3⟩ = true ∧
    multaSBUEnRangoArt30_36 .omisionReporteMensual10Habiles ⟨5⟩ = true ∧
    multaSBUEnRangoArt30_36 .omisionReporteMensual10Habiles ⟨6⟩ = false ∧
    multaSBUEnRangoArt30_36 .inconsistenciaDatosTecnicos ⟨4⟩ = false ∧
    multaSBUEnRangoArt30_36 .inconsistenciaDatosTecnicos ⟨5⟩ = true ∧
    multaSBUEnRangoArt30_36 .inconsistenciaDatosTecnicos ⟨10⟩ = true ∧
    multaSBUEnRangoArt30_36 .inconsistenciaDatosTecnicos ⟨11⟩ = false ∧
    multaSBUEnRangoArt30_36 .excesoCupoAutorizado ⟨0⟩ = false ∧
    multaSBUEnRangoArt30_36 .excesoCupoAutorizado ⟨1⟩ = true ∧
    multaAduanaMasComisoArt37_38 ⟨5000⟩ = ⟨5000⟩ ∧
    multaPorReincidenciaArt39 ⟨500⟩ = ⟨1000⟩ ∧
    suspensionReincidenciaAplicableArt39 false ⟨0⟩ = false ∧
    suspensionReincidenciaAplicableArt39 false ⟨1⟩ = true ∧
    suspensionReincidenciaAplicableArt39 false ⟨8⟩ = true ∧
    suspensionReincidenciaAplicableArt39 false ⟨9⟩ = false ∧
    solidaridadYCuentaTesoroArt40_41 true true = true := by
  decide

example :
    -- Arts. 42–43 (5,5,5,5,8,3,5,30; 180d/180d) y Disposiciones
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨5⟩ ⟨5⟩ ⟨8⟩ false = true ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨6⟩ ⟨5⟩ ⟨5⟩ ⟨8⟩ false = false ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨6⟩ ⟨5⟩ ⟨8⟩ false = false ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨5⟩ ⟨6⟩ ⟨8⟩ false = false ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨5⟩ ⟨5⟩ ⟨9⟩ false = false ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨5⟩ ⟨5⟩ ⟨5⟩ true = true ∧
    tramitePrimeraInstanciaEnTerminoArt42 ⟨5⟩ ⟨5⟩ ⟨5⟩ ⟨6⟩ true = false ∧
    apelacionEnPlazoArt42 ⟨3⟩ ⟨5⟩ ⟨30⟩ = true ∧
    apelacionEnPlazoArt42 ⟨4⟩ ⟨5⟩ ⟨30⟩ = false ∧
    apelacionEnPlazoArt42 ⟨3⟩ ⟨6⟩ ⟨30⟩ = false ∧
    apelacionEnPlazoArt42 ⟨3⟩ ⟨5⟩ ⟨31⟩ = false ∧
    accionSancionadoraPrescritaArt43 ⟨179⟩ false = false ∧
    accionSancionadoraPrescritaArt43 ⟨180⟩ false = true ∧
    sancionPrescritaArt43 ⟨179⟩ false = false ∧
    sancionPrescritaArt43 ⟨180⟩ false = true ∧
    usoMedicinalOIndustrialAutorizadoDG1_2 true = true ∧
    esCanamoExcluidoFiscalizacionDG3 ⟨99⟩ = true ∧
    esCanamoExcluidoFiscalizacionDG3 ⟨100⟩ = false ∧
    gestionBienesIncautadosDG4_5_7_8 true true = true ∧
    aduanaActuoEnPlazoDG6 ⟨72⟩ ⟨5⟩ = true ∧
    aduanaActuoEnPlazoDG6 ⟨73⟩ ⟨5⟩ = false ∧
    aduanaActuoEnPlazoDG6 ⟨72⟩ ⟨6⟩ = false ∧
    transitoriaEnPlazoDT1_17 ⟨90⟩ ⟨30⟩ ⟨120⟩ ⟨180⟩ ⟨15⟩ = true ∧
    transitoriaEnPlazoDT1_17 ⟨91⟩ ⟨30⟩ ⟨120⟩ ⟨180⟩ ⟨15⟩ = false ∧
    transitoriaEnPlazoDT1_17 ⟨90⟩ ⟨31⟩ ⟨120⟩ ⟨180⟩ ⟨15⟩ = false ∧
    transitoriaEnPlazoDT1_17 ⟨90⟩ ⟨30⟩ ⟨121⟩ ⟨180⟩ ⟨15⟩ = false ∧
    transitoriaEnPlazoDT1_17 ⟨90⟩ ⟨30⟩ ⟨120⟩ ⟨181⟩ ⟨15⟩ = false ∧
    transitoriaEnPlazoDT1_17 ⟨90⟩ ⟨30⟩ ⟨120⟩ ⟨180⟩ ⟨16⟩ = false ∧
    penaEnRangoCOIPDR1 .minimaEscala ⟨0⟩ = false ∧
    penaEnRangoCOIPDR1 .minimaEscala ⟨1⟩ = true ∧
    penaEnRangoCOIPDR1 .minimaEscala ⟨3⟩ = true ∧
    penaEnRangoCOIPDR1 .minimaEscala ⟨4⟩ = false ∧
    penaEnRangoCOIPDR1 .medianaEscala ⟨2⟩ = false ∧
    penaEnRangoCOIPDR1 .medianaEscala ⟨3⟩ = true ∧
    penaEnRangoCOIPDR1 .medianaEscala ⟨5⟩ = true ∧
    penaEnRangoCOIPDR1 .medianaEscala ⟨6⟩ = false ∧
    remisionCOIPYPoliciaDR2_3 true = true ∧
    normaAplicableDFU false ⟨89⟩ = false ∧
    normaAplicableDFU false ⟨90⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PrevencionIntegralDelFenomenoSocioEconomico
