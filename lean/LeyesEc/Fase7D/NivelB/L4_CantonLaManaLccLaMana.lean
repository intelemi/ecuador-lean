import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLaManaLccLaMana

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón la Maná**
(R.O. 438, 19 de mayo de 1986; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLaManaLccLaMana

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-la-mana-lcc-la-mana"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19860519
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

inductive ParroquiaLaMana where
  | laMana
  | guasaganda
  | pucayaco
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaLaMana where
  | autoridadesLaManaPosesionadas
  | autoridadesPujiliYCotopaxi
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia de Cotopaxi, cabecera parroquia La Maná
def esCabeceraCantonalCotopaxiArt1 (p : ParroquiaLaMana) (enCotopaxi : Bool) : Bool :=
  match p with
  | .laMana => enCotopaxi
  | _ => false

-- Art. 2: Jurisdicción (La Maná, Guasaganda, Pucayaco y las demás que se crearen) y límites Norte a Sur
def integraJurisdiccionLaManaArt2 (p : ParroquiaLaMana) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .laMana => true
  | .guasaganda => true
  | .pucayaco => true
  | .parroquiaNuevaCreada => creadaLegalmente

def linderoNorteASurLaManaArt2 : String :=
  "Confluencia ríos Rayo y Cochapamba, Cordillera de Esmeraldas, vértice Pucayacu, ríos Tonglo/Quindigua/Manguila, estero Pinela, carretera Quevedo-Latacunga, Chipe Hamburgo y río Calope"

-- Art. 3: Límites occidentales Quevedo-La Maná constituyen límites definitivos entre Los Ríos y Cotopaxi
def esLimiteProvincialDefinitivoLosRiosCotopaxiArt3 (esLimiteOccidentalQuevedoLaMana : Bool) : Bool :=
  esLimiteOccidentalQuevedoLaMana

-- Art. 4: Asignación Decreto 1979 + asignación por esta vez de 30'000.000 sucres del Fondo Nacional de Participaciones
def asignacionUnicaSucresArt4 : Nat := 30000000

def asignacionUnicaSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ asignacionUnicaSucresArt4)

-- Disposición Transitoria Primera: TSE convoca elecciones de Concejales en plazo de 90 días
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

-- Disposición Transitoria Segunda: continuidad administrativa por autoridades de Pujilí y Cotopaxi
def autoridadCompetenteTransitoriaDT2 (posesionadas : Bool) : AutoridadTransitoriaLaMana :=
  if posesionadas then .autoridadesLaManaPosesionadas
  else .autoridadesPujiliYCotopaxi

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón La Maná en la provincia de Cotopaxi con cabecera cantonal en la parroquia La Maná."
    , funcionesAsociadas := ["esCabeceraCantonalCotopaxiArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa (La Maná, Guasaganda, Pucayaco y las que se crearen) y fijación del lindero de Norte a Sur."
    , funcionesAsociadas := ["integraJurisdiccionLaManaArt2", "linderoNorteASurLaManaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Equiparación del límite occidental Quevedo-La Maná como límite definitivo entre las provincias de Los Ríos y Cotopaxi."
    , funcionesAsociadas := ["esLimiteProvincialDefinitivoLosRiosCotopaxiArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación por esta vez de treinta millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["asignacionUnicaSucresArt4", "asignacionUnicaSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el Tribunal Supremo Electoral convoque a elecciones de Concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de gestiones administrativas, fiscales y municipales atendidas por autoridades de Pujilí y Cotopaxi hasta posesión."
    , funcionesAsociadas := ["autoridadCompetenteTransitoriaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_parroquias_originarias_integradas_art2 :
    ∀ (b : Bool),
      integraJurisdiccionLaManaArt2 .laMana b = true ∧
      integraJurisdiccionLaManaArt2 .guasaganda b = true ∧
      integraJurisdiccionLaManaArt2 .pucayaco b = true := by
  intro b
  exact ⟨rfl, rfl, rfl⟩

theorem thm_convocatoria_fuera_de_90_dias_invalida_dt1 :
    ∀ (d : Dias),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalCotopaxiArt1 .laMana true = true ∧
    integraJurisdiccionLaManaArt2 .guasaganda false = true ∧
    integraJurisdiccionLaManaArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionLaManaArt2 .parroquiaNuevaCreada true = true ∧
    linderoNorteASurLaManaArt2.length > 0 ∧
    esLimiteProvincialDefinitivoLosRiosCotopaxiArt3 true = true ∧
    asignacionUnicaSuficienteSucresArt4 29999999 true = false ∧
    asignacionUnicaSuficienteSucresArt4 30000000 true = true ∧
    asignacionUnicaSuficienteSucresArt4 30000001 true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ = false ∧
    autoridadCompetenteTransitoriaDT2 false = .autoridadesPujiliYCotopaxi ∧
    autoridadCompetenteTransitoriaDT2 true = .autoridadesLaManaPosesionadas := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLaManaLccLaMana
