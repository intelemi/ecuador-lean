import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSanPedroDeHuaca

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón San Pedro de Huaca**
(R.O. 838, 8 de diciembre de 1995; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSanPedroDeHuaca

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-san-pedro-de-huaca"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19951208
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
  | carchi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | huaca
  | mariscalSucre
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | asignacionCantonesProvincia
  | especialAsignada
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive GestorContinuidadDT2 where
  | municipioTulcanYConsejoCarchi
  | autoridadesSanPedroDeHuaca
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Huaca"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .carchi && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .huaca | .mariscalSucre | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 30

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .asignacionCantonesProvincia | .especialAsignada => true
  | .ajenaCanton => false

def convocatoriaEleccionesNacionalesDT1 (esTSE : Bool) (enFechaEleccionesNacionales : Bool) : Bool :=
  esTSE && enFechaEleccionesNacionales

def gestorTransitorioDT2 (autoridadesEnEjercicio : Bool) : GestorContinuidadDT2 :=
  if autoridadesEnEjercicio then .autoridadesSanPedroDeHuaca else .municipioTulcanYConsejoCarchi

def gestionesPuedenSuspenderseDT2 (_autoridadesEnEjercicio : Bool) : Bool := false

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón San Pedro de Huaca en la provincia del Carchi con cabecera cantonal denominada Huaca."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna jurisdicción sobre la parroquia Huaca, Mariscal Sucre y las que posteriormente se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimita los sectores Norte, Este, Sur y Oeste del cantón San Pedro de Huaca mediante 30 puntos."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce las asignaciones que por Ley corresponden a los cantones de la provincia y las especiales asignadas."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Dispone la convocatoria electoral por el Tribunal Supremo Electoral en la fecha de las próximas elecciones nacionales."
    , funcionesAsociadas := ["convocatoriaEleccionesNacionalesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Prohíbe suspender gestiones administrativas, fiscales y municipales, manteniéndolas en Tulcán y el Consejo Provincial del Carchi hasta la posesión."
    , funcionesAsociadas := ["gestorTransitorioDT2", "gestionesPuedenSuspenderseDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_continuidad_sin_suspension_dt2 :
    ∀ (ej : Bool), gestionesPuedenSuspenderseDT2 ej = false := by
  intro ej
  rfl

theorem thm_puntos_fuera_rango_invalidos_art3 :
    ∀ (s : SectorCardinalArt3) (p : Nat),
      (p = 0 ∨ p > totalPuntosLinderacionArt3) →
      puntoLinderoValidoArt3 s p = false := by
  intro s p hp
  unfold puntoLinderoValidoArt3
  cases s <;> rcases hp with rfl | hgt <;> simp [Nat.not_le_of_gt, *]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .carchi "Huaca" = true ∧
    parroquiaEnJurisdiccionArt2 .mariscalSucre = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 29/30/31
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 29 = true ∧
    puntoLinderoValidoArt3 .oeste 30 = true ∧
    puntoLinderoValidoArt3 .oeste 31 = false ∧
    percibeAsignacionArt4 .asignacionCantonesProvincia true = true ∧
    convocatoriaEleccionesNacionalesDT1 true true = true ∧
    gestorTransitorioDT2 false = .municipioTulcanYConsejoCarchi ∧
    gestorTransitorioDT2 true = .autoridadesSanPedroDeHuaca := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSanPedroDeHuaca
