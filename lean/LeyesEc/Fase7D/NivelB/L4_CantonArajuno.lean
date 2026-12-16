import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonArajuno

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Arajuno**
(R.O. 996, 25 de julio de 1996; 9/9 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonArajuno

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (9/9 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-arajuno"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 9
  , fechaVigenciaDesde := 19960725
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
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaArajunoArt2 where
  | arajuno
  | curaray
  | creadaPosteriormente
  deriving DecidableEq, Repr, BEq

inductive LinderoArajunoArt3 where
  | norteYEsteCotonaShiripunoCononaco
  | surCurarayVillanoHuapunoArajuno
  | oesteArajunoCotona
  deriving DecidableEq, Repr, BEq

inductive FondoAmazonicoArt5 where
  | fondoEcodesarrolloRegionalLey010
  | fondoDesarrolloProvinciasAmazonicasLey122
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Pastaza"

def cabeceraCantonalArt1 (p : ParroquiaArajunoArt2) : Bool :=
  match p with
  | .arajuno => true
  | _ => false

def perteneceJurisdiccionArajunoArt2 (_p : ParroquiaArajunoArt2) : Bool :=
  true

def dentroLimitesCantonArt3 (_l : LinderoArajunoArt3) (enPoligono37Puntos : Bool) : Bool :=
  enPoligono37Puntos

def modificaLimitesColindantesArt4 (colindanteConArajuno : Bool) : Bool :=
  colindanteConArajuno

def percibeRentaAmazonicaArt5 (esCantonAmazonico : Bool) (_f : FondoAmazonicoArt5) : Bool :=
  esCantonAmazonico

def municipioEncargadoTransitorioDT1 (autoridadesElectasPosesionadas : Bool) : String :=
  if autoridadesElectasPosesionadas then "Municipio de Arajuno"
  else "Municipio de Pastaza"

def convocaEleccionesConcejalesDT2 (esTSE : Bool) (enPlazoLegal : Bool) : Bool :=
  esTSE && enPlazoLegal

def atiendeGestionTransitoriaDT3 (autoridadesPosesionadas : Bool) : String :=
  if autoridadesPosesionadas then "Autoridades del cantón Arajuno"
  else "Autoridades del cantón Pastaza"

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 9/9
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Arajuno en la provincia de Pastaza con cabecera cantonal Arajuno."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por las parroquias Arajuno, Curaray y las que se crearen."
    , funcionesAsociadas := ["perteneceJurisdiccionArajunoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación territorial Norte-Este, Sur y Oeste en 37 hitos hidrográficos y geográficos."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación correlativa de los límites de los cantones colindantes con Arajuno."
    , funcionesAsociadas := ["modificaLimitesColindantesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Participación proporcional en rentas de las leyes amazónicas 010 y 122."
    , funcionesAsociadas := ["percibeRentaAmazonicaArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del nuevo cantón a cargo del Municipio de Pastaza."
    , funcionesAsociadas := ["municipioEncargadoTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria de elecciones de Concejales por el TSE y duración hasta próximas elecciones generales."
    , funcionesAsociadas := ["convocaEleccionesConcejalesDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Continuidad de actividades administrativas, fiscales y municipales atendidas por el cantón Pastaza."
    , funcionesAsociadas := ["atiendeGestionTransitoriaDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_ambos_fondos_amazonicos_art5 :
    ∀ (f : FondoAmazonicoArt5),
      percibeRentaAmazonicaArt5 true f = true := by
  intro f
  rfl

theorem thm_transitorio_sin_posesion_pastaza_dt1 :
    municipioEncargadoTransitorioDT1 false = "Municipio de Pastaza" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    provinciaCantonArt1 = "Pastaza" ∧
    cabeceraCantonalArt1 .arajuno = true ∧
    cabeceraCantonalArt1 .curaray = false ∧
    perteneceJurisdiccionArajunoArt2 .curaray = true ∧
    dentroLimitesCantonArt3 .norteYEsteCotonaShiripunoCononaco true = true ∧
    modificaLimitesColindantesArt4 true = true ∧
    percibeRentaAmazonicaArt5 true .fondoEcodesarrolloRegionalLey010 = true ∧
    percibeRentaAmazonicaArt5 true .fondoDesarrolloProvinciasAmazonicasLey122 = true ∧
    municipioEncargadoTransitorioDT1 false = "Municipio de Pastaza" ∧
    municipioEncargadoTransitorioDT1 true = "Municipio de Arajuno" ∧
    convocaEleccionesConcejalesDT2 true true = true ∧
    atiendeGestionTransitoriaDT3 false = "Autoridades del cantón Pastaza" ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonArajuno
