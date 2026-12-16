import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasDelGuaya

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que Fija el Límite Territorial entre las Provincias del Guayas y Manabí en la Zona Denominada "Manga del Cura"**
(R.O. 994, Suplemento, 28-04-2017; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasDelGuaya

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-fija-el-limite-territorial-entre-las-provincias-del-guaya"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20170428
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaEcuador where
  | manabi
  | guayas
  | losRios
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderacionArt2 where
  | unidadLinderacion
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Incorporación de Manga del Cura a la provincia de Manabí y al cantón El Carmen
def perteneceJurisdiccionMangaDelCuraArt1 (prov : ProvinciaEcuador) (cantonEsElCarmen : Bool) : Bool :=
  match prov with
  | .manabi => cantonEsElCarmen
  | .guayas => false
  | .losRios => false

-- Art. 2: Límite Oeste-Este (embalse Daule Peripa / río Peripa hasta vértice Guayas-Los Ríos-Manabí),
-- cartografía IGM escala 1:50000 y prevalencia de unidades de linderación salvo cuando la unidad es coordenada
def escalaCartograficaBaseIGMArt2 : Nat := 50000

def cartografiaOficialValidaArt2 (escalaDenominador : Nat) (elaboradaPorIGM : Bool) : Bool :=
  elaboradaPorIGM && decide (escalaDenominador == escalaCartograficaBaseIGMArt2)

def criterioPrevalenteEnDivergenciaArt2 (unidadEsLaCoordenada : Bool) : CriterioLinderacionArt2 :=
  if unidadEsLaCoordenada then .coordenadaGeografica
  else .unidadLinderacion

-- Disposición Transitoria Primera: traspaso de organismos estatales, estabilidad de servidores y continuidad de servicios
def transicionInstitucionalValidaDT1
    (pasoAManabiElCarmen transfirioRecursos garantizoEstabilidadServidores garantizoServiciosIninterrumpidos : Bool) : Bool :=
  pasoAManabiElCarmen && transfirioRecursos && garantizoEstabilidadServidores && garantizoServiciosIninterrumpidos

-- Disposición Transitoria Segunda: plazo de 60 días para que el INEC entregue información al Ministerio de Finanzas
def plazoInecDiasDT2 : Dias := ⟨60⟩

def entregaInfoInecEnPlazoDT2 (diasDesdePublicacion : Dias) (esINEC : Bool) : Bool :=
  esINEC && decide (diasDesdePublicacion.valor ≤ plazoInecDiasDT2.valor)

-- Disposición Reformatoria Única: límite sur del cantón El Carmen remite al Art. 2
def limiteSurElCarmenRemiteArt2DRU (aplicaDecreto079Reformado : Bool) : Bool :=
  aplicaDecreto079Reformado

-- Disposición Derogatoria Única: derogación de normas contrarias por definición de límites Guayas-Manabí
def normaContrariaDerogadaDDU (contravieneDefinicionLimites : Bool) : Bool :=
  contravieneDefinicionLimites

-- Disposición Final Única: vigencia desde publicación en R.O. (2017-04-28)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2017, 4, 28⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Incorporación de la zona denominada Manga del Cura a la jurisdicción de la provincia de Manabí y del cantón El Carmen."
    , funcionesAsociadas := ["perteneceJurisdiccionMangaDelCuraArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Fijación del límite territorial Guayas-Manabí (Oeste-Este por embalse Daule Peripa y río Peripa hasta vértice tripartito, cartografía IGM 1:50000) con prevalencia de unidades de linderación derrotada cuando la unidad sea coordenada."
    , funcionesAsociadas := ["escalaCartograficaBaseIGMArt2", "cartografiaOficialValidaArt2", "criterioPrevalenteEnDivergenciaArt2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Traspaso de organismos públicos a Manabí y El Carmen, transferencia de recursos, garantía de estabilidad de servidores públicos y provisión ininterrumpida de servicios."
    , funcionesAsociadas := ["transicionInstitucionalValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la publicación para que el INEC proporcione información al Ministerio de Finanzas conforme al Art. 193 COOTAD."
    , funcionesAsociadas := ["plazoInecDiasDT2", "entregaInfoInecEnPlazoDT2"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Sustitución del inciso segundo del Art. 3 del Decreto No. 079 (creación del cantón El Carmen) remitiendo su límite sur al Art. 2 de esta Ley."
    , funcionesAsociadas := ["limiteSurElCarmenRemiteArt2DRU"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de todas las disposiciones legales y reglamentarias contrarias a la definición de límites entre Guayas y Manabí."
    , funcionesAsociadas := ["normaContrariaDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (28 de abril de 2017)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_guayas_excluida_jurisdiccion_art1 :
    ∀ (elCarmen : Bool),
      perteneceJurisdiccionMangaDelCuraArt1 .guayas elCarmen = false := by
  intro elCarmen
  rfl

theorem thm_inec_fuera_de_60_dias_incumple_dt2 :
    ∀ (d : Dias) (esInec : Bool),
      d.valor > 60 →
      entregaInfoInecEnPlazoDT2 d esInec = false := by
  intro d esInec hd
  unfold entregaInfoInecEnPlazoDT2 plazoInecDiasDT2
  cases esInec with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hd]

theorem thm_unidad_linderacion_prevalece_por_defecto_art2 :
    criterioPrevalenteEnDivergenciaArt2 false = .unidadLinderacion ∧
    criterioPrevalenteEnDivergenciaArt2 true = .coordenadaGeografica := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceJurisdiccionMangaDelCuraArt1 .manabi true = true ∧
    perteneceJurisdiccionMangaDelCuraArt1 .guayas true = false ∧
    -- Art. 2 escala 49999/50000/50001
    cartografiaOficialValidaArt2 49999 true = false ∧
    cartografiaOficialValidaArt2 50000 true = true ∧
    cartografiaOficialValidaArt2 50001 true = false ∧
    criterioPrevalenteEnDivergenciaArt2 false = .unidadLinderacion ∧
    criterioPrevalenteEnDivergenciaArt2 true = .coordenadaGeografica ∧
    -- DT1, DT2 (59/60/61 días), DRU, DDU, DFU
    transicionInstitucionalValidaDT1 true true true true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨59⟩ true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨60⟩ true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨61⟩ true = false ∧
    limiteSurElCarmenRemiteArt2DRU true = true ∧
    normaContrariaDerogadaDDU true = true ∧
    leyVigenteEnFechaDFU ⟨2017, 4, 27⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2017, 4, 28⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2017, 4, 29⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasDelGuaya
