import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonCarlosJulioArosemenaTola

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Carlos Julio Arosemena Tola**
(R.O. 378, 7 de agosto de 1998; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-carlos-julio-arosemena-tola`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonCarlosJulioArosemenaTola

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-carlos-julio-arosemena-tola"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19980807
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

inductive ProvinciaPertenenciaArt1 where
  | napo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaCantonArt2 where
  | carlosJulioArosemenaTola
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioAdministracionDT1 where
  | municipioTena
  | municipioCarlosJulioArosemenaTola
  | otroMunicipio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19980807

/-- Art. 1: creación en la provincia de Napo con cabecera en la ciudad de Carlos Julio Arosemena Tola. -/
def creacionCantonValidaArt1
    (prov : ProvinciaPertenenciaArt1) (cabeceraCiudadHomologa : Bool) : Bool :=
  match prov with
  | .napo => cabeceraCiudadHomologa
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre la parroquia Carlos Julio Arosemena Tola. -/
def enJurisdiccionCantonArt2 (p : ParroquiaCantonArt2) : Bool :=
  match p with
  | .carlosJulioArosemenaTola => true
  | .otraParroquiaAjena => false

/-- Art. 3: verificación de delimitación cardinal cerrada (polígono de puntos y coordenadas). -/
def limiteCardinalEstablecidoArt3 (punto : PuntoCardinalArt3) (cierraPoligono : Bool) : Bool :=
  match punto with
  | .norte | .este | .sur | .oeste => cierraPoligono

/-- Art. 4: percepción de asignaciones legales generales a cantones y especiales propias. -/
def percibeAsignacionesCantonalesArt4 (esAsignacionLegalCanton : Bool) (esAsignacionEspecial : Bool) : Bool :=
  esAsignacionLegalCanton || esAsignacionEspecial

/-- Disposición Transitoria Primera: administración provisional a cargo del Municipio de Tena hasta elección de autoridades. -/
def municipioCompetenteDT1 (autoridadesElectas : Bool) : MunicipioAdministracionDT1 :=
  if autoridadesElectas then .municipioCarlosJulioArosemenaTola else .municipioTena

/-- Disposición Transitoria Segunda: convocatoria a elecciones de Alcalde y concejales por el Presidente del TSE. -/
def convocatoriaEleccionesValidaDT2 (convocaPresidenteTSE : Bool) (enTiempoDeLey : Bool) : Bool :=
  convocaPresidenteTSE && enTiempoDeLey

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1998-08-07). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Carlos Julio Arosemena Tola en la provincia de Napo con cabecera en la ciudad del mismo nombre."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia Carlos Julio Arosemena Tola."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación territorial cardinal (Norte, Este, Sur y Oeste) del cantón con vértices geográficos."
    , funcionesAsociadas := ["limiteCardinalEstablecidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y asignaciones especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo del Municipio de Tena hasta la elección de autoridades de Arosemena Tola."
    , funcionesAsociadas := ["municipioCompetenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de Alcalde y concejales por el Presidente del Tribunal Supremo Electoral en el tiempo legal."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (7 de agosto de 1998)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_napo_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_transitoria_tena_antes_elecciones_dt1 :
    municipioCompetenteDT1 false = .municipioTena ∧
    municipioCompetenteDT1 true = .municipioCarlosJulioArosemenaTola := by
  decide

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
    creacionCantonValidaArt1 .napo true = true ∧
    creacionCantonValidaArt1 .napo false = false ∧
    enJurisdiccionCantonArt2 .carlosJulioArosemenaTola = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    limiteCardinalEstablecidoArt3 .norte true = true ∧
    limiteCardinalEstablecidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioCompetenteDT1 false = .municipioTena ∧
    municipioCompetenteDT1 true = .municipioCarlosJulioArosemenaTola ∧
    convocatoriaEleccionesValidaDT2 true true = true ∧
    convocatoriaEleccionesValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19980806 = false ∧
    leyVigenteDesdeRODFU true 19980807 = true ∧
    leyVigenteDesdeRODFU true 19980808 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonCarlosJulioArosemenaTola
