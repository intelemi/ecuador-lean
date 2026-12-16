import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_RegulacionDeLaProduccionYComercializacionDeCombusti

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Regulación de la Producción y Comercialización de Combustibles en el Ecuador**
(R.O. 793, 02-10-1995; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-3`, `disposicion-general-unica`, `disposicion-final-unica`).
- Modela la prohibición absoluta de uso de tetraetilo de plomo en gasolinas desde el 1 de julio de 1997 y la reducción
  paulatina previa (Art. 1), la prohibición de importación de combustibles con tetraetilo de plomo (Art. 2),
  la actualización obligatoria de normas de calidad INEN para gasolina sin plomo, diesel y desfogue de gases (Art. 3),
  el deber de tecnologías de menor impacto ambiental en modernización de refinerías (DG Única) y la vigencia/prevalencia (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_RegulacionDeLaProduccionYComercializacionDeCombusti

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-regulacion-de-la-produccion-y-comercializacion-de-combusti"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19951002
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-general-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio hidrocarburífero y ambiental
-- ============================================================================

inductive TipoCombustible where
  | gasolina
  | diesel
  deriving DecidableEq, Repr, BEq

inductive ActorCadenaHidrocarburos where
  | productor
  | comercializador
  | distribuidor
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Prohibición de tetraetilo de plomo en gasolinas desde el 1 de julio de 1997 (19970701)
def fechaProhibicionPlomoEnteraArt1 : Nat := 19970701

def preparacionGasolinaPermitidaArt1
    (fechaOperacion : FechaCalendario) (contieneTetraetiloPlomo enRebajaPaulatina : Bool) : Bool :=
  if fechaAEntero fechaOperacion < fechaProhibicionPlomoEnteraArt1 then
    if contieneTetraetiloPlomo then enRebajaPaulatina else true
  else
    !contieneTetraetiloPlomo

-- Art. 2: Prohibición absoluta de importar combustibles con tetraetilo de plomo
def importacionCombustiblePermitidaArt2 (_tipo : TipoCombustible) (contieneTetraetiloPlomo : Bool) : Bool :=
  !contieneTetraetiloPlomo

-- Art. 3: Sometimiento obligatorio a normas INEN (gasolina sin plomo, diesel y desfogue de gases)
def cumpleNormaTecnicaINENArt3
    (_actor : ActorCadenaHidrocarburos)
    (cumpleCalidadCombustibleINEN cumpleDesfogueGasesINEN : Bool) : Bool :=
  cumpleCalidadCombustibleINEN && cumpleDesfogueGasesINEN

-- Disposición General Única: Proyectos de adecuación/modernización de refinerías con tecnologías de menor impacto ambiental
def proyectoModernizacionRefineriaValidoDGU (adoptaTecnologiaMenorImpactoAmbiental : Bool) : Bool :=
  adoptaTecnologiaMenorImpactoAmbiental

-- Disposición Final Única: Vigencia desde promulgación en R.O. y prevalencia especial
def leyVigenteYPrevalenteDFU (promulgadaEnRO : Bool) (fechaActual fechaPromulgacionRO : Dias) : Bool :=
  promulgadaEnRO && decide (fechaPromulgacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Prohibición de tetraetilo de plomo en gasolinas a partir del 1 de julio de 1997 y reducción paulatina previa."
    , funcionesAsociadas := ["fechaProhibicionPlomoEnteraArt1", "preparacionGasolinaPermitidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de importación de combustibles que contengan tetraetilo de plomo."
    , funcionesAsociadas := ["importacionCombustiblePermitidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Actualización por el INEN de normas de calidad de gasolina sin plomo y diesel y requisitos mínimos de desfogue de gases."
    , funcionesAsociadas := ["cumpleNormaTecnicaINENArt3"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Obligación de adoptar alternativas tecnológicas que disminuyan el impacto ambiental en modernización de refinerías."
    , funcionesAsociadas := ["proyectoModernizacionRefineriaValidoDGU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter especial, vigencia desde promulgación en el Registro Oficial y prevalencia sobre otras normas opuestas."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_desde_julio_1997_prohibido_tetraetilo_plomo :
    ∀ (f : FechaCalendario) (reb : Bool),
      19970701 ≤ fechaAEntero f →
      preparacionGasolinaPermitidaArt1 f true reb = false := by
  intro f reb hf
  unfold preparacionGasolinaPermitidaArt1 fechaProhibicionPlomoEnteraArt1
  have hn : ¬(fechaAEntero f < 19970701) := Nat.not_lt.mpr hf
  simp [hn]

theorem thm_importacion_con_plomo_siempre_prohibida :
    ∀ (t : TipoCombustible),
      importacionCombustiblePermitidaArt2 t true = false := by
  intro t
  cases t <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera 1997-06-30 / 1997-07-01 / 1997-07-02
    preparacionGasolinaPermitidaArt1 ⟨1997, 6, 30⟩ true true = true ∧
    preparacionGasolinaPermitidaArt1 ⟨1997, 6, 30⟩ true false = false ∧
    preparacionGasolinaPermitidaArt1 ⟨1997, 7, 1⟩ true true = false ∧
    preparacionGasolinaPermitidaArt1 ⟨1997, 7, 1⟩ false false = true ∧
    preparacionGasolinaPermitidaArt1 ⟨1997, 7, 2⟩ true true = false ∧
    -- Art. 2, 3, DGU, DFU
    importacionCombustiblePermitidaArt2 .gasolina true = false ∧
    importacionCombustiblePermitidaArt2 .diesel false = true ∧
    cumpleNormaTecnicaINENArt3 .productor true true = true ∧
    cumpleNormaTecnicaINENArt3 .distribuidor true false = false ∧
    proyectoModernizacionRefineriaValidoDGU true = true ∧
    proyectoModernizacionRefineriaValidoDGU false = false ∧
    leyVigenteYPrevalenteDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_RegulacionDeLaProduccionYComercializacionDeCombusti
