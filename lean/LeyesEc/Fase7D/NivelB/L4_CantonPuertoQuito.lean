import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPuertoQuito

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Puerto Quito**
(R.O. 916, 1 de abril de 1996; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPuertoQuito

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-puerto-quito"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19960401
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

inductive PoblacionIntegranteArt2 where
  | laAbundancia
  | veinticuatroDeMayo
  | sanCarlos
  | agrupacionLosRios
  | tresDeEnero
  | buenosAires
  | ajenaParroquia
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | asignacionLegalCantonal
  | ajenaLey
  deriving DecidableEq, Repr, BEq

inductive GestorContinuidadDT2 where
  | sanMiguelDeLosBancosYConsejoPichincha
  | autoridadesPuertoQuito
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def sedeCantonalArt1 : String := "Puerto Quito"

def creacionCantonValidaArt1 (sede : String) : Bool :=
  sede == sedeCantonalArt1

def superficieAproxKm2Art2 : Nat := 593

def poblacionYSuperficieTerritorialArt2 (p : PoblacionIntegranteArt2) (km2Declarado : Nat) : Bool :=
  km2Declarado == superficieAproxKm2Art2 &&
  match p with
  | .laAbundancia | .veinticuatroDeMayo | .sanCarlos
  | .agrupacionLosRios | .tresDeEnero | .buenosAires => true
  | .ajenaParroquia => false

def totalPuntosLinderacionArt3 : Nat := 54

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonReconocido : Bool) : Bool :=
  cantonReconocido &&
  match tipo with
  | .asignacionLegalCantonal => true
  | .ajenaLey => false

def plazoConvocatoriaEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (esTSE : Bool) (enProvinciaPichincha : Bool) (dias : Dias) : Bool :=
  esTSE && enProvinciaPichincha && decide (dias.valor ≤ plazoConvocatoriaEleccionesDT1.valor)

def gestorTransitorioDT2 (autoridadesEnEjercicio : Bool) : GestorContinuidadDT2 :=
  if autoridadesEnEjercicio then .autoridadesPuertoQuito else .sanMiguelDeLosBancosYConsejoPichincha

def gestionesPuedenSuspenderseDT2 (_autoridadesEnEjercicio : Bool) : Bool := false

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Puerto Quito con sede cantonal en la población de Puerto Quito."
    , funcionesAsociadas := ["sedeCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Determina el territorio parroquial de Puerto Quito, seis poblaciones integrantes y una extensión aproximada de 593 km²."
    , funcionesAsociadas := ["superficieAproxKm2Art2", "poblacionYSuperficieTerritorialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Establece los límites cardinales Norte, Este, Sur y Oeste del cantón Puerto Quito con 54 puntos de linderación."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Puerto Quito las asignaciones que por Ley le correspondan."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Ordena al Tribunal Supremo Electoral convocar a elecciones en la provincia de Pichincha en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Impide suspender gestiones administrativas, fiscales y municipales, manteniendo su atención en San Miguel de los Bancos y el Consejo Provincial de Pichincha hasta la posesión."
    , funcionesAsociadas := ["gestorTransitorioDT2", "gestionesPuedenSuspenderseDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_continuidad_gestiones_dt2 :
    ∀ (ej : Bool), gestionesPuedenSuspenderseDT2 ej = false := by
  intro ej
  rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaEleccionesEnPlazoDT1 true true d = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 "Puerto Quito" = true ∧
    -- Art. 2 fronteras exactas de superficie: 592 / 593 / 594 km²
    poblacionYSuperficieTerritorialArt2 .laAbundancia 592 = false ∧
    poblacionYSuperficieTerritorialArt2 .buenosAires 593 = true ∧
    poblacionYSuperficieTerritorialArt2 .sanCarlos 594 = false ∧
    poblacionYSuperficieTerritorialArt2 .ajenaParroquia 593 = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 53/54/55
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 53 = true ∧
    puntoLinderoValidoArt3 .oeste 54 = true ∧
    puntoLinderoValidoArt3 .oeste 55 = false ∧
    percibeAsignacionArt4 .asignacionLegalCantonal true = true ∧
    -- DT1 fronteras exactas: 89/90/91 días
    convocatoriaEleccionesEnPlazoDT1 true true ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 true true ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 true true ⟨91⟩ = false ∧
    gestorTransitorioDT2 false = .sanMiguelDeLosBancosYConsejoPichincha ∧
    gestorTransitorioDT2 true = .autoridadesPuertoQuito := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPuertoQuito
