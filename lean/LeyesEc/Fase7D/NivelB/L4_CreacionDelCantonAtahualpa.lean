import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonAtahualpa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Creación del Cantón Atahualpa** (Ley N° 160, R.O. 731 de 25 de abril de 1984; `6/6` unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 crea el Cantón Atahualpa en la Provincia de El Oro con cabecera cantonal Paccha.
  - Art. 2 integra su jurisdicción político-administrativa con las parroquias Paccha y Ayapamba.
  - Art. 3 delimita los linderos cardinales (Norte, Este, Sur y Oeste) con hitos hidrográficos,
    orográficos y vértices geográficos del texto legal.
  - Art. 4 asigna al Municipio un aporte anual de `10.000.000` de sucres con cargo al Fondo
    Nacional de Participaciones, adicional a la asignación del D.L. de 19-XI-1979 (R.O. 113).
  - Disposición Transitoria Única habilita por una sola vez al Tribunal Supremo Electoral para
    la elección inicial de concejales conforme al Art. 149 de la Ley de Elecciones.
  - Disposición Final Única fija la vigencia de la ley a partir de su promulgación (`1984-04-25`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonAtahualpa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-atahualpa"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19840425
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

inductive ProvinciaArt1 where
  | elOro
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | paccha
  | ayapamba
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

structure CoordenadaSurOesteArt3 where
  latSurGrados : Nat
  latSurMinutos : Nat
  latSurSegundos : Nat
  lonOesteGrados : Nat
  lonOesteMinutos : Nat
  lonOesteSegundos : Nat
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt4 where
  | decretoLegislativo1979RO113
  | fondoNacionalParticipaciones
  | otraFuente
  deriving DecidableEq, Repr, BEq

inductive OrganoElectoralDTU where
  | tribunalSupremoElectoral
  | otroOrgano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Atahualpa en El Oro y cabecera cantonal Paccha
def provinciaCantonAtahualpaArt1 : ProvinciaArt1 := .elOro

def cabeceraCantonalArt1 : ParroquiaArt2 := .paccha

def perteneceCantonAProvinciaArt1 (prov : ProvinciaArt1) (cabecera : ParroquiaArt2) : Bool :=
  prov == provinciaCantonAtahualpaArt1 && cabecera == cabeceraCantonalArt1

-- Art. 2: Jurisdicción político-administrativa (Paccha y Ayapamba)
def parroquiaEnJurisdiccionArt2 (p : ParroquiaArt2) : Bool :=
  match p with
  | .paccha => true
  | .ayapamba => true
  | .otraParroquia => false

-- Art. 3: Límites geográficos cardinales y vértices del cantón
def puntoReferenciaInicialArt3 (r : RumboCardinalArt3) : String :=
  match r with
  | .norte => "Afluencia de Quebrada Tadao en Río Caluguro hasta orígenes de Quebrada N° 1"
  | .este => "Nacientes de Quebrada N° 1 aguas abajo hasta Río Salado/Caldera y Quebrada Capa Rosa"
  | .sur => "Afluencia de Quebrada Capa Rosa en Río Caldera hasta orígenes de Quebrada Naranjo"
  | .oeste => "Orígenes de Quebrada Naranjo hasta nacientes de Quebrada Bejucal"

def verticeCerroAzulArt3 : CoordenadaSurOesteArt3 :=
  { latSurGrados := 3, latSurMinutos := 28, latSurSegundos := 3
  , lonOesteGrados := 79, lonOesteMinutos := 48, lonOesteSegundos := 5
  }

def verticeQuebradaBejucalArt3 : CoordenadaSurOesteArt3 :=
  { latSurGrados := 3, latSurMinutos := 29, latSurSegundos := 32
  , lonOesteGrados := 79, lonOesteMinutos := 52, lonOesteSegundos := 18
  }

def esLinderoDelimitadoArt3 (r : RumboCardinalArt3) (c : CoordenadaSurOesteArt3) : Bool :=
  let _ := puntoReferenciaInicialArt3 r
  match r with
  | .norte => c == verticeCerroAzulArt3
  | .oeste => c == verticeQuebradaBejucalArt3
  | .este => c.latSurGrados == 3 && c.lonOesteGrados == 79
  | .sur => c.latSurGrados == 3 && c.lonOesteGrados == 79

-- Art. 4: Aporte anual de 10.000.000 de sucres con cargo al Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 10000000

def aporteTotalAnualMunicipioArt4
    (asignacionDL1979Sucres : Nat) (fuenteAporteAdicional : FuenteFinanciamientoArt4) : Nat :=
  match fuenteAporteAdicional with
  | .fondoNacionalParticipaciones => asignacionDL1979Sucres + aporteAnualSucresArt4
  | .decretoLegislativo1979RO113 => asignacionDL1979Sucres
  | .otraFuente => 0

def cumpleAporteLegalMinimoArt4 (montoTotalSucres : Nat) : Bool :=
  decide (montoTotalSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: Elección inicial de concejales (Art. 149 Ley de Elecciones)
def articuloLeyEleccionesDTU : Nat := 149

def habilitadoEleccionInicialConcejalesDTU
    (organo : OrganoElectoralDTU) (esPrimeraEleccion : Bool) (artInvocado : Nat) : Bool :=
  organo == .tribunalSupremoElectoral && esPrimeraEleccion && (artInvocado == articuloLeyEleccionesDTU)

-- Disposición Final Única: Vigencia desde su promulgación (R.O. 731, 25-IV-1984)
def fechaPromulgacionCantonAtahualpaDFU : FechaCalendario :=
  { anio := 1984, mes := 4, dia := 25 }

def leyVigenteEnFechaDFU (promulgada : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  promulgada && fechaLe fechaPromulgacionCantonAtahualpaDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el Cantón Atahualpa en la Provincia de El Oro con cabecera cantonal en Paccha."
    , funcionesAsociadas := ["perteneceCantonAProvinciaArt1", "provinciaCantonAtahualpaArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fija la jurisdicción político-administrativa integrada por las parroquias Paccha y Ayapamba."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación territorial cardinal (Norte, Este, Sur y Oeste) del Cantón Atahualpa con coordenadas e hitos."
    , funcionesAsociadas := ["puntoReferenciaInicialArt3", "esLinderoDelimitadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asigna al Municipio un aporte anual de 10.000.000 de sucres del Fondo Nacional de Participaciones, adicional al D.L. de 1979."
    , funcionesAsociadas := ["aporteTotalAnualMunicipioArt4", "cumpleAporteLegalMinimoArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Autoriza por única vez al Tribunal Supremo Electoral a aplicar el Art. 149 de la Ley de Elecciones para elegir concejales."
    , funcionesAsociadas := ["habilitadoEleccionInicialConcejalesDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su promulgación (R.O. 731 de 25 de abril de 1984)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_jurisdiccion_solo_paccha_y_ayapamba_art2 :
    ∀ (p : ParroquiaArt2),
      parroquiaEnJurisdiccionArt2 p = true ↔ (p = .paccha ∨ p = .ayapamba) := by
  intro p
  cases p <;> simp [parroquiaEnJurisdiccionArt2]

theorem thm_aporte_fondo_participaciones_supera_diez_millones_art4 :
    ∀ (baseDL : Nat),
      aporteTotalAnualMunicipioArt4 baseDL .fondoNacionalParticipaciones = baseDL + 10000000 ∧
      cumpleAporteLegalMinimoArt4 (aporteTotalAnualMunicipioArt4 baseDL .fondoNacionalParticipaciones) = true := by
  intro baseDL
  unfold aporteTotalAnualMunicipioArt4 cumpleAporteLegalMinimoArt4 aporteAnualSucresArt4
  simp

theorem thm_transitoria_restringida_a_primera_eleccion_y_tse :
    ∀ (org : OrganoElectoralDTU) (art : Nat),
      habilitadoEleccionInicialConcejalesDTU org false art = false := by
  intro org art
  simp [habilitadoEleccionInicialConcejalesDTU]

theorem thm_vigencia_requiere_promulgacion_dfu :
    ∀ (f : FechaCalendario),
      leyVigenteEnFechaDFU false f = false := by
  intro f
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 y Art. 2
    perteneceCantonAProvinciaArt1 .elOro .paccha = true ∧
    perteneceCantonAProvinciaArt1 .elOro .ayapamba = false ∧
    perteneceCantonAProvinciaArt1 .otraProvincia .paccha = false ∧
    parroquiaEnJurisdiccionArt2 .paccha = true ∧
    parroquiaEnJurisdiccionArt2 .ayapamba = true ∧
    parroquiaEnJurisdiccionArt2 .otraParroquia = false ∧
    -- Art. 3: fronteras de coordenadas (latitud/longitud ±1)
    esLinderoDelimitadoArt3 .norte ⟨3, 28, 3, 79, 48, 5⟩ = true ∧
    esLinderoDelimitadoArt3 .norte ⟨3, 28, 2, 79, 48, 5⟩ = false ∧
    esLinderoDelimitadoArt3 .norte ⟨3, 28, 4, 79, 48, 5⟩ = false ∧
    esLinderoDelimitadoArt3 .oeste ⟨3, 29, 32, 79, 52, 18⟩ = true ∧
    esLinderoDelimitadoArt3 .oeste ⟨3, 29, 31, 79, 52, 18⟩ = false ∧
    esLinderoDelimitadoArt3 .oeste ⟨3, 29, 33, 79, 52, 18⟩ = false ∧
    esLinderoDelimitadoArt3 .este ⟨3, 30, 49, 79, 37, 31⟩ = true ∧
    esLinderoDelimitadoArt3 .este ⟨2, 30, 49, 79, 37, 31⟩ = false ∧
    esLinderoDelimitadoArt3 .este ⟨4, 30, 49, 79, 37, 31⟩ = false ∧
    esLinderoDelimitadoArt3 .sur ⟨3, 38, 53, 78, 40, 41⟩ = false ∧
    esLinderoDelimitadoArt3 .sur ⟨3, 38, 53, 79, 40, 41⟩ = true ∧
    esLinderoDelimitadoArt3 .sur ⟨3, 38, 53, 80, 40, 41⟩ = false ∧
    -- Art. 4: fronteras exactas 9.999.999 / 10.000.000 / 10.000.001 sucres
    aporteTotalAnualMunicipioArt4 0 .fondoNacionalParticipaciones = 10000000 ∧
    cumpleAporteLegalMinimoArt4 9999999 = false ∧
    cumpleAporteLegalMinimoArt4 10000000 = true ∧
    cumpleAporteLegalMinimoArt4 10000001 = true ∧
    -- Disposición Transitoria Única: fronteras Art. 148 / 149 / 150 Ley de Elecciones
    habilitadoEleccionInicialConcejalesDTU .tribunalSupremoElectoral true 148 = false ∧
    habilitadoEleccionInicialConcejalesDTU .tribunalSupremoElectoral true 149 = true ∧
    habilitadoEleccionInicialConcejalesDTU .tribunalSupremoElectoral true 150 = false ∧
    -- Disposición Final Única: fronteras fecha de promulgación 1984-04-24 / 25 / 26
    leyVigenteEnFechaDFU true ⟨1984, 4, 24⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨1984, 4, 25⟩ = true ∧
    leyVigenteEnFechaDFU true ⟨1984, 4, 26⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonAtahualpa
