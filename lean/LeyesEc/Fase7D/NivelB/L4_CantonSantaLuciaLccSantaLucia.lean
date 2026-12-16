import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSantaLuciaLccSantaLucia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Santa Lucía**
(R.O. 617, 03-02-1987; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-4` y `disposicion-transitoria-unica`).
- Modela la creación del Cantón Santa Lucía en el Guayas con cabecera en Santa Lucía (Art. 1),
  su jurisdicción sobre las parroquias Santa Lucía y Palestina (Art. 2), sus límites cardinales incluyendo
  el tramo de 230 m hacia el Recinto Porvenir (Art. 3), el aporte anual de S/. 30'000.000,00 del Fondo Nacional de Participaciones
  (Art. 4) y la facultad del TSE bajo el Art. 149 de la Ley de Elecciones (DT Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSantaLuciaLccSantaLucia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19870203
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial y electoral
-- ============================================================================

inductive ProvinciaSantaLucia where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaSantaLucia where
  | santaLucia
  | palestina
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteSantaLucia where
  | rioSaibaDauleLasCanasMacul
  | rioMaculHastaPulaHaciendaSanPedro
  | rioPulaPorvenirRioNuevoDauleEsteroLoco
  | esteroLocoPechicheRioSaiba
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Santa Lucía en el Guayas; cabecera: Santa Lucía
def perteneceAProvinciaGuayasArt1 (prov : ProvinciaSantaLucia) : Bool :=
  prov == .guayas

def esCabeceraSantaLuciaArt1 (p : ParroquiaSantaLucia) : Bool :=
  p == .santaLucia

-- Art. 2: Jurisdicción político-administrativa: Santa Lucía y Palestina
def integraJurisdiccionSantaLuciaArt2 (p : ParroquiaSantaLucia) : Bool :=
  match p with
  | .santaLucia => true
  | .palestina => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales y tramo de 230 m del camino El Salto - Porvenir en el lindero sur
def tramoCaminoPorvenirMetrosArt3 : Nat := 230

def limiteCardinalSantaLuciaArt3 (dir : PuntoCardinal) : LimiteSantaLucia :=
  match dir with
  | .norte => .rioSaibaDauleLasCanasMacul
  | .este => .rioMaculHastaPulaHaciendaSanPedro
  | .sur => .rioPulaPorvenirRioNuevoDauleEsteroLoco
  | .oeste => .esteroLocoPechicheRioSaiba

def verificaTramoSurPorvenirArt3 (dir : PuntoCardinal) (metros : Nat) : Bool :=
  match dir with
  | .sur => decide (metros = tramoCaminoPorvenirMetrosArt3)
  | _ => true

-- Art. 4: Aporte anual de S/. 30'000.000,00 del Fondo Nacional de Participaciones
def aporteAnualSucresSantaLuciaArt4 : Nat := 30000000

def asignacionTotalSantaLuciaArt4
    (esMunicipioSantaLucia conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioSantaLucia && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteAnualSucresSantaLuciaArt4
  else
    0

def cumpleAporteMinimoSantaLuciaArt4 (montoSucres : Nat) : Bool :=
  decide (aporteAnualSucresSantaLuciaArt4 ≤ montoSucres)

-- Disposición Transitoria Única: Elección de Presidente y Concejales conforme Art. 149 Ley de Elecciones
def articuloLeyEleccionesDTU : Nat := 149

def tseAplicaFacultadEleccionDTU (esTSE primeraEleccion : Bool) (articuloInvocado : Nat) : Bool :=
  esTSE && primeraEleccion && decide (articuloInvocado = articuloLeyEleccionesDTU)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Santa Lucía en la provincia del Guayas con cabecera cantonal en Santa Lucía."
    , funcionesAsociadas := ["perteneceAProvinciaGuayasArt1", "esCabeceraSantaLuciaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre las parroquias Santa Lucía y Palestina."
    , funcionesAsociadas := ["integraJurisdiccionSantaLuciaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites cardinales Norte, Este, Sur y Oeste del Cantón Santa Lucía, incluyendo tramo de 230 m en El Salto-Porvenir."
    , funcionesAsociadas := ["tramoCaminoPorvenirMetrosArt3", "limiteCardinalSantaLuciaArt3", "verificaTramoSurPorvenirArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de S/. 30.000.000,00 del Fondo Nacional de Participaciones, adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresSantaLuciaArt4", "asignacionTotalSantaLuciaArt4", "cumpleAporteMinimoSantaLuciaArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Facultad del Tribunal Supremo Electoral bajo el Art. 149 de la Ley de Elecciones para Presidente y Concejales."
    , funcionesAsociadas := ["articuloLeyEleccionesDTU", "tseAplicaFacultadEleccionDTU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_eleccion_santa_lucia_exige_art_149 :
    ∀ (esTSE prim : Bool) (art : Nat),
      tseAplicaFacultadEleccionDTU esTSE prim art = true →
      esTSE = true ∧ prim = true ∧ art = 149 := by
  intro esTSE prim art h
  unfold tseAplicaFacultadEleccionDTU articuloLeyEleccionesDTU at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_aporte_santa_lucia_treinta_millones :
    ∀ (base : Nat),
      asignacionTotalSantaLuciaArt4 true true base = base + 30000000 := by
  intro base
  rfl

theorem thm_tramo_porvenir_230m :
    ∀ (m : Nat),
      verificaTramoSurPorvenirArt3 .sur m = true ↔ m = 230 := by
  intro m
  unfold verificaTramoSurPorvenirArt3 tramoCaminoPorvenirMetrosArt3
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaGuayasArt1 .guayas = true ∧
    perteneceAProvinciaGuayasArt1 .otraProvincia = false ∧
    esCabeceraSantaLuciaArt1 .santaLucia = true ∧
    integraJurisdiccionSantaLuciaArt2 .palestina = true ∧
    integraJurisdiccionSantaLuciaArt2 .otraParroquia = false ∧
    limiteCardinalSantaLuciaArt3 .norte = .rioSaibaDauleLasCanasMacul ∧
    verificaTramoSurPorvenirArt3 .sur 229 = false ∧
    verificaTramoSurPorvenirArt3 .sur 230 = true ∧
    verificaTramoSurPorvenirArt3 .sur 231 = false ∧
    asignacionTotalSantaLuciaArt4 true true 1000000 = 31000000 ∧
    cumpleAporteMinimoSantaLuciaArt4 29999999 = false ∧
    cumpleAporteMinimoSantaLuciaArt4 30000000 = true ∧
    cumpleAporteMinimoSantaLuciaArt4 30000001 = true ∧
    tseAplicaFacultadEleccionDTU true true 148 = false ∧
    tseAplicaFacultadEleccionDTU true true 149 = true ∧
    tseAplicaFacultadEleccionDTU true true 150 = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSantaLuciaLccSantaLucia
