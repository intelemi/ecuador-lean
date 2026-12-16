import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonGonzaloPizarro

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Gonzalo Pizarro**
(R.O. 507, 25 de agosto de 1986; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonGonzaloPizarro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-gonzalo-pizarro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19860825
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaGonzaloPizarroArt2 where
  | gonzaloPizarro
  | elDoradoDeCascales
  | lumbaqui
  | sanPedroDeLosCofanes
  | santaRosaDeSucumbios
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderoArt4 where
  | accidenteReferenciado
  | coordenadaComoUnidadLinderacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Napo"
def cabeceraCantonalArt1 : String := "El Dorado de Cascales"

def perteneceJurisdiccionArt2 (_p : ParroquiaGonzaloPizarroArt2) : Bool :=
  true

def dentroLimitesCantonArt3 (enPoligonoCardinales : Bool) : Bool :=
  enPoligonoCardinales

def criterioPrevalenteLinderoArt4 (coordenadaEsUnidadLinderacion : Bool) : CriterioLinderoArt4 :=
  if coordenadaEsUnidadLinderacion then .coordenadaComoUnidadLinderacion
  else .accidenteReferenciado

def percibeAsignacionDecreto1979Art5 (esMunicipioGonzaloPizarro : Bool) : Bool :=
  esMunicipioGonzaloPizarro

def plazoEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) (esTSE : Bool) : Bool :=
  esTSE && decide (diasDesdeVigencia.valor ≤ plazoEleccionesDT1.valor)

def autoridadTransitoriaNapoDT2 (autoridadesPosesionadas : Bool) : String :=
  if autoridadesPosesionadas then "Autoridades del cantón Gonzalo Pizarro"
  else "Autoridades de la Provincia del Napo"

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Gonzalo Pizarro en la provincia del Napo con cabecera en El Dorado de Cascales."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción de cinco parroquias: Gonzalo Pizarro, El Dorado de Cascales, Lumbaquí, San Pedro de los Cofanes y Santa Rosa de Sucumbíos."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites geográficos cardinales Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de accidentes referenciados sobre coordenadas, salvo cuando la coordenada es unidad de linderación."
    , funcionesAsociadas := ["criterioPrevalenteLinderoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de la asignación del Decreto Supremo s/n del 19 de noviembre de 1979 (R.O. 113)."
    , funcionesAsociadas := ["percibeAsignacionDecreto1979Art5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria de elecciones por el TSE en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoEleccionesDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal a cargo de la Provincia del Napo hasta posesión de autoridades."
    , funcionesAsociadas := ["autoridadTransitoriaNapoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_accidente_prevalece_por_defecto_art4 :
    criterioPrevalenteLinderoArt4 false = .accidenteReferenciado := by
  rfl

theorem thm_elecciones_fuera_90_dias_rechazadas_dt1 :
    ∀ (d : Dias) (esTSE : Bool),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d esTSE = false := by
  intro d esTSE hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoEleccionesDT1
  cases esTSE <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    provinciaCantonArt1 = "Napo" ∧
    cabeceraCantonalArt1 = "El Dorado de Cascales" ∧
    perteneceJurisdiccionArt2 .lumbaqui = true ∧
    dentroLimitesCantonArt3 true = true ∧
    criterioPrevalenteLinderoArt4 false = .accidenteReferenciado ∧
    criterioPrevalenteLinderoArt4 true = .coordenadaComoUnidadLinderacion ∧
    percibeAsignacionDecreto1979Art5 true = true ∧
    -- Frontera exacta 90 días DT1: 89 / 90 / 91
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ true = false ∧
    autoridadTransitoriaNapoDT2 false = "Autoridades de la Provincia del Napo" ∧
    autoridadTransitoriaNapoDT2 true = "Autoridades del cantón Gonzalo Pizarro" ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonGonzaloPizarro
