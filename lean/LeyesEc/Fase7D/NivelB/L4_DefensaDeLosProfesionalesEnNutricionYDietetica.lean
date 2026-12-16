import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaDeLosProfesionalesEnNutricionYDietetica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Defensa de los Profesionales en Nutrición y Dietética**
(R.O. No. 297, 15 de abril de 1998; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 6 prohíbe en los sectores público y privado contratar o nombrar personal sin título profesional
    de nivel superior en Nutrición y Dietética para desempeñar las funciones del Art. 2.
  - Art. 7 exige concurso público de títulos, merecimientos y oposición con participación obligatoria
    de un delegado del Colegio Provincial o de la Federación, sancionando con nulidad su omisión.
  - Art. 10 diferencia el régimen remuneratorio entre sector público (presupuesto), sector privado
    (Comisión Sectorial de Salarios Mínimos) y libre ejercicio (arancel aprobado por Ministerio de Trabajo).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaDeLosProfesionalesEnNutricionYDietetica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 19980415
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoFederacionNutricionArt4 where
  | asambleaNacional
  | consejoDirectivoNacional
  | comiteEjecutivoNacional
  | colegiosProvinciales
  | tribunalesHonor
  | comisionesCientificasAcademicas
  deriving DecidableEq, Repr, BEq

inductive RegimenEjercicioArt10 where
  | sectorPublico
  | sectorPrivado
  | libreEjercicio
  deriving DecidableEq, Repr, BEq

inductive FuenteFijacionRemuneracionArt10 where
  | presupuestoInstitucionalPublico
  | comisionSectorialSalariosMinimos
  | arancelFederacionAprobadoMinTrabajo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def esProfesionalNutricionArt1 (tituloNacional tituloExteriorRevalidado : Bool) : Bool :=
  tituloNacional || tituloExteriorRevalidado

def competenciaNutricionistaArt2 (poseeTituloSuperiorNutricion funcionDocenteOProgramas : Bool) : Bool :=
  poseeTituloSuperiorNutricion && funcionDocenteOProgramas

def naturalezaFederacionNutricionArt3 (derechoPrivado jurisdiccionNacional : Bool) : Bool :=
  derechoPrivado && jurisdiccionNacional

def esOrganoFederacionArt4 (o : OrganoFederacionNutricionArt4) : Bool :=
  match o with
  | .asambleaNacional => true
  | .consejoDirectivoNacional => true
  | .comiteEjecutivoNacional => true
  | .colegiosProvinciales => true
  | .tribunalesHonor => true
  | .comisionesCientificasAcademicas => true

def inscripcionRegistroProfesionalArt5 (inscritoDirectoOPorColegio : Bool) : Bool :=
  inscritoDirectoOPorColegio

def contratacionNutricionistaValidaArt6 (desempenaFuncionesArt2 poseeTituloSuperior : Bool) : Bool :=
  !desempenaFuncionesArt2 || poseeTituloSuperior

def concursoNutricionistaValidoArt7
    (titulosMerecimientosOposicion participoDelegadoGremial : Bool) : Bool :=
  titulosMerecimientosOposicion && participoDelegadoGremial

def remuneracionNutricionistaArt9 (sueldoBasico beneficiosAdicionales : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasico.valor + beneficiosAdicionales.valor⟩

def fuenteFijacionSalarialArt10 (r : RegimenEjercicioArt10) : FuenteFijacionRemuneracionArt10 :=
  match r with
  | .sectorPublico => .presupuestoInstitucionalPublico
  | .sectorPrivado => .comisionSectorialSalariosMinimos
  | .libreEjercicio => .arancelFederacionAprobadoMinTrabajo

def continuidadLaboralGarantizadaDT1 (desempenabaFuncionesALaPromulgacion : Bool) : Bool :=
  desempenabaFuncionesALaPromulgacion

def regimenTransitorioGremialDT2 (federacionConstituida rigeEstatutoColegioRegional : Bool) : Bool :=
  federacionConstituida || rigeEstatutoColegioRegional

def reglamentoEnPlazoConstitucionalDT3 (dictadoEnPlazoConstitucional : Bool) : Bool :=
  dictadoEnPlazoConstitucional

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Regulación y definición de profesionales con título superior en Nutrición y Dietética nacional o revalidado."
    , funcionesAsociadas := ["esProfesionalNutricionArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Competencias en proyectos/programas alimenticios y nutricionales y ejercicio de la docencia."
    , funcionesAsociadas := ["competenciaNutricionistaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Creación de la Federación Ecuatoriana de Profesionales en Nutrición y Dietética de derecho privado."
    , funcionesAsociadas := ["naturalezaFederacionNutricionArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Seis organismos internos constitutivos de la Federación Nacional."
    , funcionesAsociadas := ["esOrganoFederacionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Obligación de inscripción en el Registro Profesional de la Federación Nacional."
    , funcionesAsociadas := ["inscripcionRegistroProfesionalArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Prohibición en sectores público y privado de contratar sin título superior para funciones del Art. 2."
    , funcionesAsociadas := ["contratacionNutricionistaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Concurso público de títulos, merecimientos y oposición, nulo sin delegado del Colegio o Federación."
    , funcionesAsociadas := ["concursoNutricionistaValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Remisión de ascensos y promociones al Reglamento de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Integración de la remuneración con sueldo básico y beneficios económicos adicionales."
    , funcionesAsociadas := ["remuneracionNutricionistaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Fijación diferenciada de sueldo básico (público, privado) y arancel de honorarios aprobado por Ministerio de Trabajo."
    , funcionesAsociadas := ["fuenteFijacionSalarialArt10"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Garantía de continuidad en cargos públicos y privados ejercidos a la fecha de promulgación."
    , funcionesAsociadas := ["continuidadLaboralGarantizadaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Aplicación transitoria de estatutos de colegios regionales y provinciales hasta constituir la Federación."
    , funcionesAsociadas := ["regimenTransitorioGremialDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Mandato presidencial de dictar el Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_omision_delegado_anula_concurso_art7 :
    ∀ (tmo : Bool), concursoNutricionistaValidoArt7 tmo false = false := by
  intro tmo
  cases tmo <;> rfl

theorem thm_contratacion_funciones_art2_exige_titulo_art6 :
    contratacionNutricionistaValidaArt6 true false = false := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esProfesionalNutricionArt1 true false = true ∧
    esProfesionalNutricionArt1 false false = false ∧
    competenciaNutricionistaArt2 true true = true ∧
    naturalezaFederacionNutricionArt3 true true = true ∧
    esOrganoFederacionArt4 .tribunalesHonor = true ∧
    inscripcionRegistroProfesionalArt5 true = true ∧
    contratacionNutricionistaValidaArt6 true true = true ∧
    contratacionNutricionistaValidaArt6 true false = false ∧
    concursoNutricionistaValidoArt7 true true = true ∧
    concursoNutricionistaValidoArt7 true false = false ∧
    remuneracionNutricionistaArt9 ⟨46000⟩ ⟨10000⟩ = ⟨56000⟩ ∧
    fuenteFijacionSalarialArt10 .sectorPublico = .presupuestoInstitucionalPublico ∧
    fuenteFijacionSalarialArt10 .sectorPrivado = .comisionSectorialSalariosMinimos ∧
    fuenteFijacionSalarialArt10 .libreEjercicio = .arancelFederacionAprobadoMinTrabajo ∧
    continuidadLaboralGarantizadaDT1 true = true ∧
    regimenTransitorioGremialDT2 false true = true ∧
    reglamentoEnPlazoConstitucionalDT3 true = true ∧
    leyVigenteDesdeRO true ⟨1998, 4, 15⟩ ⟨1998, 4, 15⟩ = true ∧
    leyVigenteDesdeRO true ⟨1998, 4, 14⟩ ⟨1998, 4, 15⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaDeLosProfesionalesEnNutricionYDietetica
