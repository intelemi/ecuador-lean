import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPalanda

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Palanda**
(R.O. 206, 2 de diciembre de 1997; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPalanda

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-palanda"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19971202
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
  | zamoraChinchipe
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | palanda
  | valladolid
  | elPorvenirDelCarmen
  | sanFranciscoDelVergel
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | oeste
  | sur
  deriving DecidableEq, Repr, BEq

inductive EnteGestorTransitorioDT2 where
  | cantonChinchipeYProvinciaZamora
  | municipioPalanda
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Palanda"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .zamoraChinchipe && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .palanda | .valladolid | .elPorvenirDelCarmen | .sanFranciscoDelVergel | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 12

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .oeste | .sur =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def plazoConvocatoriaEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEnPlazoDT1 (diasDesdeVigencia : Dias) (esTSE : Bool) : Bool :=
  esTSE && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDT1.valor)

def gestorContinuidadDT2 (autoridadesPosesionadas : Bool) : EnteGestorTransitorioDT2 :=
  if autoridadesPosesionadas then .municipioPalanda else .cantonChinchipeYProvinciaZamora

def gestionesPuedenSuspenderseDT2 (_autoridadesPosesionadas : Bool) : Bool := false

def fechaPublicacionRODFU : Nat := 19971202

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Palanda en la provincia de Zamora Chinchipe con cabecera cantonal en Palanda."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna jurisdicción sobre Palanda, Valladolid, El Porvenir del Carmen, San Francisco del Vergel y las que se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los linderos cardinales Norte, Este, Oeste y Sur del cantón Palanda mediante 12 puntos geodésicos y accidentes naturales."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Ordena al Tribunal Supremo Electoral convocar a elecciones de Alcalde y Concejales en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDT1", "convocatoriaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Prohíbe suspender gestiones administrativas, fiscales y municipales, manteniéndolas a cargo de Chinchipe hasta la posesión de autoridades de Palanda."
    , funcionesAsociadas := ["gestorContinuidadDT2", "gestionesPuedenSuspenderseDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la entrada en vigencia de la Ley desde su publicación en el Registro Oficial (02-12-1997)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_continuidad_sin_suspension_dt2 :
    ∀ (pos : Bool), gestionesPuedenSuspenderseDT2 pos = false := by
  intro pos
  rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaEnPlazoDT1 d true = false := by
  intro d hd
  unfold convocatoriaEnPlazoDT1 plazoConvocatoriaEleccionesDT1
  simp [Nat.not_le_of_gt hd]

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .zamoraChinchipe "Palanda" = true ∧
    parroquiaEnJurisdiccionArt2 .sanFranciscoDelVergel = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 11/12/13
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .oeste 11 = true ∧
    puntoLinderoValidoArt3 .sur 12 = true ∧
    puntoLinderoValidoArt3 .sur 13 = false ∧
    -- DT1 fronteras exactas: 89/90/91 días
    convocatoriaEnPlazoDT1 ⟨89⟩ true = true ∧
    convocatoriaEnPlazoDT1 ⟨90⟩ true = true ∧
    convocatoriaEnPlazoDT1 ⟨91⟩ true = false ∧
    gestorContinuidadDT2 false = .cantonChinchipeYProvinciaZamora ∧
    gestorContinuidadDT2 true = .municipioPalanda ∧
    -- DFU fronteras exactas: 19971201 / 19971202 / 19971203
    leyVigenteEnFechaDFU 19971201 = false ∧
    leyVigenteEnFechaDFU 19971202 = true ∧
    leyVigenteEnFechaDFU 19971203 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPalanda
