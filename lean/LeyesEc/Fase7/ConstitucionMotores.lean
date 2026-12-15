import LeyesEc.Jerarquia
import LeyesEc.Instituciones

/-!
# LeyesEc.Fase7.ConstitucionMotores — Motores ejecutables profundos de la Constitución (Títulos I–IX)

Formalización pura en Lean 4.36.0 (sin Mathlib, pruebas completas verificadas por el kernel sin axiomas personalizados) de las
reglas operativas, orgánicas, institucionales, competenciales, procedimentales, tributarias,
laborales, de garantías y de límites de poder de los Títulos I–IX y Disposiciones de la
Constitución de la República del Ecuador (2008, vigente).

Integrada directamente con `LeyesEc.Jerarquia` (Art. 425 CRE) y `LeyesEc.Instituciones` (Art. 225 CRE).
No altera en ningún byte el módulo congelado `LeyesEc.Ejecutable.A5.ConstitucionLofl`.
-/

namespace LeyesEc.Fase7.Constitucion

open LeyesEc
open LeyesEc.Jerarquia
open LeyesEc.Instituciones

-- ============================================================================
-- 0. Identificadores de motores y principios rectores
-- ============================================================================

/-- Identificador de cada motor profundo constitucional (Títulos I–IX + Disposiciones). -/
inductive MotorConstitucional where
  | titulo1_elementosEstadoYNacionalidad
  | titulo2_derechosGarantiasDebidoProceso
  | titulo3_garantiasConstitucionales
  | titulo4_participacionYFuncionesEstado
  | titulo5_organizacionTerritorialYCompetencias
  | titulo6_regimenDesarrolloFiscalTributarioLaboral
  | titulo7_buenVivirBiodiversidadYSistemas
  | titulo8_relacionesInternacionalesYTratados
  | titulo9_supremaciaCCYReformaConstitucional
  | disposicionesYRegimenTransicion
  deriving DecidableEq, Repr, BEq

/-- Principio rector constitucional puramente declarativo/programático, tipado explícitamente
    con vinculación `.vigente` y garantía de aplicación directa y pro-persona (Art. 11 nums. 3 y 5 CRE). -/
structure PrincipioRectorConstitucional where
  unidadId : String
  titulo : Nat
  esfera : String
  aplicacionDirectaArt11 : Bool := true
  proPersonaArt11Num5 : Bool := true
  noRegresividadArt11Num8 : Bool := true
  deriving DecidableEq, Repr, BEq

/-- Partición exhaustiva y excluyente de cada una de las 507 unidades de la Constitución. -/
inductive ClasificacionUnidadCRE where
  | motorProfundo (motor : MotorConstitucional) (reglaId : String)
  | principioRector (principio : PrincipioRectorConstitucional)
  deriving DecidableEq, Repr, BEq

/-- Catálogo cerrado de reglas ejecutables expuestas por los motores de Títulos I–IX. -/
def reglasMotoresRegistradas : List String := [
  "T1_FORMA_ESTADO_IDIOMAS_TERRITORIO",
  "T1_NACIONALIDAD_NACIMIENTO_NATURALIZACION",
  "T1_IGUALDAD_EXTRANJEROS",
  "T2_APLICACION_PRO_PERSONA_NO_REGRESIVIDAD",
  "T2_GRUPOS_ATENCION_PRIORITARIA",
  "T2_SUFRAGIO_OBLIGATORIO_FACULTATIVO",
  "T2_DEBIDO_PROCESO_Y_PRIVACION_LIBERTAD",
  "T2_DERECHOS_LIBERTAD_PROTECCION_NATURALEZA",
  "T3_GARANTIAS_NORMATIVAS_Y_POLITICAS",
  "T3_GARANTIAS_JURISDICCIONALES",
  "T4_PARTICIPACION_Y_REVOCATORIA",
  "T4_FUNCION_LEGISLATIVA_Y_RESERVA_LEY",
  "T4_FUNCION_EJECUTIVA_EXCEPCION_MUERTE_CRUZADA",
  "T4_FUNCION_JUDICIAL_Y_JUSTICIA_INDIGENA",
  "T4_TRANSPARENCIA_CONTROL_Y_ELECTORAL",
  "T4_ADMINISTRACION_PUBLICA_ART225_237",
  "T5_AUTONOMIA_Y_ORGANIZACION_TERRITORIAL",
  "T5_COMPETENCIAS_EXCLUSIVAS_Y_ASIGNACIONES_GADS",
  "T6_REGLA_FISCAL_PRESUPUESTO_Y_DEUDA",
  "T6_REGIMEN_TRIBUTARIO_Y_FINANCIERO",
  "T6_SECTORES_ESTRATEGICOS_EMPRESAS_PUBLICAS",
  "T6_TRABAJO_PROPIEDAD_Y_PROHIBICION_CONFISCACION",
  "T7_SISTEMAS_EDUCACION_SALUD_SEGURIDAD_SOCIAL",
  "T7_BIODIVERSIDAD_AREAS_PROTEGIDAS_ART407",
  "T8_RATIFICACION_TRATADOS_Y_ARBITRAJE",
  "T9_SUPREMACIA_Y_CORTE_CONSTITUCIONAL",
  "T9_REFORMA_ENMIENDA_Y_CONSTITUYENTE",
  "DT_TRANSITORIAS_GENERALES_DEROGATORIA_FINAL"
]

-- ============================================================================
-- 1. Motor Título I: Elementos Constitutivos y Nacionalidad (Arts. 1–9 CRE)
-- ============================================================================

/-- Causales de nacionalidad ecuatoriana por nacimiento (Art. 7) o naturalización (Art. 8). -/
structure PerfilNacionalidad where
  nacidoEnEcuador : Bool
  padresEcuatorianosExteriorHasta3erGrado : Bool
  comunidadPuebloNacionalidadFronteriza : Bool
  cartaNaturalizacion : Bool
  menorExteriorPadreMadreNaturalizado : Bool
  matrimonioOUnionHechoConEcuatoriano : Bool
  adoptadoPorEcuatoriano : Bool
  serviciosRelevantesAsamblea : Bool
  deriving DecidableEq, Repr, BEq

inductive EstatusNacionalidad where
  | ecuatorianoPorNacimiento
  | ecuatorianoPorNaturalizacion
  | extranjeroConIgualesDerechosArt9
  deriving DecidableEq, Repr, BEq

/-- Evalúa la nacionalidad constitucional conforme Arts. 6–9 CRE (incl. Art. 8 num. 3). -/
def evaluarNacionalidadCRE (p : PerfilNacionalidad) : EstatusNacionalidad :=
  if p.nacidoEnEcuador || p.padresEcuatorianosExteriorHasta3erGrado || p.comunidadPuebloNacionalidadFronteriza then
    .ecuatorianoPorNacimiento
  else if p.cartaNaturalizacion || p.menorExteriorPadreMadreNaturalizado || p.matrimonioOUnionHechoConEcuatoriano || p.adoptadoPorEcuatoriano || p.serviciosRelevantesAsamblea then
    .ecuatorianoPorNaturalizacion
  else
    .extranjeroConIgualesDerechosArt9

/-- Art. 5 CRE: Ecuador es territorio de paz; prohíbe el establecimiento de bases militares extranjeras
    o instalaciones extranjeras con propósitos militares y ceder bases nacionales a fuerzas extranjeras. -/
def territorioPazArt5Valido (estableceBaseExtranjera cedeBaseNacional : Bool) : Bool :=
  !estableceBaseExtranjera && !cedeBaseNacional

-- ============================================================================
-- 2. Motor Título II: Derechos, Sufragio y Debido Proceso (Arts. 10–83 CRE)
-- ============================================================================

/-- Art. 11 num. 8 CRE: prohibición de regresividad en el contenido de derechos. -/
def cumpleNoRegresividadArt11 (nivelProteccionAnterior nivelProteccionNuevo : Nat) : Bool :=
  Nat.ble nivelProteccionAnterior nivelProteccionNuevo

/-- Art. 37 y Art. 36 CRE: adulto mayor desde los 65 años (exoneraciones tributarias y tarifarias). -/
def esAdultoMayorArt36 (edad : Nat) : Bool :=
  Nat.ble 65 edad

/-- Régimen de sufragio conforme Art. 62 CRE. -/
inductive TipoSufragioArt62 where
  | noHabilitadoPorEdad
  | facultativo
  | obligatorio
  deriving DecidableEq, Repr, BEq

/-- Evalúa obligatoriedad o carácter facultativo del voto según Art. 62 CRE:
    - Obligatorio: 18 ≤ edad ≤ 65 (sin causal facultativa).
    - Facultativo: 16 ≤ edad < 18, edad > 65, residentes en exterior, FFAA/PN en servicio activo,
      personas con discapacidad, analfabetos, personas privadas de libertad sin sentencia condenatoria. -/
def evaluarSufragioArt62 (edad : Nat) (enExterior ffaaOPolicia conDiscapacidad analfabeto pplSinCondena : Bool) : TipoSufragioArt62 :=
  if Nat.blt edad 16 then
    .noHabilitadoPorEdad
  else if Nat.blt edad 18 || Nat.blt 65 edad || enExterior || ffaaOPolicia || conDiscapacidad || analfabeto || pplSinCondena then
    .facultativo
  else
    .obligatorio

/-- Art. 77 nums. 1 y 9 CRE: límites temporales estrictos de detención flagrante (24 horas)
    y caducidad de prisión preventiva (6 meses prisión / 12 meses reclusión). -/
def cumplePlazoDetencionFlagranteArt77 (horasDetenido : Nat) : Bool :=
  Nat.ble horasDetenido 24

def caducaPrisionPreventivaArt77 (mesesTranscurridos : Nat) (esDelitoReclusion : Bool) : Bool :=
  let topeMeses := if esDelitoReclusion then 12 else 6
  Nat.blt topeMeses mesesTranscurridos

/-- Art. 76 num. 7 lit. l y Art. 77 num. 14 CRE: motivación obligatoria y prohibición de
    reformatio in peius cuando impugna únicamente el sancionado/procesado. -/
def cumpleGarantiasResolucionArt76_77 (tieneMotivacionJuridicaFactica esUnicoRecurrente empeoraSituacion : Bool) : Bool :=
  tieneMotivacionJuridicaFactica && !(esUnicoRecurrente && empeoraSituacion)

-- ============================================================================
-- 3. Motor Título III: Garantías Constitucionales (Arts. 84–94 CRE)
-- ============================================================================

inductive TipoGarantiaJurisdiccional where
  | accionProteccion              -- Art. 88
  | habeasCorpus                  -- Art. 89 (audiencia ≤ 24h)
  | accesoInformacionPublica      -- Art. 91
  | habeasData                    -- Art. 92
  | accionPorIncumplimiento       -- Art. 93 (competencia CC)
  | accionExtraordinariaProteccion -- Art. 94 (competencia CC)
  deriving DecidableEq, Repr, BEq

/-- Determina si la garantía jurisdiccional corresponde directamente a la Corte Constitucional
    (Arts. 93 y 94) y valida el plazo constitucional de 24 horas en Hábeas Corpus (Art. 89). -/
def competenciaDirectaCCGarantia : TipoGarantiaJurisdiccional → Bool
  | .accionPorIncumplimiento => true
  | .accionExtraordinariaProteccion => true
  | _ => false

def cumplePlazoHabeasCorpusArt89 (horasHastaAudiencia : Nat) : Bool :=
  Nat.ble horasHastaAudiencia 24

-- ============================================================================
-- 4. Motor Título IV: Participación, 5 Funciones y Administración Pública (Arts. 95–237 CRE)
-- ============================================================================

/-- Art. 105 CRE: requisitos temporales y de respaldo para revocatoria del mandato. -/
def revocatoriaMandatoProcedeArt105 (esPresidente : Bool) (anioPeriodo : Nat) (duracionPeriodo : Nat)
    (porcentajeFirmas : Nat) (yaSeEjercioUnaVez : Bool) : Bool :=
  !yaSeEjercioUnaVez &&
  Nat.ble 2 anioPeriodo &&
  Nat.blt anioPeriodo duracionPeriodo &&
  let minimo := if esPresidente then 15 else 10
  Nat.ble minimo porcentajeFirmas

/-- Art. 142 CRE: requisitos para ser Presidenta o Presidente de la República. -/
def habilitadoPresidenciaArt142 (nac : EstatusNacionalidad) (edad : Nat) (enGoceDerechosPoliticos : Bool) : Bool :=
  nac == .ecuatorianoPorNacimiento && Nat.ble 35 edad && enGoceDerechosPoliticos

/-- Art. 130 y Art. 148 CRE: muerte cruzada (destitución presidencial por Asamblea o disolución
    de la Asamblea por Presidencia): únicamente dentro de los 3 primeros años del período y
    por una sola vez; el CNE convoca a elecciones en máximo 7 días. -/
def muerteCruzadaValidaArt130_148 (anioPeriodo : Nat) (yaEjercida : Bool) (diasConvocatoriaCNE : Nat) : Bool :=
  !yaEjercida && Nat.ble 1 anioPeriodo && Nat.ble anioPeriodo 3 && Nat.ble diasConvocatoriaCNE 7

/-- Art. 140 CRE: proyecto calificado de urgencia en materia económica (máx 30 días de trámite,
    no más de 1 simultáneo salvo estado de excepción). -/
def tramiteUrgenciaEconomicaValidoArt140 (diasTramite proyectosSimultaneos : Nat) (enEstadoExcepcion : Bool) : Bool :=
  Nat.ble diasTramite 30 && (enEstadoExcepcion || Nat.ble proyectosSimultaneos 1)

/-- Art. 166 CRE: límites del Estado de Excepción: máx 60 días iniciales, renovación única máx 30 días,
    notificación a Asamblea Nacional y Corte Constitucional dentro de 48 horas. -/
def estadoExcepcionValidoArt166 (diasIniciales diasRenovacion horasNotificacion : Nat) (tieneDictamenCC : Bool) : Bool :=
  Nat.ble 1 diasIniciales &&
  Nat.ble diasIniciales 60 &&
  Nat.ble diasRenovacion 30 &&
  Nat.ble horasNotificacion 48 &&
  tieneDictamenCC

/-- Art. 226 CRE: principio de legalidad administrativa — toda institución pública ejerce únicamente
    las competencias y facultades atribuidas en la Constitución y la ley. -/
def actoAdministrativoValidoArt226 (inst : Institucion) (tc : TipoCuerpoNormativo)
    (m : MateriaCompetencial) (r : MateriaReservaLey) : Bool :=
  emisionInstitucionalValida inst tc m r true

-- ============================================================================
-- 5. Motor Título V: Organización Territorial y GADs (Arts. 238–274 CRE)
-- ============================================================================

/-- Art. 271 CRE: asignaciones presupuestarias mínimas obligatorias del Presupuesto General
    del Estado a los GADs: al menos 15 % de ingresos permanentes y al menos 5 % de ingresos
    no permanentes correspondientes al gobierno central. -/
def cumpleAsignacionesMinimasGADArt271 (pctIngresosPermanentes pctIngresosNoPermanentes : Nat) : Bool :=
  Nat.ble 15 pctIngresosPermanentes && Nat.ble 5 pctIngresosNoPermanentes

-- ============================================================================
-- 6. Motor Título VI: Regla Fiscal, Presupuesto, Tributos y Trabajo (Arts. 275–339 CRE)
-- ============================================================================

/-- Art. 286 CRE: regla fiscal de sostenibilidad — los egresos permanentes se financiarán única
    y exclusivamente con ingresos permanentes (salvo excepción constitucional de salud, educación
    y justicia en casos excepcionales debidamente calificados). -/
def cumpleReglaFiscalArt286 (ingresosPermanentes egresosPermanentes : Nat) (excepcionSaludEducacionJusticia : Bool) : Bool :=
  excepcionSaludEducacionJusticia || Nat.ble egresosPermanentes ingresosPermanentes

/-- Art. 290 num. 3 CRE: con endeudamiento público se financiarán exclusivamente programas y
    proyectos de inversión para infraestructura o capacidad financiera de pago; prohibido para gasto corriente. -/
def cumpleLimiteDeudaPublicaArt290 (financiaGastoCorriente : Bool) : Bool :=
  !financiaGastoCorriente

/-- Art. 295 CRE: la Función Ejecutiva presenta la proforma presupuestaria durante los primeros
    90 días de su gestión (primer año) y, en los años siguientes, al menos 60 días antes del
    inicio del año fiscal respectivo; la Asamblea la aprueba u observa en 30 días. -/
def cumplePlazosProformaArt295 (esPrimerAnioGestion : Bool) (diasPresentacion diasResolucionAsamblea : Nat) : Bool :=
  let plazoEjecutivoOk :=
    if esPrimerAnioGestion then Nat.ble diasPresentacion 90 else Nat.ble 60 diasPresentacion
  plazoEjecutivoOk && Nat.ble diasResolucionAsamblea 30

/-- Art. 323 CRE: prohibición absoluta de toda forma de confiscación; la expropiación exige
    causa de utilidad pública/interés social y justa valoración, indemnización y pago previo. -/
def expropiacionValidaArt323 (esConfiscacion utilidadPublica justaIndemnizacionYPago : Bool) : Bool :=
  !esConfiscacion && utilidadPublica && justaIndemnizacionYPago

/-- Art. 327 CRE: prohibición de toda forma de precarización laboral (intermediación laboral y
    tercerización en actividades propias y habituales de la empresa, contratación por horas). -/
def relacionLaboralValidaArt327 (tercerizacionActividadHabitual contratacionPorHoras : Bool) : Bool :=
  !tercerizacionActividadHabitual && !contratacionPorHoras

-- ============================================================================
-- 7. Motor Título VII: Buen Vivir, Sistemas y Biodiversidad (Arts. 340–415 CRE)
-- ============================================================================

/-- Disposiciones Transitorias 18ª y 22ª + Arts. 348 y 366 CRE: pisos presupuestarios del PIB
    (expresados en décimas de punto porcentual: 60 = 6.0 % educación, 40 = 4.0 % salud). -/
def cumplePisoPresupuestarioEducacionSalud (decimasPibEducacion decimasPibSalud : Nat) : Bool :=
  Nat.ble 60 decimasPibEducacion && Nat.ble 40 decimasPibSalud

/-- Art. 407 CRE (inc. 1 e inc. 2 vigente tras reforma 2018):
    - Inc. 2: prohibición absoluta (sin excepción) de minería metálica en áreas protegidas,
      centros urbanos y zonas intangibles.
    - Inc. 1: prohibición de otra actividad extractiva de recursos no renovables en áreas
      protegidas y zonas intangibles, salvo petición fundamentada de la Presidencia y previa
      declaratoria de interés nacional por la Asamblea Nacional. -/
def actividadExtractivaAreaProtegidaValidaArt407 (enAreaProtegidaOIntangible : Bool)
    (esMineriaMetalicaEnAreaOCentroUrbano peticionPresidencia declaratoriaInteresNacionalAsamblea : Bool) : Bool :=
  if esMineriaMetalicaEnAreaOCentroUrbano then
    false
  else
    !enAreaProtegidaOIntangible || (peticionPresidencia && declaratoriaInteresNacionalAsamblea)

-- ============================================================================
-- 8. Motor Título VIII: Relaciones Internacionales y Tratados (Arts. 416–423 CRE)
-- ============================================================================

/-- Art. 419 CRE (8 causales taxativas) + Art. 438 num. 1 CRE (dictamen previo vinculante CC). -/
def ratificacionTratadoValidaArt419_438 (entraEnCausalArt419 aprobacionAsamblea dictamenPrevioCC : Bool) : Bool :=
  dictamenPrevioCC && (!entraEnCausalArt419 || aprobacionAsamblea)

/-- Art. 422 CRE: prohibición de celebrar tratados o instrumentos internacionales en los que el
    Estado ecuatoriano ceda jurisdicción soberana a instancias de arbitraje internacional en
    controversias contractuales o de índole comercial (salvo arbitraje regional latinoamericano). -/
def clausulaArbitrajeInternacionalValidaArt422 (cedeJurisdiccionSoberanaComercial esArbitrajeRegionalLatinoamericano : Bool) : Bool :=
  !cedeJurisdiccionSoberanaComercial || esArbitrajeRegionalLatinoamericano

-- ============================================================================
-- 9. Motor Título IX: Supremacía, Corte Constitucional y Reforma (Arts. 424–444 CRE)
-- ============================================================================

/-- Art. 432 CRE: composición orgánica de la Corte Constitucional: 9 miembros, período 9 años,
    renovación por tercios (3 miembros) cada 3 años, sin reelección inmediata. -/
def composicionCCValidaArt432 (miembros periodoAnios renovacionCadaAnios miembrosRenovados : Nat)
    (reeleccionInmediata : Bool) : Bool :=
  miembros == 9 && periodoAnios == 9 && renovacionCadaAnios == 3 &&
  miembrosRenovados == 3 && !reeleccionInmediata

/-- Vías de reforma constitucional (Arts. 441–444 CRE) con calificación obligatoria CC (Art. 443). -/
inductive ViaReformaConstitucional where
  | enmiendaArt441
  | reformaParcialArt442
  | asambleaConstituyenteArt444
  deriving DecidableEq, Repr, BEq

/-- Verifica si la vía de reforma constitucional elegida respeta los límites materiales
    de los Arts. 441, 442, 443 y 444 CRE. -/
def reformaConstitucionalValidaArt441_444 (via : ViaReformaConstitucional)
    (alteraEstructuraFundamental restringeDerechos modificaProcedimientoReforma : Bool)
    (calificacionPreviaCC convocatoriaConsultaPopular : Bool) : Bool :=
  calificacionPreviaCC &&
  match via with
  | .enmiendaArt441 =>
    !alteraEstructuraFundamental && !restringeDerechos && !modificaProcedimientoReforma
  | .reformaParcialArt442 =>
    !restringeDerechos && !modificaProcedimientoReforma && convocatoriaConsultaPopular
  | .asambleaConstituyenteArt444 =>
    convocatoriaConsultaPopular

-- ============================================================================
-- 10. Teoremas de corrección y frontera de todos los motores constitucionales
-- ============================================================================

theorem cre_reglas_motores_registradas_unicas :
    todosUnicos reglasMotoresRegistradas = true ∧ reglasMotoresRegistradas.length = 28 := by
  decide +kernel

theorem cre_t1_nacionalidad_y_territorio_paz :
    evaluarNacionalidadCRE ⟨true, false, false, false, false, false, false, false⟩ = .ecuatorianoPorNacimiento ∧
    evaluarNacionalidadCRE ⟨false, false, false, true, false, false, false, false⟩ = .ecuatorianoPorNaturalizacion ∧
    evaluarNacionalidadCRE ⟨false, false, false, false, true, false, false, false⟩ = .ecuatorianoPorNaturalizacion ∧
    evaluarNacionalidadCRE ⟨false, false, false, false, false, false, false, false⟩ = .extranjeroConIgualesDerechosArt9 ∧
    territorioPazArt5Valido false false = true ∧
    territorioPazArt5Valido true false = false := by
  decide +kernel

theorem cre_t2_derechos_sufragio_y_debido_proceso :
    cumpleNoRegresividadArt11 5 6 = true ∧
    cumpleNoRegresividadArt11 5 4 = false ∧
    esAdultoMayorArt36 65 = true ∧
    esAdultoMayorArt36 64 = false ∧
    evaluarSufragioArt62 15 false false false false false = .noHabilitadoPorEdad ∧
    evaluarSufragioArt62 16 false false false false false = .facultativo ∧
    evaluarSufragioArt62 18 false false false false false = .obligatorio ∧
    evaluarSufragioArt62 66 false false false false false = .facultativo ∧
    cumplePlazoDetencionFlagranteArt77 24 = true ∧
    cumplePlazoDetencionFlagranteArt77 25 = false ∧
    caducaPrisionPreventivaArt77 6 false = false ∧
    caducaPrisionPreventivaArt77 7 false = true ∧
    caducaPrisionPreventivaArt77 12 true = false ∧
    caducaPrisionPreventivaArt77 13 true = true ∧
    cumpleGarantiasResolucionArt76_77 true true true = false ∧
    cumpleGarantiasResolucionArt76_77 true true false = true := by
  decide +kernel

theorem cre_t3_garantias_jurisdiccionales :
    competenciaDirectaCCGarantia .accionExtraordinariaProteccion = true ∧
    competenciaDirectaCCGarantia .accionPorIncumplimiento = true ∧
    competenciaDirectaCCGarantia .accionProteccion = false ∧
    cumplePlazoHabeasCorpusArt89 24 = true ∧
    cumplePlazoHabeasCorpusArt89 25 = false := by
  decide +kernel

theorem cre_t4_participacion_funciones_y_excepcion :
    revocatoriaMandatoProcedeArt105 true 2 4 15 false = true ∧
    revocatoriaMandatoProcedeArt105 true 2 4 14 false = false ∧
    revocatoriaMandatoProcedeArt105 false 1 4 10 false = false ∧
    habilitadoPresidenciaArt142 .ecuatorianoPorNacimiento 35 true = true ∧
    habilitadoPresidenciaArt142 .ecuatorianoPorNaturalizacion 40 true = false ∧
    habilitadoPresidenciaArt142 .ecuatorianoPorNacimiento 34 true = false ∧
    muerteCruzadaValidaArt130_148 3 false 7 = true ∧
    muerteCruzadaValidaArt130_148 4 false 7 = false ∧
    tramiteUrgenciaEconomicaValidoArt140 30 1 false = true ∧
    tramiteUrgenciaEconomicaValidoArt140 31 1 false = false ∧
    estadoExcepcionValidoArt166 60 30 48 true = true ∧
    estadoExcepcionValidoArt166 61 30 48 true = false ∧
    estadoExcepcionValidoArt166 60 31 48 true = false := by
  decide +kernel

theorem cre_t4_legalidad_administrativa_art226_integrada :
    (match buscarInstitucion "ep-petroecuador" with
      | some ep => !actoAdministrativoValidoArt226 ep .decretoEjecutivo .sectoresEstrategicos .ninguna
      | none => false) = true := by
  decide +kernel

theorem cre_t5_asignaciones_gads_art271 :
    cumpleAsignacionesMinimasGADArt271 15 5 = true ∧
    cumpleAsignacionesMinimasGADArt271 14 5 = false ∧
    cumpleAsignacionesMinimasGADArt271 15 4 = false := by
  decide +kernel

theorem cre_t6_regla_fiscal_deuda_expropiacion_trabajo :
    cumpleReglaFiscalArt286 100 100 false = true ∧
    cumpleReglaFiscalArt286 100 101 false = false ∧
    cumpleReglaFiscalArt286 100 101 true = true ∧
    cumpleLimiteDeudaPublicaArt290 false = true ∧
    cumpleLimiteDeudaPublicaArt290 true = false ∧
    cumplePlazosProformaArt295 true 90 30 = true ∧
    cumplePlazosProformaArt295 true 91 30 = false ∧
    cumplePlazosProformaArt295 false 60 30 = true ∧
    cumplePlazosProformaArt295 false 59 30 = false ∧
    expropiacionValidaArt323 false true true = true ∧
    expropiacionValidaArt323 true true true = false ∧
    relacionLaboralValidaArt327 false false = true ∧
    relacionLaboralValidaArt327 true false = false := by
  decide +kernel

theorem cre_t7_buen_vivir_y_extractivismo_art407 :
    cumplePisoPresupuestarioEducacionSalud 60 40 = true ∧
    cumplePisoPresupuestarioEducacionSalud 59 40 = false ∧
    actividadExtractivaAreaProtegidaValidaArt407 true false true true = true ∧
    actividadExtractivaAreaProtegidaValidaArt407 true false true false = false ∧
    actividadExtractivaAreaProtegidaValidaArt407 true true true true = false ∧
    actividadExtractivaAreaProtegidaValidaArt407 false false false false = true := by
  decide +kernel

theorem cre_t8_tratados_y_arbitraje :
    ratificacionTratadoValidaArt419_438 true true true = true ∧
    ratificacionTratadoValidaArt419_438 true false true = false ∧
    ratificacionTratadoValidaArt419_438 false false false = false ∧
    clausulaArbitrajeInternacionalValidaArt422 false false = true ∧
    clausulaArbitrajeInternacionalValidaArt422 true false = false ∧
    clausulaArbitrajeInternacionalValidaArt422 true true = true := by
  decide +kernel

theorem cre_t9_corte_constitucional_y_reforma :
    composicionCCValidaArt432 9 9 3 3 false = true ∧
    composicionCCValidaArt432 9 9 3 3 true = false ∧
    reformaConstitucionalValidaArt441_444 .enmiendaArt441 false false false true false = true ∧
    reformaConstitucionalValidaArt441_444 .enmiendaArt441 true false false true false = false ∧
    reformaConstitucionalValidaArt441_444 .reformaParcialArt442 true false false true true = true ∧
    reformaConstitucionalValidaArt441_444 .reformaParcialArt442 false true false true true = false ∧
    reformaConstitucionalValidaArt441_444 .asambleaConstituyenteArt444 true true true true true = true ∧
    reformaConstitucionalValidaArt441_444 .asambleaConstituyenteArt444 true true true true false = false := by
  decide +kernel

end LeyesEc.Fase7.Constitucion
