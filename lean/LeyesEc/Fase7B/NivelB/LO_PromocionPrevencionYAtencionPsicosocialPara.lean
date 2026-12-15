import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_PromocionPrevencionYAtencionPsicosocialPara

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Promoción, Prevención y Atención Psicosocial para Niñas, Niños y Adolescentes**
(R.O. No. 305, Tercer Suplemento, 15-06-2026; 17/17 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_PromocionPrevencionYAtencionPsicosocialPara

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 20260615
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoUnidadEducativa where
  | publica
  | privada
  | fiscomisional
  deriving DecidableEq, Repr, BEq

inductive ActividadPsicosocialArt9 where
  | promocionYPrevencion
  | tamizajeYDeteccionTemprana
  | diagnosticoClinico
  | terapiaPsicologica
  | intervencionClinica
  | atencionIntegral
  deriving DecidableEq, Repr, BEq

inductive PerfilEjecutorArt9 where
  | estudianteUltimosSemestresPsicologia (supervisionCertificada : Bool)
  | profesionalTituloTercerNivel
  | personaSinFormacionAcreditada
  deriving DecidableEq, Repr, BEq

inductive TipoAseguradoraSaludArt11 where
  | medicinaPrepagada
  | companiaSeguros
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive CoberturaSaludMentalArt11 where
  | saludMentalGeneral
  | atencionAmbulatoria
  | internamiento
  | hospitalizacion
  deriving DecidableEq, Repr, BEq

inductive CausalDenunciaArt10 where
  | centroIlegal
  | ejercicioProfesionalNoAutorizado
  | malaPractica
  | vulneracionDerechosSaludMental
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt2DisponibilidadPresupuestaria : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Implementación progresiva conforme a la disponibilidad presupuestaria del Estado y adecuación intercultural"
  , motivoAbstencion :=
      "La disponibilidad fiscal del Ministerio de Economía y Finanzas y la pertinencia cultural/lingüística territorial requieren determinación administrativa periódica."
  , autoridadInterprete := "Ministerio de Economía y Finanzas, Autoridad Educativa Nacional y Autoridad Sanitaria Nacional"
  }

def fronteraDT1ContenidosYGradualidad : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado :=
      "Contenidos mínimos, metodología activa, evaluación formativa y gradualidad de Psicoeducación"
  , motivoAbstencion :=
      "El diseño curricular detallado, accesibilidad y adecuación para discapacidad corresponde al Ministerio de Educación dentro del plazo de 12 meses."
  , autoridadInterprete := "Ministerio de Educación"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, Art. 3, Art. 5 y Art. 12: obligatoriedad universal de Psicoeducación en todo sostenimiento
def obligatoriaMateriaPsicoeducacion (t : TipoUnidadEducativa) : Bool :=
  match t with
  | .publica => true
  | .privada => true
  | .fiscomisional => true

def garantizadoEnfoqueCurricularArt12
    (enfoqueTerritorial enfoqueIntercultural enfoqueGenero : Bool) : Bool :=
  enfoqueTerritorial && enfoqueIntercultural && enfoqueGenero

-- Art. 2 y Art. 4: capacitación previa docente y progresividad presupuestaria
def cumpleImplementacionArt2y4
    (capacitoPersonalDocente : Bool) (disponibilidadPresupuestariaMEF : Bool) : Bool :=
  capacitoPersonalDocente && disponibilidadPresupuestariaMEF

-- Art. 6 y Art. 7: promoción y prevención en unidades educativas
def accionesPromocionCompletasArt6
    (habilidadesPsicosociales convivenciaPacifica psicoeducacion
     autocuidado sensibilizacion entornosSeguros : Bool) : Bool :=
  habilidadesPsicosociales && convivenciaPacifica && psicoeducacion &&
  autocuidado && sensibilizacion && entornosSeguros

def accionesPrevencionCompletasArt7
    (tamizaje deteccionTemprana monitoreoRiesgo : Bool) : Bool :=
  tamizaje && deteccionTemprana && monitoreoRiesgo

-- Art. 8 y Art. 13: espacios comunitarios y programas cantonales GAD
def espacioComunitarioValidoArt8
    (enPrimerNivelAtencion : Bool) (promueveArteDeporteCulturaRecreacion : Bool) : Bool :=
  enPrimerNivelAtencion && promueveArteDeporteCulturaRecreacion

def cumpleCompetenciaCantonalArt13
    (disenaEImplementaGAD coordinaAutoridadSanitaria : Bool) : Bool :=
  disenaEImplementaGAD && coordinaAutoridadSanitaria

-- Art. 9 (Art. 47.1 LOSM): prácticas preprofesionales vs prohibición clínica
def esActividadClinicaOIntegralArt9 (a : ActividadPsicosocialArt9) : Bool :=
  match a with
  | .promocionYPrevencion => false
  | .tamizajeYDeteccionTemprana => false
  | .diagnosticoClinico => true
  | .terapiaPsicologica => true
  | .intervencionClinica => true
  | .atencionIntegral => true

def autorizadoEjecutarActividadArt9
    (p : PerfilEjecutorArt9) (a : ActividadPsicosocialArt9) : Bool :=
  match p with
  | .profesionalTituloTercerNivel => true
  | .personaSinFormacionAcreditada => false
  | .estudianteUltimosSemestresPsicologia supervisionCertificada =>
      supervisionCertificada && !(esActividadClinicaOIntegralArt9 a)

def requiereConvenioYProtocoloArt9 (esPracticaPreprofesional : Bool) (constaEnConvenio : Bool) : Bool :=
  !esPracticaPreprofesional || constaEnConvenio

-- Art. 10 (Art. 50 LOSM): mecanismos de denuncia y garantías al denunciante
def mecanismoDenunciaValidoArt10
    (_causal : CausalDenunciaArt10)
    (confidencialidad proteccionDatos prohibicionRepresalias respuestaOportuna : Bool) : Bool :=
  confidencialidad && proteccionDatos && prohibicionRepresalias && respuestaOportuna

-- Art. 11 (Art. 71 lit. d LOSM): prohibición de omitir oferta de coberturas de salud mental
def incurreEnInfraccionArt11
    (entidad : TipoAseguradoraSaludArt11)
    (_cobertura : CoberturaSaludMentalArt11)
    (ofertaCobertura : Bool) : Bool :=
  match entidad with
  | .medicinaPrepagada => !ofertaCobertura
  | .companiaSeguros => !ofertaCobertura
  | .otraEntidad => false

-- Disposiciones Transitorias Primera y Segunda: plazo de 12 meses
def plazoCronogramaYContenidosDT1 : Meses := ⟨12⟩
def plazoPlataformaDatosINECDT2 : Meses := ⟨12⟩

def cronogramaYContenidosEnPlazoDT1
    (mesesCronograma mesesContenidos : Meses) (adaptacionInterculturalYDiscapacidad : Bool) : Bool :=
  adaptacionInterculturalYDiscapacidad &&
  decide (mesesCronograma.valor ≤ plazoCronogramaYContenidosDT1.valor) &&
  decide (mesesContenidos.valor ≤ plazoCronogramaYContenidosDT1.valor)

def plataformaDatosEnPlazoDT2
    (mesesImplementacion : Meses)
    (incluyeMorbilidadEgresosMortalidadCamasRecursos : Bool)
    (disponibilidadPresupuestariaMEF : Bool) : Bool :=
  disponibilidadPresupuestariaMEF &&
  incluyeMorbilidadEgresosMortalidadCamasRecursos &&
  decide (mesesImplementacion.valor ≤ plazoPlataformaDatosINECDT2.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Reforma CNA Art. 8: obligación de la Autoridad Educativa Nacional de incorporar Psicoeducación en unidades públicas, privadas y fiscomisionales."
    , funcionesAsociadas := ["obligatoriaMateriaPsicoeducacion"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Reforma CNA Art. 28 num. 8: coordinación de programas, formación docente, adecuación intercultural e implementación progresiva según disponibilidad presupuestaria."
    , funcionesAsociadas := ["cumpleImplementacionArt2y4", "fronteraArt2DisponibilidadPresupuestaria"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reforma CNA Art. 37 num. 6: garantía de Psicoeducación por Autoridad Educativa Nacional en coordinación con Autoridad Sanitaria."
    , funcionesAsociadas := ["obligatoriaMateriaPsicoeducacion"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Reforma CNA Art. 38 lit. j: obligatoriedad de Psicoeducación condicionada a la capacitación previa del personal docente."
    , funcionesAsociadas := ["cumpleImplementacionArt2y4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 22: deber estatal de incorporar Psicoeducación en la malla curricular escolar."
    , funcionesAsociadas := ["obligatoriaMateriaPsicoeducacion"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 28: seis estrategias de promoción de salud mental escolar con participación de estudiantes supervisados."
    , funcionesAsociadas := ["accionesPromocionCompletasArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 29: estrategias de prevención (tamizaje, detección temprana y monitoreo) en unidades educativas."
    , funcionesAsociadas := ["accionesPrevencionCompletasArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 30: espacios comunitarios en el primer nivel de atención para atención integral con arte, deporte, cultura y recreación."
    , funcionesAsociadas := ["espacioComunitarioValidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Art. 47.1 LOSM: prácticas preprofesionales de psicología permitidas solo en promoción y prevención bajo supervisión; prohibido diagnóstico, terapia o intervención clínica sin título de tercer nivel."
    , funcionesAsociadas := ["esActividadClinicaOIntegralArt9", "autorizadoEjecutarActividadArt9", "requiereConvenioYProtocoloArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 50: mecanismos de denuncia en salud mental con confidencialidad, protección de datos y prohibición de represalias."
    , funcionesAsociadas := ["mecanismoDenunciaValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSM Art. 71 lit. d: infracción de medicina prepagada y aseguradoras por no ofertar coberturas de salud mental, ambulatoria, internamiento u hospitalización."
    , funcionesAsociadas := ["incurreEnInfraccionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Reforma LOEI Art. 13 lit. pp: salud mental óptima con enfoque territorial, intercultural y de género y materia Psicoeducación."
    , funcionesAsociadas := ["garantizadoEnfoqueCurricularArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reforma COOTAD Art. 54 lit. w: atribución municipal de programas comunitarios de prevención psicosocial y promoción."
    , funcionesAsociadas := ["cumpleCompetenciaCantonalArt13"] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Reforma COOTAD Art. 54 lit. x: cláusula remisiva residual ('Las demás establecidas en la ley')."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_mixta
    , resumen := "Plazo de 12 meses para cronograma vinculante y contenidos mínimos de Psicoeducación por Ministerio de Educación."
    , funcionesAsociadas := ["cronogramaYContenidosEnPlazoDT1", "fronteraDT1ContenidosYGradualidad"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Plazo de 12 meses para plataforma digital de datos abiertos en salud mental del INEC en coordinación con MSP y MinEduc."
    , funcionesAsociadas := ["plataformaDatosEnPlazoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_psicoeducacion_universal_todo_sostenimiento :
    ∀ (t : TipoUnidadEducativa),
      obligatoriaMateriaPsicoeducacion t = true := by
  intro t
  cases t <;> rfl

theorem thm_practicante_prohibido_intervencion_clinica_art9 :
    ∀ (sup : Bool) (a : ActividadPsicosocialArt9),
      esActividadClinicaOIntegralArt9 a = true →
      autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia sup) a = false := by
  intro sup a hClin
  unfold autorizadoEjecutarActividadArt9
  rw [hClin]
  simp

theorem thm_practicante_sin_supervision_nunca_autorizado_art9 :
    ∀ (a : ActividadPsicosocialArt9),
      autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia false) a = false := by
  intro a
  rfl

theorem thm_titulo_tercer_nivel_autorizado_art9 :
    ∀ (a : ActividadPsicosocialArt9),
      autorizadoEjecutarActividadArt9 .profesionalTituloTercerNivel a = true := by
  intro a
  rfl

theorem thm_prepagada_y_seguros_incurren_si_no_ofertan_art11 :
    ∀ (c : CoberturaSaludMentalArt11),
      incurreEnInfraccionArt11 .medicinaPrepagada c false = true ∧
      incurreEnInfraccionArt11 .companiaSeguros c false = true := by
  intro c
  exact ⟨rfl, rfl⟩

theorem thm_transitorias_vencen_tras_12_meses :
    ∀ (m1 m2 : Meses),
      12 < m1.valor →
      cronogramaYContenidosEnPlazoDT1 m1 m2 true = false ∧
      plataformaDatosEnPlazoDT2 m1 true true = false := by
  intro m1 m2 h
  have hFalse : decide (m1.valor ≤ 12) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  constructor
  · unfold cronogramaYContenidosEnPlazoDT1 plazoCronogramaYContenidosDT1
    rw [hFalse]
    simp
  · unfold plataformaDatosEnPlazoDT2 plazoPlataformaDatosINECDT2
    rw [hFalse]
    simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    obligatoriaMateriaPsicoeducacion .publica = true ∧
    obligatoriaMateriaPsicoeducacion .privada = true ∧
    obligatoriaMateriaPsicoeducacion .fiscomisional = true ∧
    garantizadoEnfoqueCurricularArt12 true true true = true ∧
    cumpleImplementacionArt2y4 true true = true ∧
    cumpleImplementacionArt2y4 false true = false ∧
    accionesPromocionCompletasArt6 true true true true true true = true ∧
    accionesPrevencionCompletasArt7 true true true = true ∧
    espacioComunitarioValidoArt8 true true = true ∧
    cumpleCompetenciaCantonalArt13 true true = true ∧
    -- Art. 9
    autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia true) .promocionYPrevencion = true ∧
    autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia true) .diagnosticoClinico = false ∧
    autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia true) .terapiaPsicologica = false ∧
    autorizadoEjecutarActividadArt9 (.estudianteUltimosSemestresPsicologia true) .atencionIntegral = false ∧
    autorizadoEjecutarActividadArt9 .profesionalTituloTercerNivel .atencionIntegral = true ∧
    requiereConvenioYProtocoloArt9 true true = true ∧
    -- Art. 10 y 11
    mecanismoDenunciaValidoArt10 .centroIlegal true true true true = true ∧
    incurreEnInfraccionArt11 .medicinaPrepagada .internamiento false = true ∧
    incurreEnInfraccionArt11 .companiaSeguros .hospitalizacion true = false ∧
    -- DT1 y DT2: fronteras exactas 11/12/13 meses
    cronogramaYContenidosEnPlazoDT1 ⟨11⟩ ⟨11⟩ true = true ∧
    cronogramaYContenidosEnPlazoDT1 ⟨12⟩ ⟨12⟩ true = true ∧
    cronogramaYContenidosEnPlazoDT1 ⟨13⟩ ⟨12⟩ true = false ∧
    cronogramaYContenidosEnPlazoDT1 ⟨12⟩ ⟨13⟩ true = false ∧
    plataformaDatosEnPlazoDT2 ⟨11⟩ true true = true ∧
    plataformaDatosEnPlazoDT2 ⟨12⟩ true true = true ∧
    plataformaDatosEnPlazoDT2 ⟨13⟩ true true = false ∧
    -- DFU
    leyVigenteDesdeRO true ⟨2026, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧
    leyVigenteDesdeRO true ⟨2026, 6, 14⟩ ⟨2026, 6, 15⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PromocionPrevencionYAtencionPsicosocialPara
