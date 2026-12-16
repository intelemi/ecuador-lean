import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonNangaritza

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Nangaritza**
(R.O. 819, 26 de noviembre de 1987; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-nangaritza`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonNangaritza

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-nangaritza"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19871126
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | zamoraChinchipe
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt2 where
  | norte
  | esteLimitePeru
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderoArt3 where
  | accidenteReferencial
  | coordenadaGeograficaUnica
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioZamora
  | municipioNangaritza
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def anioEleccionesDT2 : Nat := 1988
def fechaPublicacionRODFU : Nat := 19871126

/-- Art. 1: creación del cantón Nangaritza en Zamora Chinchipe con cabecera en Guayzimi. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraGuayzimi : Bool) : Bool :=
  match prov with
  | .zamoraChinchipe => cabeceraGuayzimi
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre la cuenca hidrográfica del Nangaritza y sus límites cardinales (incluido el límite internacional con Perú al Este). -/
def enCuencaYLimitesArt2 (dentroCuencaNangaritza : Bool) (p : PuntoCardinalArt2) (respetaLimite : Bool) : Bool :=
  match p with
  | .norte | .esteLimitePeru | .sur | .oeste => dentroCuencaNangaritza && respetaLimite

/-- Art. 3: prevalencia de accidentes referenciales sobre coordenadas ante divergencia, salvo sitios cuya única unidad de linderación es la coordenada. -/
def criterioPrevalenteLinderoArt3 (unicaUnidadEsCoordenada : Bool) : CriterioLinderoArt3 :=
  if unicaUnidadEsCoordenada then .coordenadaGeograficaUnica else .accidenteReferencial

/-- Art. 4: asignaciones para Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones. -/
def percibeAsignacionesFNPArt4 (retencionAuto : Bool) (inversionFNP : Bool) : Bool :=
  retencionAuto || inversionFNP

/-- Disposición Transitoria Primera: administración provisional por el Municipio de Zamora hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioNangaritza else .municipioZamora

/-- Disposición Transitoria Segunda: facultad al TSE para convocar y realizar en 1988 las elecciones de Presidente del Concejo y Concejales. -/
def eleccionEnAnioLegalDT2 (facultadoTSE : Bool) (anioRealizacion : Nat) : Bool :=
  facultadoTSE && decide (anioRealizacion == anioEleccionesDT2)

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1987-11-26). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Nangaritza en la provincia de Zamora Chinchipe con cabecera cantonal en Guayzimi."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción sobre la cuenca hidrográfica del Nangaritza y sus límites cardinales, incluyendo el límite internacional al Este."
    , funcionesAsociadas := ["enCuencaYLimitesArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Prevalencia de accidentes referenciales sobre coordenadas ante divergencia, salvo cuando las coordenadas sean la única referencia."
    , funcionesAsociadas := ["criterioPrevalenteLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignaciones de Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionesFNPArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón por el Municipio de Zamora hasta elección de dignidades de Nangaritza."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad al TSE para convocar y realizar en 1988 las elecciones de Presidente del Concejo y Concejales."
    , funcionesAsociadas := ["eleccionEnAnioLegalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (26 de noviembre de 1987)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_zamora_chinchipe_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_elecciones_solo_1988_dt2 :
    ∀ (a : Nat), a ≠ 1988 → eleccionEnAnioLegalDT2 true a = false := by
  intro a ha
  unfold eleccionEnAnioLegalDT2 anioEleccionesDT2
  simp [ha]

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .zamoraChinchipe true = true ∧
    creacionCantonValidaArt1 .zamoraChinchipe false = false ∧
    enCuencaYLimitesArt2 true .esteLimitePeru true = true ∧
    enCuencaYLimitesArt2 false .norte true = false ∧
    criterioPrevalenteLinderoArt3 false = .accidenteReferencial ∧
    criterioPrevalenteLinderoArt3 true = .coordenadaGeograficaUnica ∧
    percibeAsignacionesFNPArt4 true false = true ∧
    percibeAsignacionesFNPArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioZamora ∧
    municipioAdministradorDT1 true = .municipioNangaritza ∧
    eleccionEnAnioLegalDT2 true 1987 = false ∧
    eleccionEnAnioLegalDT2 true 1988 = true ∧
    eleccionEnAnioLegalDT2 true 1989 = false ∧
    leyVigenteDesdeRODFU true 19871125 = false ∧
    leyVigenteDesdeRODFU true 19871126 = true ∧
    leyVigenteDesdeRODFU true 19871127 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonNangaritza
