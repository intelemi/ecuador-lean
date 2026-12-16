import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonGeneralAntonioElizalde

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón General Antonio Elizalde**
(R.O. S. 618, 24-01-1995; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1`, `art-2`, `art-3`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda`).
- Modela la creación del cantón General Antonio Elizalde en el Guayas con cabecera en Bucay (Art. 1),
  su jurisdicción presente y futura (Art. 2), sus linderos geográficos cardinales con distancia de tramo oeste de 2.200 m
  y segmento norte de 1.450 m (Art. 3), la continuidad administrativa transitoria a cargo de Milagro y Guayas (DT 1ª)
  y la percepción de asignaciones del FODESEC y rentas especiales (DT 2ª).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonGeneralAntonioElizalde

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-general-antonio-elizalde"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19950124
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial, transitorio y fiscal
-- ============================================================================

inductive ProvinciaElizalde where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaElizalde where
  | generalAntonioElizaldeBucay
  | futuraParroquiaCreadaEnCanton
  | parroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LinderoElizalde where
  | rioSanAntonioFortunaMiradorGualilla
  | rioLoroChaguangotoNorteRioChimbo
  | rioChimboHastaCarreteroSanPedro
  | carreteraSanPedroMatildeEstherSanAntonio
  deriving DecidableEq, Repr, BEq

inductive EntidadGestoraTransitoria where
  | autoridadesCantonMilagroYProvinciaGuayas
  | nuevasAutoridadesElectasElizalde
  | otraEntidad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia del Guayas; cabecera: General Antonio Elizalde (BUCAY)
def perteneceAProvinciaElizaldeArt1 (prov : ProvinciaElizalde) : Bool :=
  prov == .guayas

def esCabeceraBucayArt1 (p : ParroquiaElizalde) : Bool :=
  p == .generalAntonioElizaldeBucay

-- Art. 2: Jurisdicción comprende la actual parroquia y las que se crearen en el futuro
def integraJurisdiccionElizaldeArt2 (p : ParroquiaElizalde) : Bool :=
  match p with
  | .generalAntonioElizaldeBucay => true
  | .futuraParroquiaCreadaEnCanton => true
  | .parroquiaAjena => false

-- Art. 3: Linderos cardinales (incluye distancias de referencia 1450 m en río San Antonio y 2200 m al SE de Matilde Esther)
def distanciaReferenciaPunto1MetrosArt3 : Nat := 1450
def distanciaReferenciaPunto16MetrosArt3 : Nat := 2200

def linderoCardinalElizaldeArt3 (dir : PuntoCardinal) : LinderoElizalde :=
  match dir with
  | .norte => .rioSanAntonioFortunaMiradorGualilla
  | .este => .rioLoroChaguangotoNorteRioChimbo
  | .sur => .rioChimboHastaCarreteroSanPedro
  | .oeste => .carreteraSanPedroMatildeEstherSanAntonio

def verificaPuntoReferenciaGeodesicoArt3 (dir : PuntoCardinal) (distMetros : Nat) : Bool :=
  match dir with
  | .norte => decide (distMetros = distanciaReferenciaPunto1MetrosArt3)
  | .oeste => decide (distMetros = distanciaReferenciaPunto16MetrosArt3)
  | _ => true

-- Disposición Transitoria Primera: Continuidad por Milagro y Guayas hasta posesión de nuevas autoridades
def entidadCompetenteTransitoriaDT1 (nuevasAutoridadesPosesionadas : Bool) : EntidadGestoraTransitoria :=
  if nuevasAutoridadesPosesionadas then
    .nuevasAutoridadesElectasElizalde
  else
    .autoridadesCantonMilagroYProvinciaGuayas

def gestionNoSeSuspendeDT1 (ent : EntidadGestoraTransitoria) (nuevasPosesionadas : Bool) : Bool :=
  entidadCompetenteTransitoriaDT1 nuevasPosesionadas == ent

-- Disposición Transitoria Segunda: Percepción de recursos del FODESEC y rentas por leyes especiales
def percibeAsignacionesFODESEC_DT2
    (esCantonElizalde provieneFODESEC provieneLeyEspecial : Bool) : Bool :=
  esCantonElizalde && (provieneFODESEC || provieneLeyEspecial)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón General Antonio Elizalde en la provincia del Guayas con cabecera en Bucay."
    , funcionesAsociadas := ["perteneceAProvinciaElizaldeArt1", "esCabeceraBucayArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la parroquia actual y las que se crearen en el futuro."
    , funcionesAsociadas := ["integraJurisdiccionElizaldeArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Linderos cardinales del cantón General Antonio Elizalde y puntos geográficos de referencia (1450 m y 2200 m)."
    , funcionesAsociadas := ["distanciaReferenciaPunto1MetrosArt3", "distanciaReferenciaPunto16MetrosArt3", "linderoCardinalElizaldeArt3", "verificaPuntoReferenciaGeodesicoArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal por autoridades de Milagro y Guayas hasta posesión de autoridades electas."
    , funcionesAsociadas := ["entidadCompetenteTransitoriaDT1", "gestionNoSeSuspendeDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Habilitación de asignaciones del FODESEC y rentas establecidas por leyes especiales para el nuevo cantón."
    , funcionesAsociadas := ["percibeAsignacionesFODESEC_DT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_continuidad_transitoria_milagro_guayas :
    entidadCompetenteTransitoriaDT1 false = .autoridadesCantonMilagroYProvinciaGuayas ∧
    entidadCompetenteTransitoriaDT1 true = .nuevasAutoridadesElectasElizalde := by
  exact ⟨rfl, rfl⟩

theorem thm_punto1_exacto_1450m :
    ∀ (d : Nat),
      verificaPuntoReferenciaGeodesicoArt3 .norte d = true ↔ d = 1450 := by
  intro d
  unfold verificaPuntoReferenciaGeodesicoArt3 distanciaReferenciaPunto1MetrosArt3
  simp

theorem thm_punto16_exacto_2200m :
    ∀ (d : Nat),
      verificaPuntoReferenciaGeodesicoArt3 .oeste d = true ↔ d = 2200 := by
  intro d
  unfold verificaPuntoReferenciaGeodesicoArt3 distanciaReferenciaPunto16MetrosArt3
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaElizaldeArt1 .guayas = true ∧
    perteneceAProvinciaElizaldeArt1 .otraProvincia = false ∧
    esCabeceraBucayArt1 .generalAntonioElizaldeBucay = true ∧
    integraJurisdiccionElizaldeArt2 .futuraParroquiaCreadaEnCanton = true ∧
    integraJurisdiccionElizaldeArt2 .parroquiaAjena = false ∧
    linderoCardinalElizaldeArt3 .sur = .rioChimboHastaCarreteroSanPedro ∧
    verificaPuntoReferenciaGeodesicoArt3 .norte 1449 = false ∧
    verificaPuntoReferenciaGeodesicoArt3 .norte 1450 = true ∧
    verificaPuntoReferenciaGeodesicoArt3 .norte 1451 = false ∧
    verificaPuntoReferenciaGeodesicoArt3 .oeste 2199 = false ∧
    verificaPuntoReferenciaGeodesicoArt3 .oeste 2200 = true ∧
    verificaPuntoReferenciaGeodesicoArt3 .oeste 2201 = false ∧
    gestionNoSeSuspendeDT1 .autoridadesCantonMilagroYProvinciaGuayas false = true ∧
    gestionNoSeSuspendeDT1 .nuevasAutoridadesElectasElizalde true = true ∧
    gestionNoSeSuspendeDT1 .otraEntidad false = false ∧
    percibeAsignacionesFODESEC_DT2 true true false = true ∧
    percibeAsignacionesFODESEC_DT2 true false false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonGeneralAntonioElizalde
