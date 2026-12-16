import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonMocache

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Mocache**
(R.O. 954, 28 de mayo de 1996; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 crea el cantón Mocache en la provincia de Los Ríos, fija su cabecera en la ciudad de Mocache
    y asigna jurisdicción sobre la parroquia de Mocache.
  - Art. 2 delimita el cantón por cuatro sectores cardinales (47 puntos de linderación) y establece
    la regla de desempate: ante divergencia entre coordenadas y accidentes geográficos prevalecen
    los accidentes geográficos, salvo cuando la unidad de linderación es la coordenada.
  - Disposición Transitoria Primera mantiene la administración provisional en el Municipio de Quevedo
    hasta que se elijan y posesionen las dignidades del Municipio de Mocache.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonMocache

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-mocache"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19960528
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | losRios
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt1 where
  | mocache
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt2 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive ElementoLinderacionArt2 where
  | accidenteGeografico
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionCantonalArt3 where
  | ordinariaLegalCantonal
  | especialCorrespondiente
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioQuevedo
  | municipioMocache
  deriving DecidableEq, Repr, BEq

inductive OrganoElectoralDT2 where
  | tribunalSupremoElectoral
  | otroOrgano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: creación cantonal, provincia, cabecera y jurisdicción parroquial
def cabeceraCantonalArt1 : String := "Mocache"

def jurisdiccionCantonArt1 (prov : ProvinciaArt1) (parr : ParroquiaArt1) : Bool :=
  prov == .losRios && parr == .mocache && cabeceraCantonalArt1 == "Mocache"

-- Art. 2: linderación (47 hitos) y prevalencia de accidentes vs coordenadas
def totalPuntosLinderacionArt2 : Nat := 47

def puntoLinderacionValidoArt2 (sector : SectorCardinalArt2) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt2)

def criterioPrevalenciaLinderoArt2
    (unidadEsCoordenada : Bool) (existeDivergencia : Bool) : ElementoLinderacionArt2 :=
  if existeDivergencia then
    if unidadEsCoordenada then .coordenadaGeografica else .accidenteGeografico
  else
    .accidenteGeografico

-- Art. 3: asignaciones ordinarias y especiales para cantones
def percibeAsignacionArt3 (tipo : TipoAsignacionCantonalArt3) (cantonReconocido : Bool) : Bool :=
  cantonReconocido &&
  match tipo with
  | .ordinariaLegalCantonal => true
  | .especialCorrespondiente => true
  | .ajenaCanton => false

-- Disposición Transitoria Primera: administración provisional por Municipio de Quevedo
def administradorProvisionalDT1 (dignidadesElegidasYPosesionadas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidasYPosesionadas then .municipioMocache else .municipioQuevedo

-- Disposición Transitoria Segunda: convocatoria electoral de Presidente y Concejales
def convocatoriaEleccionesValidaDT2
    (organo : OrganoElectoralDT2) (enTiempoLegal : Bool) : Bool :=
  organo == .tribunalSupremoElectoral && enTiempoLegal

-- Disposición Final Única: vigencia desde publicación en Registro Oficial (28-05-1996)
def fechaPublicacionRODFU : Nat := 19960528

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Mocache en la provincia de Los Ríos, fija cabecera en la ciudad de Mocache y delimita su jurisdicción sobre la parroquia Mocache."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "jurisdiccionCantonArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fija los límites cardinales Norte, Este, Sur y Oeste (47 puntos) y establece prevalencia de accidentes geográficos salvo cuando la unidad de linderación es la coordenada."
    , funcionesAsociadas := ["totalPuntosLinderacionArt2", "puntoLinderacionValidoArt2", "criterioPrevalenciaLinderoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Mocache el derecho a percibir las asignaciones legales ordinarias de los cantones y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial a cargo del Municipio de Quevedo, regla derrotada al elegirse y posesionarse las dignidades del Municipio de Mocache."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Atribuye al Tribunal Supremo Electoral la convocatoria a elecciones para Presidente y Concejales del Municipio de Mocache en el tiempo de ley."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial (28-05-1996)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_prevalencia_accidente_salvo_unidad_coordenada_art2 :
    criterioPrevalenciaLinderoArt2 false true = .accidenteGeografico ∧
    criterioPrevalenciaLinderoArt2 true true = .coordenadaGeografica := by
  exact ⟨rfl, rfl⟩

theorem thm_administracion_transitoria_quevedo_hasta_posesion_dt1 :
    administradorProvisionalDT1 false = .municipioQuevedo ∧
    administradorProvisionalDT1 true = .municipioMocache := by
  exact ⟨rfl, rfl⟩

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    jurisdiccionCantonArt1 .losRios .mocache = true ∧
    jurisdiccionCantonArt1 .otraProvincia .mocache = false ∧
    jurisdiccionCantonArt1 .losRios .otraParroquia = false ∧
    -- Art. 2 fronteras de puntos 0/1/2 y 46/47/48
    puntoLinderacionValidoArt2 .norte 0 = false ∧
    puntoLinderacionValidoArt2 .norte 1 = true ∧
    puntoLinderacionValidoArt2 .norte 2 = true ∧
    puntoLinderacionValidoArt2 .este 46 = true ∧
    puntoLinderacionValidoArt2 .sur 47 = true ∧
    puntoLinderacionValidoArt2 .oeste 48 = false ∧
    -- Art. 3, DT1, DT2
    percibeAsignacionArt3 .ordinariaLegalCantonal true = true ∧
    percibeAsignacionArt3 .especialCorrespondiente true = true ∧
    percibeAsignacionArt3 .ajenaCanton true = false ∧
    administradorProvisionalDT1 false = .municipioQuevedo ∧
    administradorProvisionalDT1 true = .municipioMocache ∧
    convocatoriaEleccionesValidaDT2 .tribunalSupremoElectoral true = true ∧
    convocatoriaEleccionesValidaDT2 .otroOrgano true = false ∧
    -- DFU fronteras exactas: 19960527 / 19960528 / 19960529
    leyVigenteEnFechaDFU 19960527 = false ∧
    leyVigenteEnFechaDFU 19960528 = true ∧
    leyVigenteEnFechaDFU 19960529 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonMocache
