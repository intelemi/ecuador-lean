import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMira

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la ley **Creación del Cantón Mira**
(R.O. 261, 27-08-1980; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la erección territorial en la provincia del Carchi con cabecera cantonal en la parroquia Mira (Art. 1),
  la jurisdicción sobre las cuatro parroquias integrantes (Art. 2), los linderos cardinales del cantón (Art. 3),
  el aporte anual de cuatro millones de sucres (S/. 4'000.000) con cargo al Fondo Nacional de Participaciones
  además de la asignación del Decreto Legislativo de 19-11-1979 (Art. 4) y la vigencia desde la publicación en el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMira

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-mira"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19800827
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial y presupuestario
-- ============================================================================

inductive ProvinciaMira where
  | carchi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaMira where
  | mira
  | concepcion
  | jeanMontalvo
  | jijonYCaamano
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive HitoFronterizoMira where
  | nacientesRioVerdeCordilleraOstional
  | cuchillaCuevaSanFranciscoChiltazanElAngel
  | rioMiraAguasAbajo
  | rioVerdeAguasArriba
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Mira en Carchi; cabecera cantonal: Parroquia Mira
def perteneceAProvinciaCantonMiraArt1 (prov : ProvinciaMira) : Bool :=
  prov == .carchi

def esCabeceraCantonalMiraArt1 (p : ParroquiaMira) : Bool :=
  p == .mira

-- Art. 2: Jurisdicción político-administrativa (Mira, Concepción, Juan Montalvo, Jijón y Caamaño)
def integraJurisdiccionCantonMiraArt2 (p : ParroquiaMira) : Bool :=
  match p with
  | .mira => true
  | .concepcion => true
  | .jeanMontalvo => true
  | .jijonYCaamano => true
  | .otraParroquia => false

-- Art. 3: Límites geográficos cardinales del Cantón Mira
def hitoLimiteCardinalMiraArt3 (dir : PuntoCardinal) : HitoFronterizoMira :=
  match dir with
  | .norte => .nacientesRioVerdeCordilleraOstional
  | .este => .cuchillaCuevaSanFranciscoChiltazanElAngel
  | .sur => .rioMiraAguasAbajo
  | .oeste => .rioVerdeAguasArriba

def limiteCardinalValidoMiraArt3 (dir : PuntoCardinal) (hito : HitoFronterizoMira) : Bool :=
  hitoLimiteCardinalMiraArt3 dir == hito

-- Art. 4: Aporte anual de S/. 4'000.000 del Fondo Nacional de Participaciones + DL 19-11-1979
def aporteAnualSucresMiraArt4 : Nat := 4000000

def asignacionTotalAnualSucresArt4
    (esMunicipioMira recibeFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioMira && recibeFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteAnualSucresMiraArt4
  else
    0

def cumpleAporteMinimoMiraArt4 (montoEntregadoSucres : Nat) : Bool :=
  decide (aporteAnualSucresMiraArt4 ≤ montoEntregadoSucres)

-- Art. 5: Vigencia a partir de su publicación en el Registro Oficial
def leyVigenteDesdeROArt5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Mira en la Provincia del Carchi con cabecera cantonal en la Parroquia Mira."
    , funcionesAsociadas := ["perteneceAProvinciaCantonMiraArt1", "esCabeceraCantonalMiraArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Delimitación de la jurisdicción político-administrativa: parroquias Mira, Concepción, Juan Montalvo y Jijón y Caamaño."
    , funcionesAsociadas := ["integraJurisdiccionCantonMiraArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de los límites geográficos del Cantón Mira al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["hitoLimiteCardinalMiraArt3", "limiteCardinalValidoMiraArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación anual de 4'000.000 de sucres del Fondo Nacional de Participaciones, adicional al Decreto Legislativo de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresMiraArt4", "asignacionTotalAnualSucresArt4", "cumpleAporteMinimoMiraArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia del Decreto a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_siempre_en_jurisdiccion_art1_art2 :
    ∀ (p : ParroquiaMira),
      esCabeceraCantonalMiraArt1 p = true →
      integraJurisdiccionCantonMiraArt2 p = true := by
  intro p hp
  cases p <;> revert hp <;> decide

theorem thm_asignacion_art4_incluye_aporte_cuatro_millones :
    ∀ (base : Nat),
      asignacionTotalAnualSucresArt4 true true base = base + 4000000 := by
  intro base
  rfl

theorem thm_cumple_aporte_minimo_art4 :
    ∀ (m : Nat),
      cumpleAporteMinimoMiraArt4 m = true ↔ 4000000 ≤ m := by
  intro m
  unfold cumpleAporteMinimoMiraArt4 aporteAnualSucresMiraArt4
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaCantonMiraArt1 .carchi = true ∧
    perteneceAProvinciaCantonMiraArt1 .otraProvincia = false ∧
    esCabeceraCantonalMiraArt1 .mira = true ∧
    esCabeceraCantonalMiraArt1 .concepcion = false ∧
    integraJurisdiccionCantonMiraArt2 .jijonYCaamano = true ∧
    integraJurisdiccionCantonMiraArt2 .otraParroquia = false ∧
    limiteCardinalValidoMiraArt3 .norte .nacientesRioVerdeCordilleraOstional = true ∧
    limiteCardinalValidoMiraArt3 .sur .rioMiraAguasAbajo = true ∧
    limiteCardinalValidoMiraArt3 .este .rioVerdeAguasArriba = false ∧
    asignacionTotalAnualSucresArt4 true true 1000000 = 5000000 ∧
    asignacionTotalAnualSucresArt4 false true 1000000 = 0 ∧
    cumpleAporteMinimoMiraArt4 3999999 = false ∧
    cumpleAporteMinimoMiraArt4 4000000 = true ∧
    cumpleAporteMinimoMiraArt4 4000001 = true ∧
    leyVigenteDesdeROArt5 true ⟨99⟩ ⟨100⟩ = false ∧
    leyVigenteDesdeROArt5 true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeROArt5 true ⟨101⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMira
