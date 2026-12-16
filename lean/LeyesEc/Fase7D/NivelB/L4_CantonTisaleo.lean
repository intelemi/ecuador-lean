import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonTisaleo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Tisaleo**
(R.O. 812, 17 de noviembre de 1987; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonTisaleo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-tisaleo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19871117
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
  | tungurahua
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ElementoJurisdiccionArt2 where
  | cabeceraCantonal
  | parroquiaFuturaCreada
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive ElementoLinderacionArt3 where
  | accidenteGeografico
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive FuenteAsignacionArt4 where
  | retencionAutomaticaPGE
  | inversionesPGE
  | fondoNacionalParticipaciones
  | fuenteAjena
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioAmbato
  | municipioTisaleo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Tisaleo"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .tungurahua && cabecera == cabeceraCantonalArt1

def integraJurisdiccionArt2 (elem : ElementoJurisdiccionArt2) : Bool :=
  match elem with
  | .cabeceraCantonal | .parroquiaFuturaCreada => true
  | .ajenaCanton => false

def escalaCartasIGMArt3 : Nat := 50000

def sectorYCartografiaValidaArt3 (sector : SectorCardinalArt3) (escalaDenominador : Nat) (usaNorteCuadriculaIGM : Bool) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    usaNorteCuadriculaIGM && escalaDenominador == escalaCartasIGMArt3

def criterioPrevalenciaLinderoArt3
    (unicaUnidadEsCoordenada : Bool) (existeDivergencia : Bool) : ElementoLinderacionArt3 :=
  if existeDivergencia then
    if unicaUnidadEsCoordenada then .coordenadaGeografica else .accidenteGeografico
  else
    .accidenteGeografico

def percibeAsignacionArt4 (fuente : FuenteAsignacionArt4) : Bool :=
  match fuente with
  | .retencionAutomaticaPGE | .inversionesPGE | .fondoNacionalParticipaciones => true
  | .fuenteAjena => false

def administradorProvisionalDT1 (dignidadesElegidas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidas then .municipioTisaleo else .municipioAmbato

def anioEleccionExtraordinariaDT2 : Nat := 1988

def facultadoTSEEleccionDT2 (esTSE : Bool) (anio : Nat) : Bool :=
  esTSE && anio == anioEleccionExtraordinariaDT2

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Tisaleo en la provincia de Tungurahua con cabecera cantonal en Tisaleo."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Comprende en la jurisdicción político-administrativa del cantón la cabecera cantonal y las parroquias que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites Norte, Este, Sur y Oeste sobre cartas IGM 1:50.000 (Norte de cuadrícula) y prevalencia de accidentes geográficos salvo unidad de coordenada."
    , funcionesAsociadas := ["escalaCartasIGMArt3", "sectorYCartografiaValidaArt3", "criterioPrevalenciaLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asigna al cantón Tisaleo recursos de retención automática e inversiones del PGE y del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial a cargo del Municipio de Ambato hasta que se elijan las dignidades del Municipio de Tisaleo."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Faculta por única vez al Tribunal Supremo Electoral para resolver las fechas de convocatoria y realización en 1988 de elecciones en Tisaleo."
    , funcionesAsociadas := ["anioEleccionExtraordinariaDT2", "facultadoTSEEleccionDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_prevalencia_accidente_salvo_coordenada_art3 :
    criterioPrevalenciaLinderoArt3 false true = .accidenteGeografico ∧
    criterioPrevalenciaLinderoArt3 true true = .coordenadaGeografica := by
  exact ⟨rfl, rfl⟩

theorem thm_administracion_ambato_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioAmbato ∧
    administradorProvisionalDT1 true = .municipioTisaleo := by
  exact ⟨rfl, rfl⟩

theorem thm_escala_igm_50000_art3 :
    ∀ (s : SectorCardinalArt3) (esc : Nat),
      esc ≠ 50000 → sectorYCartografiaValidaArt3 s esc true = false := by
  intro s esc hesc
  unfold sectorYCartografiaValidaArt3 escalaCartasIGMArt3
  cases s <;> simp [hesc]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .tungurahua "Tisaleo" = true ∧
    integraJurisdiccionArt2 .cabeceraCantonal = true ∧
    integraJurisdiccionArt2 .ajenaCanton = false ∧
    -- Art. 3 fronteras exactas de escala IGM: 49999 / 50000 / 50001
    sectorYCartografiaValidaArt3 .norte 49999 true = false ∧
    sectorYCartografiaValidaArt3 .este 50000 true = true ∧
    sectorYCartografiaValidaArt3 .sur 50001 true = false ∧
    percibeAsignacionArt4 .fondoNacionalParticipaciones = true ∧
    administradorProvisionalDT1 false = .municipioAmbato ∧
    -- DT2 fronteras exactas: 1987 / 1988 / 1989
    facultadoTSEEleccionDT2 true 1987 = false ∧
    facultadoTSEEleccionDT2 true 1988 = true ∧
    facultadoTSEEleccionDT2 true 1989 = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonTisaleo
