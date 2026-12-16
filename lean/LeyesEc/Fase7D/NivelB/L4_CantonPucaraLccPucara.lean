import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPucaraLccPucara

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pucará**
(R.O. 985, 25 de julio de 1988; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPucaraLccPucara

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pucara-lcc-pucara"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19880725
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | azuay
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioParroquialArt2 where
  | parroquiaPucaraActual
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive FuenteAsignacionArt4 where
  | retencionAutomaticaPGE
  | inversionesPGE
  | fondoNacionalParticipaciones
  | fuenteAjena
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioSantaIsabel
  | municipioPucara
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Pucará"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .azuay && cabecera == cabeceraCantonalArt1

def territorioEnJurisdiccionArt2 (terr : TerritorioParroquialArt2) : Bool :=
  match terr with
  | .parroquiaPucaraActual => true
  | .otroTerritorio => false

def sectorDelimitadoArt3 (sector : SectorCardinalArt3) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste => true

def percibeAsignacionArt4 (fuente : FuenteAsignacionArt4) : Bool :=
  match fuente with
  | .retencionAutomaticaPGE | .inversionesPGE | .fondoNacionalParticipaciones => true
  | .fuenteAjena => false

def administradorProvisionalDT1 (dignidadesElegidas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidas then .municipioPucara else .municipioSantaIsabel

def anioEleccionExtraordinariaDT2 : Nat := 1988

def facultadoTSEEleccionDT2 (esTSE : Bool) (anio : Nat) : Bool :=
  esTSE && anio == anioEleccionExtraordinariaDT2

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Pucará en la provincia del Azuay con cabecera cantonal en la ciudad de Pucará."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Delimita la jurisdicción político-administrativa del cantón Pucará al territorio actual de la parroquia homónima."
    , funcionesAsociadas := ["territorioEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites geográficos del cantón Pucará por los cuatro puntos cardinales (Norte, Este, Sur y Oeste)."
    , funcionesAsociadas := ["sectorDelimitadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asigna al cantón Pucará las rentas de retención automática e inversiones del Presupuesto General del Estado y del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración de la parroquia en el Municipio de Santa Isabel hasta que se elijan Presidente y Concejales de Pucará."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Faculta por única vez al Tribunal Supremo Electoral para fijar fechas de convocatoria y realización en 1988 de las elecciones de Pucará."
    , funcionesAsociadas := ["anioEleccionExtraordinariaDT2", "facultadoTSEEleccionDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_santa_isabel_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioSantaIsabel ∧
    administradorProvisionalDT1 true = .municipioPucara := by
  exact ⟨rfl, rfl⟩

theorem thm_facultad_tse_solo_1988_dt2 :
    ∀ (a : Nat), a ≠ 1988 → facultadoTSEEleccionDT2 true a = false := by
  intro a ha
  unfold facultadoTSEEleccionDT2 anioEleccionExtraordinariaDT2
  simp [ha]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .azuay "Pucará" = true ∧
    territorioEnJurisdiccionArt2 .parroquiaPucaraActual = true ∧
    territorioEnJurisdiccionArt2 .otroTerritorio = false ∧
    sectorDelimitadoArt3 .oeste = true ∧
    percibeAsignacionArt4 .fondoNacionalParticipaciones = true ∧
    percibeAsignacionArt4 .fuenteAjena = false ∧
    administradorProvisionalDT1 false = .municipioSantaIsabel ∧
    -- DT2 fronteras exactas: 1987 / 1988 / 1989
    facultadoTSEEleccionDT2 true 1987 = false ∧
    facultadoTSEEleccionDT2 true 1988 = true ∧
    facultadoTSEEleccionDT2 true 1989 = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPucaraLccPucara
