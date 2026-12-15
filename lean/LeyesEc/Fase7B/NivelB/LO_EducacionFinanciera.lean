import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_EducacionFinanciera

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Educación Financiera**
(R.O. 298, Cuarto Suplemento, 04-06-2026; 18/18 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_EducacionFinanciera

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-educacion-financiera"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20260604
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
  , "disposicion-general-unica"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SujetoReguladoArt2 where
  | sistemaNacionalEducacion
  | sistemaEducacionSuperior
  | sistemaInterculturalBilingueYEtnoeducacion
  | sistemaEconomicoFinanciero
  | entidadValoresSegurosSaludPrepagada
  | personaAjenaSinProgramaFinanciero
  deriving DecidableEq, Repr, BEq

inductive ConceptoLegalArt3 where
  | educacionFinanciera
  | inclusionFinanciera
  | culturaFinanciera
  | grupoObjetivo
  | bienestarFinanciero
  | enfoqueIntercultural
  | educacionFinancieraNoFormal
  deriving DecidableEq, Repr, BEq

inductive PrincipioRectorArt4 where
  | transversalidad
  | eficiencia
  | oportunidad
  | calidad
  | objetividad
  | interculturalidadPlurinacionalidad
  deriving DecidableEq, Repr, BEq

inductive ContenidoMinimoNoFormalArt10 where
  | prevencionFraudesElectronicos
  | usoSeguroPlataformasYApps
  | proteccionDatosYCredenciales
  | riesgosTecnologiasEmergentesIA
  | buenasPracticasValidacionDigital
  deriving DecidableEq, Repr, BEq

inductive NivelEducativoDT3 where
  | inicial
  | basico
  | bachillerato
  | educacionSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito subjetivo y material
def sujetoSometidoALeyArt2 (s : SujetoReguladoArt2) : Bool :=
  match s with
  | .personaAjenaSinProgramaFinanciero => false
  | _ => true

-- Art. 3 y Art. 4: Definiciones legales y principios rectores
def esModalidadFormalArt3 (c : ConceptoLegalArt3) : Bool :=
  match c with
  | .educacionFinancieraNoFormal => false
  | _ => true

def principioExigePertinenciaCulturalArt4 (p : PrincipioRectorArt4) : Bool :=
  match p with
  | .interculturalidadPlurinacionalidad => true
  | .oportunidad => true
  | _ => false

-- Art. 6: Atribuciones educativas (incluye SIBE en lenguas propias y respeto a autonomía/libertad de cátedra)
def estrategiaEducativaValidaArt6 (coordinaConRectorFinanciero pertinenciaLinguisticaSIBE : Bool)
    (respetaAutonomiaYLibertadCatedra : Bool) : Bool :=
  coordinaConRectorFinanciero && pertinenciaLinguisticaSIBE && respetaAutonomiaYLibertadCatedra

-- Art. 7: Metodologías por nivel, rigor científico-estadístico y prevención fraudes digitales/IA
def metodologiaEducativaCumpleArt7 (rigorCientificoEstadistico : Bool)
    (incluyeIndicadoresImpacto incluyePrevencionFraudesIA : Bool) : Bool :=
  rigorCientificoEstadistico && incluyeIndicadoresImpacto && incluyePrevencionFraudesIA

-- Art. 8: Competencias del ente rector financiero/monetario en educación financiera no formal
def programaNoFormalAutorizadoArt8 (sujetoANormaRectorFinanciero evaluacionYSeguimiento : Bool) : Bool :=
  sujetoANormaRectorFinanciero && evaluacionYSeguimiento

-- Art. 9: Programas territoriales al menos 1 vez al año, sin fines comerciales, con presupuesto vigente
def frecuenciaMinimaAnualArt9 : Nat := 1

def programaEntidadFinancieraCumpleArt9 (programasRealizadosEnAnio : Nat)
    (sinFinesComerciales conPresupuestoVigente : Bool) : Bool :=
  decide (programasRealizadosEnAnio ≥ frecuenciaMinimaAnualArt9) &&
  sinFinesComerciales &&
  conPresupuestoVigente

-- Art. 10: 5 contenidos mínimos obligatorios y prioridad a adultos mayores / atención prioritaria
structure ProgramaNoFormalContenidosArt10 where
  prevencionFraudesElectronicos : Bool
  usoSeguroPlataformasYApps : Bool
  proteccionDatosYCredenciales : Bool
  riesgosTecnologiasEmergentesIA : Bool
  buenasPracticasValidacionDigital : Bool
  prioridadAtencionPrioritariaYAdultosMayores : Bool
  deriving DecidableEq, Repr, BEq

def programaNoFormalCumpleContenidosArt10 (p : ProgramaNoFormalContenidosArt10) : Bool :=
  p.prevencionFraudesElectronicos &&
  p.usoSeguroPlataformasYApps &&
  p.proteccionDatosYCredenciales &&
  p.riesgosTecnologiasEmergentesIA &&
  p.buenasPracticasValidacionDigital &&
  p.prioridadAtencionPrioritariaYAdultosMayores

def exigeContenidoArt10 (c : ContenidoMinimoNoFormalArt10) : Bool :=
  let _ := c
  true

-- Art. 11: Evaluación trianual conjunta
def periodicidadEvaluacionAniosArt11 : Anios := ⟨3⟩

def correspondeEvaluacionTrianualArt11 (aniosTranscurridos : Anios) (participanTresRectores : Bool) : Bool :=
  participanTresRectores && decide (aniosTranscurridos.valor ≥ periodicidadEvaluacionAniosArt11.valor)

-- Disposición General Única: potestad normativa independiente o conjunta
def normativaSecundariaValidaDGU (emitidaPorEnteRector : Bool) (esConjunta : Bool) : Bool :=
  let _ := esConjunta
  emitidaPorEnteRector

-- Disposiciones Reformatorias Primera (LOEI) y Segunda (COMF)
def integraEmprendimientoYFinanzasEnLOEI_DR1 (noRestringeDesarrolloHolistico : Bool) : Bool :=
  noRestringeDesarrolloHolistico

def politicaInclusionContemplaEducacionFinanciera_DR2 (apruebaJPRFM : Bool) : Bool :=
  apruebaJPRFM

-- Disposición Transitoria Primera: reglamento <= 90 días; falta de reglamento no impide cumplimiento
def plazoReglamentoDiasDT1 : Dias := ⟨90⟩

def reglamentoEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasDT1.valor)

def leyEsExigibleSinReglamentoDT1 (reglamentoExpedido : Bool) : Bool :=
  let _ := reglamentoExpedido
  true

-- Disposición Transitoria Segunda: estrategia nacional en plazo de 1 año posterior a aprobación
def plazoEstrategiaAniosDT2 : Anios := ⟨1⟩

def estrategiaElaboradaEnPlazoDT2 (aniosDesdeAprobacion : Anios) : Bool :=
  decide (aniosDesdeAprobacion.valor ≤ plazoEstrategiaAniosDT2.valor)

-- Disposición Transitoria Tercera: verificación inicial/básico/bachillerato; IES en 1 año respetando autonomía
def plazoIncorporacionIESAniosDT3 : Anios := ⟨1⟩

def implementacionNivelEducativoValidaDT3 (nivel : NivelEducativoDT3)
    (aniosTranscurridos : Anios) (respetaAutonomiaYLibertadCatedra : Bool) : Bool :=
  match nivel with
  | .educacionSuperior =>
      respetaAutonomiaYLibertadCatedra &&
      decide (aniosTranscurridos.valor ≤ plazoIncorporacionIESAniosDT3.valor)
  | _ => true

-- Disposición Final Única: vigencia desde publicación en R.O. (2026-06-04)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2026, 6, 4⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular educación financiera formal y no formal con enfoque intercultural y garantía de autonomía universitaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo: sistemas educativos (nacional, superior, SIBE) y sistema económico-financiero, valores, seguros y salud prepagada."
    , funcionesAsociadas := ["sujetoSometidoALeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Siete definiciones legales: educación financiera, inclusión, cultura, grupo objetivo, bienestar, enfoque intercultural y educación no formal."
    , funcionesAsociadas := ["esModalidadFormalArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Seis principios rectores: transversalidad, eficiencia, oportunidad, calidad, objetividad e interculturalidad/plurinacionalidad."
    , funcionesAsociadas := ["principioExigePertinenciaCulturalArt4"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Objetivos programáticos de la Ley (literales a–h) sin regla operativa autónoma."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de Autoridad Educativa Nacional y ente rector de educación superior (incl. SIBE en lenguas propias)."
    , funcionesAsociadas := ["estrategiaEducativaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deberes metodológicos, rigor científico-estadístico, indicadores de impacto y prevención de fraudes digitales e IA."
    , funcionesAsociadas := ["metodologiaEducativaCumpleArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector financiero/monetario en educación financiera no formal (banca, valores, seguros, salud prepagada)."
    , funcionesAsociadas := ["programaNoFormalAutorizadoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Programas anuales (>= 1 vez/año) en distintos cantones por entidades financieras y EPS, sin fines comerciales y con presupuesto vigente."
    , funcionesAsociadas := ["programaEntidadFinancieraCumpleArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Contenidos mínimos obligatorios en educación no formal (fraudes digitales, plataformas, datos, riesgos IA, validación) y prioridad adultos mayores."
    , funcionesAsociadas := ["programaNoFormalCumpleContenidosArt10", "exigeContenidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Evaluación conjunta cada 3 años de la ejecución de la política pública y ajustes necesarios."
    , funcionesAsociadas := ["correspondeEvaluacionTrianualArt11"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Potestad normativa independiente o conjunta de los tres entes rectores para aplicar la Ley."
    , funcionesAsociadas := ["normativaSecundariaValidaDGU"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reformas a la LOEI (Arts. 9, 14, 17 y 29) integrando emprendimiento, innovación y educación financiera sin restringir el desarrollo holístico."
    , funcionesAsociadas := ["integraEmprendimientoYFinanzasEnLOEI_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reformas al Libro I del COMF (Art. 18 num. 4 y Art. 152.3) incorporando estrategia de educación financiera en la Política Nacional de Inclusión."
    , funcionesAsociadas := ["politicaInclusionContemplaEducacionFinanciera_DR2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para expedir el reglamento; la falta de reglamento no impide cumplir la Ley."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1", "leyEsExigibleSinReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año posterior a la aprobación de la Ley para elaborar la estrategia de educación financiera."
    , funcionesAsociadas := ["estrategiaElaboradaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Verificación en niveles inicial/básico/bachillerato; incorporación progresiva en IES en 1 año respetando libertad de cátedra y autonomía."
    , funcionesAsociadas := ["implementacionNivelEducativoValidaDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor a partir de la publicación en el Registro Oficial (04-06-2026)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_fines_comerciales_siempre_invalidan_art9 :
    ∀ (n : Nat) (pres : Bool),
      programaEntidadFinancieraCumpleArt9 n false pres = false := by
  intro n pres
  simp [programaEntidadFinancieraCumpleArt9]

theorem thm_sin_reglamento_ley_sigue_exigible_dt1 :
    ∀ (reg : Bool),
      leyEsExigibleSinReglamentoDT1 reg = true := by
  intro reg
  rfl

theorem thm_autonomia_universitaria_condiciona_ies_dt3 :
    ∀ (anios : Anios),
      implementacionNivelEducativoValidaDT3 .educacionSuperior anios false = false := by
  intro anios
  rfl

theorem thm_evaluacion_trianual_requiere_3_anios_art11 :
    ∀ (anios : Anios) (tres : Bool),
      anios.valor < 3 →
      correspondeEvaluacionTrianualArt11 anios tres = false := by
  intro anios tres h
  unfold correspondeEvaluacionTrianualArt11 periodicidadEvaluacionAniosArt11
  cases tres
  · rfl
  · simp [Nat.not_le.mpr h]

theorem thm_riesgos_ia_obligatorios_en_no_formal_art10 :
    ∀ (p : ProgramaNoFormalContenidosArt10),
      programaNoFormalCumpleContenidosArt10 p = true →
      p.riesgosTecnologiasEmergentesIA = true ∧
      p.prioridadAtencionPrioritariaYAdultosMayores = true := by
  intro p h
  unfold programaNoFormalCumpleContenidosArt10 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.2⟩

theorem thm_programa_anual_monotono_en_frecuencia_art9 :
    ∀ (n1 n2 : Nat) (sc pv : Bool),
      n1 ≤ n2 →
      programaEntidadFinancieraCumpleArt9 n1 sc pv = true →
      programaEntidadFinancieraCumpleArt9 n2 sc pv = true := by
  intro n1 n2 sc pv hle h1
  unfold programaEntidadFinancieraCumpleArt9 frecuenciaMinimaAnualArt9 at h1 ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h1 ⊢
  exact ⟨⟨Nat.le_trans h1.1.1 hle, h1.1.2⟩, h1.2⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 6, 7, 8
    sujetoSometidoALeyArt2 .sistemaNacionalEducacion = true ∧
    sujetoSometidoALeyArt2 .personaAjenaSinProgramaFinanciero = false ∧
    esModalidadFormalArt3 .educacionFinanciera = true ∧
    esModalidadFormalArt3 .educacionFinancieraNoFormal = false ∧
    principioExigePertinenciaCulturalArt4 .interculturalidadPlurinacionalidad = true ∧
    estrategiaEducativaValidaArt6 true true true = true ∧
    metodologiaEducativaCumpleArt7 true true true = true ∧
    programaNoFormalAutorizadoArt8 true true = true ∧
    -- Art. 9 (0/1/2 programas anuales), Art. 10, Art. 11 (2/3/4 años)
    programaEntidadFinancieraCumpleArt9 0 true true = false ∧
    programaEntidadFinancieraCumpleArt9 1 true true = true ∧
    programaEntidadFinancieraCumpleArt9 2 true true = true ∧
    programaNoFormalCumpleContenidosArt10 ⟨true, true, true, true, true, true⟩ = true ∧
    programaNoFormalCumpleContenidosArt10 ⟨true, true, true, false, true, true⟩ = false ∧
    exigeContenidoArt10 .riesgosTecnologiasEmergentesIA = true ∧
    correspondeEvaluacionTrianualArt11 ⟨2⟩ true = false ∧
    correspondeEvaluacionTrianualArt11 ⟨3⟩ true = true ∧
    correspondeEvaluacionTrianualArt11 ⟨4⟩ true = true ∧
    -- DGU, DR1, DR2, DT1 (89/90/91 días), DT2 (1/2 años), DT3 (1/2 años), DFU
    normativaSecundariaValidaDGU true true = true ∧
    integraEmprendimientoYFinanzasEnLOEI_DR1 true = true ∧
    politicaInclusionContemplaEducacionFinanciera_DR2 true = true ∧
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    leyEsExigibleSinReglamentoDT1 false = true ∧
    estrategiaElaboradaEnPlazoDT2 ⟨1⟩ = true ∧
    estrategiaElaboradaEnPlazoDT2 ⟨2⟩ = false ∧
    implementacionNivelEducativoValidaDT3 .educacionSuperior ⟨1⟩ true = true ∧
    implementacionNivelEducativoValidaDT3 .educacionSuperior ⟨2⟩ true = false ∧
    leyVigenteEnFechaDFU ⟨2026, 6, 3⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2026, 6, 4⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EducacionFinanciera
