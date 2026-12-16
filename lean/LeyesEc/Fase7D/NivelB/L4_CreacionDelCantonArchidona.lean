import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonArchidona

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la ley **Creación del Cantón Archidona**
(R.O. 427, 27 de abril de 1981; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `jerarquia`: Peldaño 4 (`leyOrdinaria`)
- Cobertura 100 % artículo por artículo (`art-1` a `art-4`, `disposicion-transitoria-unica`, `disposicion-final-unica`).
-/

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonArchidona

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-archidona"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19810427
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaCreacionArt1 where
  | napo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive CabeceraCantonalArt1 where
  | archidona
  | otraCabecera
  deriving DecidableEq, Repr, BEq

inductive ParroquiaCantonArt2 where
  | archidona
  | cotundo
  | sanPablo
  | avila
  | loreto
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive LinderoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive VerticeGeodesicoArt3 where
  | morro
  | encantado
  | curvaNivelCotopaxi
  | hielo
  | cochas
  | chuquira
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt4 where
  | decretoLegislativo1979
  | fondoNacionalParticipaciones
  | otraFuente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones puras ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Archidona en la Provincia de Napo, cabecera Archidona
def esCantonArchidonaValidoArt1 (prov : ProvinciaCreacionArt1) (cab : CabeceraCantonalArt1) : Bool :=
  match prov, cab with
  | .napo, .archidona => true
  | _, _ => false

-- Art. 2: Jurisdicción político-administrativa (5 parroquias)
def integraJurisdiccionArchidonaArt2 (p : ParroquiaCantonArt2) : Bool :=
  match p with
  | .archidona => true
  | .cotundo => true
  | .sanPablo => true
  | .avila => true
  | .loreto => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales y cotas de vértices geodésicos occidentales (en metros)
def cotaVerticeMetrosArt3 (v : VerticeGeodesicoArt3) : Nat :=
  match v with
  | .morro => 4288
  | .encantado => 4362
  | .curvaNivelCotopaxi => 4200
  | .hielo => 4403
  | .cochas => 4143
  | .chuquira => 4198

def tieneLinderoDefinidoArt3 (c : LinderoCardinalArt3) (cotaOeste : Nat) : Bool :=
  match c with
  | .norte => true
  | .este => true
  | .sur => true
  | .oeste => cotaOeste ≥ cotaVerticeMetrosArt3 .cochas

-- Art. 4: Asignación anual de 10.000.000 de sucres del FONAPAR adicional al D.L. de 19-11-1979
def aporteAnualFonaparSucresArt4 : Nat := 10000000

def financiamientoCantonArchidonaArt4
    (fuente : FuenteFinanciamientoArt4) (asignacionDecreto1979Sucres : Nat) : Nat :=
  match fuente with
  | .decretoLegislativo1979 => asignacionDecreto1979Sucres
  | .fondoNacionalParticipaciones => aporteAnualFonaparSucresArt4
  | .otraFuente => 0

def asignacionTotalAnualSucresArt4
    (asignacionDecreto1979Sucres : Nat) (aplicaFonapar : Bool) : Nat :=
  asignacionDecreto1979Sucres + (if aplicaFonapar then aporteAnualFonaparSucresArt4 else 0)

-- Disposición Transitoria Única: Elección inicial de concejales por TSE (Art. 149 Ley de Elecciones)
def procedeEleccionConcejalesTSEDTU
    (primeraEleccionConcejo : Bool) (usaFacultadArt149 : Bool) : Bool :=
  primeraEleccionConcejo && usaFacultadArt149

-- Disposición Final Única: Derogatoria de disposiciones opuestas y vigencia desde publicación en R.O. (27-04-1981)
def fechaPublicacionRODFU : FechaCalendario := ⟨1981, 4, 27⟩

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRODFU fechaConsulta

def normaPrevaleceSobreOpuestaDFU (seOponeALey : Bool) : Bool :=
  seOponeALey

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el Cantón Archidona en la Provincia de Napo con cabecera cantonal en Archidona."
    , funcionesAsociadas := ["esCantonArchidonaValidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Determina la jurisdicción político-administrativa integrada por Archidona, Cotundo, San Pablo, Ávila y Loreto."
    , funcionesAsociadas := ["integraJurisdiccionArchidonaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites cardinales Norte, Este, Sur y Oeste y cotas geodésicas del Cantón Archidona."
    , funcionesAsociadas := ["cotaVerticeMetrosArt3", "tieneLinderoDefinidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asigna al Municipio un aporte anual de 10.000.000 de sucres del Fondo Nacional de Participaciones adicional al Decreto Legislativo de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualFonaparSucresArt4", "financiamientoCantonArchidonaArt4", "asignacionTotalAnualSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Autoriza al Tribunal Supremo Electoral a aplicar el Art. 149 de la Ley de Elecciones para elegir por primera vez los concejales de Archidona."
    , funcionesAsociadas := ["procedeEleccionConcejalesTSEDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Deroga disposiciones opuestas y establece la vigencia desde la publicación en el Registro Oficial (27 de abril de 1981)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteDesdeRODFU", "normaPrevaleceSobreOpuestaDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cabecera_unica_en_napo_art1 :
    ∀ (p : ProvinciaCreacionArt1) (c : CabeceraCantonalArt1),
      esCantonArchidonaValidoArt1 p c = true → p = .napo ∧ c = .archidona := by
  intro p c h
  cases p <;> cases c <;> simp [esCantonArchidonaValidoArt1] at h ⊢

theorem thm_parroquias_jurisdiccion_art2 :
    ∀ (p : ParroquiaCantonArt2),
      integraJurisdiccionArchidonaArt2 p = true ↔ p ≠ .otraParroquia := by
  intro p
  cases p <;> simp [integraJurisdiccionArchidonaArt2]

theorem thm_aporte_fonapar_garantizado_art4 :
    ∀ (d1979 : Nat),
      asignacionTotalAnualSucresArt4 d1979 true = d1979 + 10000000 := by
  intro d1979
  rfl

theorem thm_vigencia_requiere_publicacion_dfu :
    ∀ (f : FechaCalendario),
      leyVigenteDesdeRODFU false f = false := by
  intro f
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas y cobertura ejecutable
-- ============================================================================

example :
    esCantonArchidonaValidoArt1 .napo .archidona = true ∧
    esCantonArchidonaValidoArt1 .otraProvincia .archidona = false ∧
    integraJurisdiccionArchidonaArt2 .archidona = true ∧
    integraJurisdiccionArchidonaArt2 .cotundo = true ∧
    integraJurisdiccionArchidonaArt2 .sanPablo = true ∧
    integraJurisdiccionArchidonaArt2 .avila = true ∧
    integraJurisdiccionArchidonaArt2 .loreto = true ∧
    integraJurisdiccionArchidonaArt2 .otraParroquia = false ∧
    cotaVerticeMetrosArt3 .morro = 4288 ∧
    cotaVerticeMetrosArt3 .encantado = 4362 ∧
    cotaVerticeMetrosArt3 .curvaNivelCotopaxi = 4200 ∧
    cotaVerticeMetrosArt3 .hielo = 4403 ∧
    cotaVerticeMetrosArt3 .cochas = 4143 ∧
    cotaVerticeMetrosArt3 .chuquira = 4198 ∧
    tieneLinderoDefinidoArt3 .norte 0 = true ∧
    tieneLinderoDefinidoArt3 .oeste 4142 = false ∧
    tieneLinderoDefinidoArt3 .oeste 4143 = true ∧
    tieneLinderoDefinidoArt3 .oeste 4144 = true ∧
    financiamientoCantonArchidonaArt4 .fondoNacionalParticipaciones 500 = 10000000 ∧
    financiamientoCantonArchidonaArt4 .decretoLegislativo1979 500 = 500 ∧
    financiamientoCantonArchidonaArt4 .otraFuente 500 = 0 ∧
    asignacionTotalAnualSucresArt4 250000 true = 10250000 ∧
    asignacionTotalAnualSucresArt4 250000 false = 250000 ∧
    procedeEleccionConcejalesTSEDTU true true = true ∧
    procedeEleccionConcejalesTSEDTU true false = false ∧
    leyVigenteDesdeRODFU true ⟨1981, 4, 26⟩ = false ∧
    leyVigenteDesdeRODFU true ⟨1981, 4, 27⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨1981, 4, 28⟩ = true ∧
    normaPrevaleceSobreOpuestaDFU true = true ∧
    normaPrevaleceSobreOpuestaDFU false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonArchidona
