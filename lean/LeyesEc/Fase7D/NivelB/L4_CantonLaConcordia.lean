import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLaConcordia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón la Concordia**
(R.O. S. 219, 26 de noviembre de 2007; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-la-concordia`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLaConcordia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-la-concordia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20071126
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
  | santoDomingoDeLosTsachilas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive CriterioPrevalenteArt3 where
  | unidadDeLinderacion
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive CentroUrbanoAlcantarilladoArt4 where
  | laConcordia
  | villegas
  | monterrey
  | bocanaDelBua
  | laIndependencia
  | otroCentroAjeno
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT2 where
  | municipioQuininde
  | municipioLaConcordia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def anioPresupuestoAlcantarilladoArt4 : Nat := 2008
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩
def fechaPublicacionRODFU : Nat := 20071126

/-- Art. 1: creación del cantón La Concordia en Santo Domingo de los Tsáchilas subordinado al Estado. -/
def creacionCantonValidaArt1
    (prov : ProvinciaArt1) (subordinadoOrdenEstatal : Bool) : Bool :=
  match prov with
  | .santoDomingoDeLosTsachilas => subordinadoOrdenEstatal
  | .otraProvincia => false

/-- Art. 2: cabecera cantonal en la ciudad La Concordia. -/
def esCabeceraCantonalValidaArt2 (esCiudadLaConcordia : Bool) : Bool :=
  esCiudadLaConcordia

/-- Art. 3: prevalencia de unidades de linderación sobre coordenadas en caso de divergencia, salvo cuando la unidad sea la coordenada. -/
def criterioPrevalenteDivergenciaArt3 (unidadLinderacionEsCoordenada : Bool) : CriterioPrevalenteArt3 :=
  if unidadLinderacionEsCoordenada then .coordenadaGeografica else .unidadDeLinderacion

/-- Art. 4: financiamiento con cargo al PGE 2008 para alcantarillado pluvial y sanitario de 5 centros urbanos. -/
def procedePartidaAlcantarilladoPGEArt4
    (centro : CentroUrbanoAlcantarilladoArt4) (anioPGE : Nat) : Bool :=
  match centro with
  | .laConcordia | .villegas | .monterrey | .bocanaDelBua | .laIndependencia =>
      decide (anioPGE == anioPresupuestoAlcantarilladoArt4)
  | .otroCentroAjeno => false

/-- Disposición Transitoria Primera: convocatoria a elecciones por TSE en plazo de 90 días desde publicación en RO. -/
def convocatoriaTSEEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

/-- Disposición Transitoria Segunda: administración transitoria por Quinindé y traspaso integral de empresas, unidades educativas, vías, activos, pasivos, personal y contratos. -/
def municipioCompetenteYSubrogacionDT2
    (dignidadesElectas : Bool) (traspasaActivosPasivosYContratos : Bool) : Option MunicipioEncargadoDT2 :=
  if !dignidadesElectas then some .municipioQuininde
  else if traspasaActivosPasivosYContratos then some .municipioLaConcordia
  else none

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (2007-11-26). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón La Concordia perteneciente a la provincia Santo Domingo de los Tsáchilas."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designación de la ciudad La Concordia como cabecera cantonal."
    , funcionesAsociadas := ["esCabeceraCantonalValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Jurisdicción y linderación de 59 puntos, con regla de prevalencia de unidades de linderación sobre coordenadas."
    , funcionesAsociadas := ["criterioPrevalenteDivergenciaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación en el PGE 2008 para sistemas de alcantarillado pluvial y sanitario en La Concordia, Villegas, Monterrey, Bocana del Búa y La Independencia."
    , funcionesAsociadas := ["procedePartidaAlcantarilladoPGEArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria por el TSE a elecciones de Alcalde y Concejales en un plazo de 90 días desde la publicación en el RO."
    , funcionesAsociadas := ["convocatoriaTSEEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria por Quinindé y subrogación de empresas, unidades educativas, vías, activos, pasivos, personal y contratos."
    , funcionesAsociadas := ["municipioCompetenteYSubrogacionDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (26 de noviembre de 2007)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_tsachilas_art1 :
    ∀ (sub : Bool), creacionCantonValidaArt1 .otraProvincia sub = false := by
  intro sub
  rfl

theorem thm_partidas_pge_solo_2008_art4 :
    ∀ (c : CentroUrbanoAlcantarilladoArt4) (a : Nat),
      a ≠ 2008 → procedePartidaAlcantarilladoPGEArt4 c a = false := by
  intro c a ha
  cases c with
  | laConcordia | villegas | monterrey | bocanaDelBua | laIndependencia =>
      unfold procedePartidaAlcantarilladoPGEArt4 anioPresupuestoAlcantarilladoArt4
      simp [ha]
  | otroCentroAjeno => rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaTSEEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaTSEEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  have hnot : ¬ (d.valor ≤ 90) := by omega
  simp [hnot]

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
    creacionCantonValidaArt1 .santoDomingoDeLosTsachilas true = true ∧
    creacionCantonValidaArt1 .santoDomingoDeLosTsachilas false = false ∧
    esCabeceraCantonalValidaArt2 true = true ∧
    esCabeceraCantonalValidaArt2 false = false ∧
    criterioPrevalenteDivergenciaArt3 false = .unidadDeLinderacion ∧
    criterioPrevalenteDivergenciaArt3 true = .coordenadaGeografica ∧
    procedePartidaAlcantarilladoPGEArt4 .laConcordia 2007 = false ∧
    procedePartidaAlcantarilladoPGEArt4 .villegas 2008 = true ∧
    procedePartidaAlcantarilladoPGEArt4 .laIndependencia 2009 = false ∧
    procedePartidaAlcantarilladoPGEArt4 .otroCentroAjeno 2008 = false ∧
    convocatoriaTSEEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨91⟩ = false ∧
    municipioCompetenteYSubrogacionDT2 false false = some .municipioQuininde ∧
    municipioCompetenteYSubrogacionDT2 true true = some .municipioLaConcordia ∧
    municipioCompetenteYSubrogacionDT2 true false = none ∧
    leyVigenteDesdeRODFU true 20071125 = false ∧
    leyVigenteDesdeRODFU true 20071126 = true ∧
    leyVigenteDesdeRODFU true 20071127 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLaConcordia
