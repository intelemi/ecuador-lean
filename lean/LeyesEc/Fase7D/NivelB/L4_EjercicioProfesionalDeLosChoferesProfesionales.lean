import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosChoferesProfesionales

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Ejercicio Profesional de los Choferes Profesionales**
(Registro Oficial No. 24 de 11 de septiembre de 1992; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosChoferesProfesionales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-los-choferes-profesionales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19920911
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaTecnicaChoferArt3 where
  | terceraCategoria
  | segundaCategoria
  | primeraCategoria
  | licenciaEspecial
  deriving DecidableEq, Repr, BEq

inductive ResultadoConcursoPublicoArt4 where
  | valido
  | nuloSinFirmaFederacion
  | exentoFuncionConfianza
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def esInstitucionDerechoSocialArt1 (constitucionGremial patrimonioPropio : Bool) : Bool :=
  constitucionGremial && patrimonioPropio

def habilitadoChoferProfesionalArt2
    (tituloEscuelaAutorizadaORevalidado afiliadoFederacion licenciaCategoriaTecnica : Bool) : Bool :=
  tituloEscuelaAutorizadaORevalidado && afiliadoFederacion && licenciaCategoriaTecnica

def totalCategoriasTecnicasArt3 : Nat := 4

def categoriaConIgualesDerechosArt3 (_c : CategoriaTecnicaChoferArt3)
    (numCategoriasReconocidas : Nat) : Bool :=
  decide (numCategoriasReconocidas == totalCategoriasTecnicasArt3)

def puedeEmplearComoChoferArt4 (cumpleArt2 : Bool) : Bool :=
  cumpleArt2

def evaluarConcursoPublicoChoferArt4 (esFuncionConfianza : Bool)
    (concursoMerecimientosOposicion firmaFederacionConvocatoria firmaFederacionActa : Bool) :
    ResultadoConcursoPublicoArt4 :=
  if esFuncionConfianza then .exentoFuncionConfianza
  else if !firmaFederacionConvocatoria || !firmaFederacionActa then .nuloSinFirmaFederacion
  else if concursoMerecimientosOposicion then .valido
  else .nuloSinFirmaFederacion

def registroYHabilitacionExteriorArt5
    (tituloExteriorRevalidado registradoMinisterioTrabajo : Bool)
    (esExtranjero tieneCarnetOcupacional : Bool) : Bool :=
  tituloExteriorRevalidado && registradoMinisterioTrabajo &&
  (!esExtranjero || tieneCarnetOcupacional)

def integraComisionSalarialArt6 (designadoPorColegioElectoralGremial : Bool) : Bool :=
  designadoPorColegioElectoralGremial

def sujetoAJornadaCodigoTrabajoArt7 (enRelacionDependencia : Bool) : Bool :=
  enRelacionDependencia

def leyVigentePrevalenteDFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Regulación de derechos del chofer calificado y reconocimiento de gremios como instituciones de derecho social con patrimonio propio."
    , funcionesAsociadas := ["esInstitucionDerechoSocialArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Requisitos habilitantes: título en escuela autorizada o revalidado, afiliación a la Federación y licencia técnica."
    , funcionesAsociadas := ["habilitadoChoferProfesionalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de cuatro categorías técnicas (tercera, segunda, primera y especial) con iguales derechos y obligaciones."
    , funcionesAsociadas := ["totalCategoriasTecnicasArt3", "categoriaConIgualesDerechosArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Prohibición de emplear sin requisitos del Art. 2 y nulidad de concurso público sin suscripción de convocatoria y acta por la Federación."
    , funcionesAsociadas := ["puedeEmplearComoChoferArt4", "evaluarConcursoPublicoChoferArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Registro de títulos del exterior revalidados y exigencia de carnet ocupacional ministerial para extranjeros."
    , funcionesAsociadas := ["registroYHabilitacionExteriorArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Integración de delegado designado por Colegio Electoral gremial en la Comisión Sectorial de Salario Mínimo."
    , funcionesAsociadas := ["integraComisionSalarialArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sujeción del chofer en relación de dependencia a jornada, horas extras, suplementarias y extraordinarias del Código del Trabajo."
    , funcionesAsociadas := ["sujetoAJornadaCodigoTrabajoArt7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Expedición reglamentaria, vigencia desde publicación en R.O. y prevalencia sobre normas opuestas."
    , funcionesAsociadas := ["leyVigentePrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_concurso_sin_firma_federacion_nulo_art4 :
    ∀ (concurso firmaActa : Bool),
      evaluarConcursoPublicoChoferArt4 false concurso false firmaActa = .nuloSinFirmaFederacion := by
  intro concurso firmaActa
  rfl

theorem thm_extranjero_sin_carnet_no_habilitado_art5 :
    ∀ (rev reg : Bool),
      registroYHabilitacionExteriorArt5 rev reg true false = false := by
  intro rev reg
  unfold registroYHabilitacionExteriorArt5
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esInstitucionDerechoSocialArt1 true true = true ∧
    habilitadoChoferProfesionalArt2 true true true = true ∧
    habilitadoChoferProfesionalArt2 true false true = false ∧
    -- Frontera 4 categorías Art. 3: 3 / 4 / 5
    categoriaConIgualesDerechosArt3 .primeraCategoria 3 = false ∧
    categoriaConIgualesDerechosArt3 .primeraCategoria 4 = true ∧
    categoriaConIgualesDerechosArt3 .licenciaEspecial 5 = false ∧
    puedeEmplearComoChoferArt4 true = true ∧
    puedeEmplearComoChoferArt4 false = false ∧
    evaluarConcursoPublicoChoferArt4 true false false false = .exentoFuncionConfianza ∧
    evaluarConcursoPublicoChoferArt4 false true true true = .valido ∧
    evaluarConcursoPublicoChoferArt4 false true true false = .nuloSinFirmaFederacion ∧
    registroYHabilitacionExteriorArt5 true true true true = true ∧
    registroYHabilitacionExteriorArt5 true true true false = false ∧
    integraComisionSalarialArt6 true = true ∧
    sujetoAJornadaCodigoTrabajoArt7 true = true ∧
    leyVigentePrevalenteDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigentePrevalenteDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosChoferesProfesionales
