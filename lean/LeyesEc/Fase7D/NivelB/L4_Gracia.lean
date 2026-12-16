import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Gracia

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Gracia**
(R.O. 183, 30 DE SEPTIEMBRE DE 1976; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_Gracia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-gracia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19760930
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

inductive ModalidadGraciaArt1 where
  | perdonPena
  | conmutacionPena
  | rebajaPena
  deriving DecidableEq, Repr, BEq

inductive NaturalezaDelitoArt2 where
  | porOrdenFuncionEjecutiva
  | contraHaciendaPublica
  | otroDelitoComun
  deriving DecidableEq, Repr, BEq

inductive TipoPenaArt5 where
  | reclusion
  | prision
  deriving DecidableEq, Repr, BEq

inductive TribunalDictamenArt5 where
  | corteSuprema
  | corteSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def solicitudGraciaAdmisibleArt1
    (_m : ModalidadGraciaArt1) (peticionEscritaPresidente sentenciaEjecutoriada : Bool) : Bool :=
  peticionEscritaPresidente && sentenciaEjecutoriada

def delitoExcluidoDeGraciaArt2 (d : NaturalezaDelitoArt2) : Bool :=
  match d with
  | .porOrdenFuncionEjecutiva => true
  | .contraHaciendaPublica => true
  | .otroDelitoComun => false

def cumpleDetencionYConductaArt3
    (detenidoEnEstablecimientoPenitenciario malaConductaPosterior : Bool) : Bool :=
  detenidoEnEstablecimientoPenitenciario && !malaConductaPosterior

def expedienteCompletoMinistroArt4
    (remitidoPorMinistroGobierno procesoJudicialConInformeJuez
     informeInstitutoCriminologia certificadosDetencionYConducta : Bool) : Bool :=
  remitidoPorMinistroGobierno && procesoJudicialConInformeJuez &&
  informeInstitutoCriminologia && certificadosDetencionYConducta

def tribunalCompetenteDictamenArt5 (tp : TipoPenaArt5) : TribunalDictamenArt5 :=
  match tp with
  | .reclusion => .corteSuprema
  | .prision => .corteSuperior

def puedePresidenteOtorgarGraciaArt6
    (delito : NaturalezaDelitoArt2)
    (cumpleArt1 cumpleArt3 cumpleArt4 dictamenFavorableTribunal acuerdoPresidencial : Bool) : Bool :=
  !delitoExcluidoDeGraciaArt2 delito &&
  cumpleArt1 && cumpleArt3 && cumpleArt4 &&
  dictamenFavorableTribunal && acuerdoPresidencial

def plazoReintentoAniosArt7 : Anios := ⟨1⟩

def procedeNuevaSolicitudTrasNegativaArt7
    (nuevaCausalOPruebaNoComprobada : Bool)
    (aniosAdicionalesCumplidos : Anios) (conductaEjemplar : Bool) : Bool :=
  nuevaCausalOPruebaNoComprobada ||
  (conductaEjemplar && decide (aniosAdicionalesCumplidos.valor ≥ plazoReintentoAniosArt7.valor))

def leyVigenteCodificacionDFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ejercicio del derecho de gracia (perdón, conmutación o rebaja) previa petición escrita al Presidente tras sentencia ejecutoriada."
    , funcionesAsociadas := ["solicitudGraciaAdmisibleArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prohibición de gracia para delitos cometidos por orden del Ejecutivo o contra la Hacienda Pública."
    , funcionesAsociadas := ["delitoExcluidoDeGraciaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exigencia de detención penitenciaria efectiva y ausencia de mala conducta posterior al delito."
    , funcionesAsociadas := ["cumpleDetencionYConductaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Tramitación por Ministro de Gobierno recabando proceso, informe judicial, informe criminológico y certificados penitenciarios."
    , funcionesAsociadas := ["expedienteCompletoMinistroArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Competencia de dictamen razonado: Corte Suprema para delitos de reclusión y Corte Superior para prisión."
    , funcionesAsociadas := ["tribunalCompetenteDictamenArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento presidencial condicionado al dictamen favorable del tribunal correspondiente y publicación de resolución."
    , funcionesAsociadas := ["puedePresidenteOtorgarGraciaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Requisitos para reiterar petición negada: nueva causal/prueba o al menos 1 año adicional de pena con conducta ejemplar."
    , funcionesAsociadas := ["plazoReintentoAniosArt7", "procedeNuevaSolicitudTrasNegativaArt7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Fuerza obligatoria de la codificación y publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteCodificacionDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_delitos_excluidos_nunca_reciben_gracia_art2_art6 :
    ∀ (d : NaturalezaDelitoArt2) (c1 c3 c4 df ac : Bool),
      d ≠ .otroDelitoComun →
      puedePresidenteOtorgarGraciaArt6 d c1 c3 c4 df ac = false := by
  intro d c1 c3 c4 df ac hd
  cases d with
  | porOrdenFuncionEjecutiva => rfl
  | contraHaciendaPublica => rfl
  | otroDelitoComun => exact False.elim (hd rfl)

theorem thm_mala_conducta_impide_gracia_art3 :
    ∀ (det : Bool),
      cumpleDetencionYConductaArt3 det true = false := by
  intro det
  cases det <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    solicitudGraciaAdmisibleArt1 .conmutacionPena true true = true ∧
    solicitudGraciaAdmisibleArt1 .perdonPena true false = false ∧
    delitoExcluidoDeGraciaArt2 .contraHaciendaPublica = true ∧
    delitoExcluidoDeGraciaArt2 .otroDelitoComun = false ∧
    cumpleDetencionYConductaArt3 true false = true ∧
    cumpleDetencionYConductaArt3 false false = false ∧
    expedienteCompletoMinistroArt4 true true true true = true ∧
    tribunalCompetenteDictamenArt5 .reclusion = .corteSuprema ∧
    tribunalCompetenteDictamenArt5 .prision = .corteSuperior ∧
    puedePresidenteOtorgarGraciaArt6 .otroDelitoComun true true true true true = true ∧
    puedePresidenteOtorgarGraciaArt6 .otroDelitoComun true true true false true = false ∧
    -- Frontera exacta 1 año adicional Art. 7: 0 / 1 / 2
    procedeNuevaSolicitudTrasNegativaArt7 false ⟨0⟩ true = false ∧
    procedeNuevaSolicitudTrasNegativaArt7 false ⟨1⟩ true = true ∧
    procedeNuevaSolicitudTrasNegativaArt7 false ⟨2⟩ true = true ∧
    procedeNuevaSolicitudTrasNegativaArt7 true ⟨0⟩ false = true ∧
    leyVigenteCodificacionDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteCodificacionDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Gracia
