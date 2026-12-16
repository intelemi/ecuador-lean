import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonPedroCarbo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la ley **Creación del Cantón Pedro Carbo**
(R.O. 790, 19-07-1984; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1`, `art-2`, `art-3`, `disposicion-transitoria-unica`, `disposicion-final-unica`).
- Modela la creación del cantón Pedro Carbo en Guayas (Art. 1), su jurisdicción y linderos cardinales (Art. 2),
  la asignación anual de S/. 10'000.000 del Fondo Nacional de Participaciones (Art. 3), la atribución del TSE
  conforme al Art. 149 de la Ley de Elecciones (DT Única) y la vigencia desde el Registro Oficial (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonPedroCarbo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-pedro-carbo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19840719
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial y electoral
-- ============================================================================

inductive ProvinciaPedroCarbo where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaPedroCarbo where
  | pedroCarbo
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LinderoPedroCarbo where
  | esteroLaChontaRioSaiba
  | rioSaibaEsteroElArenoso
  | divisoriaSecoBachilleroEsteroSeco
  | esteroSecoCerrosGuanabano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del cantón Pedro Carbo en Guayas; cabecera: parroquia Pedro Carbo
def perteneceAProvinciaPedroCarboArt1 (prov : ProvinciaPedroCarbo) : Bool :=
  prov == .guayas

def esCabeceraCantonalPedroCarboArt1 (p : ParroquiaPedroCarbo) : Bool :=
  p == .pedroCarbo

-- Art. 2: Jurisdicción (parroquia Pedro Carbo) y linderos Norte, Este, Sur y Oeste
def integraJurisdiccionPedroCarboArt2 (p : ParroquiaPedroCarbo) : Bool :=
  p == .pedroCarbo

def linderoCardinalPedroCarboArt2 (dir : PuntoCardinal) : LinderoPedroCarbo :=
  match dir with
  | .norte => .esteroLaChontaRioSaiba
  | .este => .rioSaibaEsteroElArenoso
  | .sur => .divisoriaSecoBachilleroEsteroSeco
  | .oeste => .esteroSecoCerrosGuanabano

def verificaLinderoPedroCarboArt2 (dir : PuntoCardinal) (l : LinderoPedroCarbo) : Bool :=
  linderoCardinalPedroCarboArt2 dir == l

-- Art. 3: Aporte anual de S/. 10'000.000,00 con aplicación al Fondo Nacional de Participaciones
def aporteAnualSucresPedroCarboArt3 : Nat := 10000000

def asignacionTotalPedroCarboArt3
    (esMunicipioPedroCarbo conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioPedroCarbo && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteAnualSucresPedroCarboArt3
  else
    0

def cumpleAporteMinimoPedroCarboArt3 (montoSucres : Nat) : Bool :=
  decide (aporteAnualSucresPedroCarboArt3 ≤ montoSucres)

-- Disposición Transitoria Única: Elección de concejales por TSE aplicando Art. 149 Ley de Elecciones
def articuloLeyEleccionesHabilitanteDTU : Nat := 149

def tseConvocaEleccionConcejalesDTU
    (esTSE primeraEleccionCanton : Bool) (articuloInvocado : Nat) : Bool :=
  esTSE && primeraEleccionCanton && decide (articuloInvocado = articuloLeyEleccionesHabilitanteDTU)

-- Disposición Final Única: Vigencia a partir de la publicación en el Registro Oficial
def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Pedro Carbo en la provincia del Guayas con cabecera cantonal en la parroquia Pedro Carbo."
    , funcionesAsociadas := ["perteneceAProvinciaPedroCarboArt1", "esCabeceraCantonalPedroCarboArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la parroquia Pedro Carbo y fijación de linderos Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["integraJurisdiccionPedroCarboArt2", "linderoCardinalPedroCarboArt2", "verificaLinderoPedroCarboArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de 10'000.000 de sucres del Fondo Nacional de Participaciones, adicional al Decreto Legislativo de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresPedroCarboArt3", "asignacionTotalPedroCarboArt3", "cumpleAporteMinimoPedroCarboArt3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Facultad única del Tribunal Supremo Electoral bajo el Art. 149 de la Ley de Elecciones para elegir concejales."
    , funcionesAsociadas := ["articuloLeyEleccionesHabilitanteDTU", "tseConvocaEleccionConcejalesDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_asignacion_art3_suma_diez_millones :
    ∀ (base : Nat),
      asignacionTotalPedroCarboArt3 true true base = base + 10000000 := by
  intro base
  rfl

theorem thm_eleccion_transitoria_exige_art_149 :
    ∀ (esTSE prim : Bool) (art : Nat),
      tseConvocaEleccionConcejalesDTU esTSE prim art = true →
      esTSE = true ∧ prim = true ∧ art = 149 := by
  intro esTSE prim art h
  unfold tseConvocaEleccionConcejalesDTU articuloLeyEleccionesHabilitanteDTU at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_cumple_aporte_art3_iff :
    ∀ (m : Nat),
      cumpleAporteMinimoPedroCarboArt3 m = true ↔ 10000000 ≤ m := by
  intro m
  unfold cumpleAporteMinimoPedroCarboArt3 aporteAnualSucresPedroCarboArt3
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaPedroCarboArt1 .guayas = true ∧
    perteneceAProvinciaPedroCarboArt1 .otraProvincia = false ∧
    esCabeceraCantonalPedroCarboArt1 .pedroCarbo = true ∧
    integraJurisdiccionPedroCarboArt2 .pedroCarbo = true ∧
    integraJurisdiccionPedroCarboArt2 .otraParroquia = false ∧
    verificaLinderoPedroCarboArt2 .norte .esteroLaChontaRioSaiba = true ∧
    verificaLinderoPedroCarboArt2 .oeste .esteroSecoCerrosGuanabano = true ∧
    verificaLinderoPedroCarboArt2 .sur .esteroLaChontaRioSaiba = false ∧
    asignacionTotalPedroCarboArt3 true true 500000 = 10500000 ∧
    cumpleAporteMinimoPedroCarboArt3 9999999 = false ∧
    cumpleAporteMinimoPedroCarboArt3 10000000 = true ∧
    cumpleAporteMinimoPedroCarboArt3 10000001 = true ∧
    tseConvocaEleccionConcejalesDTU true true 148 = false ∧
    tseConvocaEleccionConcejalesDTU true true 149 = true ∧
    tseConvocaEleccionConcejalesDTU true true 150 = false ∧
    leyVigenteDesdeRO_DFU true ⟨49⟩ ⟨50⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨50⟩ ⟨50⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonPedroCarbo
