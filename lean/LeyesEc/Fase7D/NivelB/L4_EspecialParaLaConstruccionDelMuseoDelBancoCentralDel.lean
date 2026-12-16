import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialParaLaConstruccionDelMuseoDelBancoCentralDel

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial para la Construcción del Museo del Banco Central del Ecuador en la Ciudad de Guayaquil**
(R.O. 378, Suplemento, 07-08-1998; 3/3 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 3 unidades oficiales (`art-1` a `art-3`).
- Modela la autorización para construir el Museo del BCE en Guayaquil dentro del Proyecto Malecón 2000 mediante
  contratación directa entre el BCE y la Fundación Malecón 2000 con informes previos obligatorios de Contraloría y
  Procuraduría General del Estado y aprobación de inversiones por el Directorio del BCE (Art. 1),
  el control externo de la Superintendencia de Bancos sobre los recursos entregados a la Fundación (Art. 2),
  y el carácter especial y prevalencia sobre normas de igual o menor jerarquía (Art. 3).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialParaLaConstruccionDelMuseoDelBancoCentralDel

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (3/3 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-para-la-construccion-del-museo-del-banco-central-del"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 3
  , fechaVigenciaDesde := 19980807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  ]

-- ============================================================================
-- 2. Tipos de dominio contractual y de control público
-- ============================================================================

inductive ContraparteContratacionMuseo where
  | fundacionMalecon2000
  | otroContratista
  deriving DecidableEq, Repr, BEq

inductive OrganoControlRecursos where
  | superintendenciaDeBancos
  | otroOrganoSinCompetencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Contratación directa BCE - Fundación Malecón 2000 con informes previos Contraloría y Procuraduría + aprobación Directorio BCE
def contratacionDirectaMuseoValidaArt1
    (dentroProyectoMalecon2000 : Bool)
    (contraparte : ContraparteContratacionMuseo)
    (informePrevioContraloria informePrevioProcuraduria aprobadoDirectorioBCE : Bool) : Bool :=
  dentroProyectoMalecon2000 &&
  (contraparte == .fundacionMalecon2000) &&
  informePrevioContraloria &&
  informePrevioProcuraduria &&
  aprobadoDirectorioBCE

-- Art. 2: Recursos entregados por BCE a Fundación Malecón 2000 sujetos a control externo de Superintendencia de Bancos
def controlExternoRecursosValidoArt2
    (recursosEntregadosPorBCE : Bool) (organo : OrganoControlRecursos) : Bool :=
  if !recursosEntregadosPorBCE then true
  else organo == .superintendenciaDeBancos

-- Art. 3: Carácter especial y prevalencia sobre cualquier otra de igual o menor jerarquía
def prevaleceSobreNormaArt3 (peldanoOtra : Peldano425) : Bool :=
  peldanoSuperiorOIgual .leyOrdinaria peldanoOtra

-- ============================================================================
-- 4. Clasificación exhaustiva 3/3
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Autorización de contratación directa BCE–Fundación Malecón 2000 en Guayaquil con informes previos de Contraloría y Procuraduría y aprobación del Directorio BCE."
    , funcionesAsociadas := ["contratacionDirectaMuseoValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sujeción de los recursos entregados por el BCE a la Fundación Malecón 2000 al control externo de la Superintendencia de Bancos."
    , funcionesAsociadas := ["controlExternoRecursosValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Carácter especial de la Ley y prevalencia sobre cualquier otra de igual o menor jerarquía."
    , funcionesAsociadas := ["prevaleceSobreNormaArt3"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_contratacion_sin_informes_previos_invalida_art1 :
    ∀ (d : Bool) (c : ContraparteContratacionMuseo) (ap : Bool),
      contratacionDirectaMuseoValidaArt1 d c false true ap = false ∧
      contratacionDirectaMuseoValidaArt1 d c true false ap = false := by
  intro d c ap
  cases d <;> cases c <;> simp [contratacionDirectaMuseoValidaArt1]

theorem thm_recursos_bce_exigen_control_superbancos_art2 :
    ∀ (org : OrganoControlRecursos),
      controlExternoRecursosValidoArt2 true org = true ↔ org = .superintendenciaDeBancos := by
  intro org
  cases org <;> decide

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    contratacionDirectaMuseoValidaArt1 true .fundacionMalecon2000 true true true = true ∧
    contratacionDirectaMuseoValidaArt1 true .otroContratista true true true = false ∧
    contratacionDirectaMuseoValidaArt1 true .fundacionMalecon2000 false true true = false ∧
    contratacionDirectaMuseoValidaArt1 true .fundacionMalecon2000 true true false = false ∧
    controlExternoRecursosValidoArt2 true .superintendenciaDeBancos = true ∧
    controlExternoRecursosValidoArt2 true .otroOrganoSinCompetencia = false ∧
    prevaleceSobreNormaArt3 .leyOrdinaria = true ∧
    prevaleceSobreNormaArt3 .decretoReglamento = true ∧
    prevaleceSobreNormaArt3 .leyOrganica = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialParaLaConstruccionDelMuseoDelBancoCentralDel
