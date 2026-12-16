import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FijaBonificacionParaLosEducadoresComunitarios

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que Fija Bonificación para los Educadores Comunitarios**
(R.O. 963, Suplemento, 10-06-1996, reformada por Ley 2006-56, R.O. 369, 03-10-2006; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1`, `art-1-innum-1`, `disposicion-transitoria-unica`, `disposicion-final-unica`).
- Modela la bonificación mínima de 6 salarios mínimos vitales generales para educadores comunitarios y promotores (Art. 1),
  la inexistencia de pluriempleo para profesores fiscales fuera de jornada ordinaria sin incidencia en aportes IESS
  ni alteración de su régimen jurídico escalafonario (Art. 1 innumerado), la vigencia presupuestaria del pago desde el 01-01-1997
  con cargo al Presupuesto del Gobierno Central (DT Única) y la vigencia y prevalencia especial desde el R.O. (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FijaBonificacionParaLosEducadoresComunitarios

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-fija-bonificacion-para-los-educadores-comunitarios"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19960610
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-1-innum-1"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio educativo comunitario y régimen docente
-- ============================================================================

inductive AreaEducacionComunitaria where
  | educacionPopularPermanenteHispana
  | educacionPopularInterculturalBilingue
  | colegioCicloBasicoDiversificadoPopular
  | centroFormacionArtesanal
  | predaforp
  | promotorComunitario
  | otraAreaAjena
  deriving DecidableEq, Repr, BEq

inductive RegimenJuridicoDocente where
  | leyCarreraDocenteEscalafon
  | leyEducadoresComunitarios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Bonificación no inferior a 6 salarios mínimos vitales generales
def minimoSalariosMinimosVitalesArt1 : Nat := 6

def bonificacionMinimaCumplidaArt1
    (area : AreaEducacionComunitaria) (bonificacionEnSMVG : Nat) : Bool :=
  match area with
  | .otraAreaAjena => false
  | _ => decide (minimoSalariosMinimosVitalesArt1 ≤ bonificacionEnSMVG)

-- Art. 1 innumerado 1: Excepción de pluriempleo para profesores fiscales fuera de jornada ordinaria
def constituyePluriempleoArt1Innum1
    (esProfesorFiscal servicioAlfabetizacionOCapacitacionMEC fueraJornadaOrdinaria : Bool) : Bool :=
  if esProfesorFiscal && servicioAlfabetizacionOCapacitacionMEC && fueraJornadaOrdinaria then
    false
  else
    true

def incideEnAportesIESSOBeneficiosArt1Innum1 (_esBonificacionEducacionComunitaria : Bool) : Bool :=
  false

def conservaRegimenJuridicoPropioArt1Innum1 (esProfesorFiscal : Bool) : RegimenJuridicoDocente :=
  if esProfesorFiscal then .leyCarreraDocenteEscalafon else .leyEducadoresComunitarios

-- Disposición Transitoria Única: Pago a partir del 1 de enero de 1997 con cargo al Presupuesto del Gobierno Central
def fechaInicioPagoDTU : FechaCalendario := ⟨1997, 1, 1⟩

def procedePagoConCargoGobiernoCentralDTU
    (fechaPago : FechaCalendario) (cargoPresupuestoGobiernoCentral : Bool) : Bool :=
  cargoPresupuestoGobiernoCentral && fechaLe fechaInicioPagoDTU fechaPago

-- Disposición Final Única: Vigencia desde R.O. y prevalencia sobre leyes que se opongan
def leyVigenteYPrevalenteDFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Bonificación mínima equivalente a seis salarios mínimos vitales generales para personal de educación comunitaria y promotores."
    , funcionesAsociadas := ["minimoSalariosMinimosVitalesArt1", "bonificacionMinimaCumplidaArt1"] }
  , { unidadId := "art-1-innum-1"
    , categoria := .regla_derrotable
    , resumen := "No constituye pluriempleo la labor adicional de profesores fiscales fuera de jornada, sin incidencia en aportes IESS ni cambio de régimen."
    , funcionesAsociadas := ["constituyePluriempleoArt1Innum1", "incideEnAportesIESSOBeneficiosArt1Innum1", "conservaRegimenJuridicoPropioArt1Innum1"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Inicio del pago a partir del 1 de enero de 1997 con cargo al Presupuesto del Gobierno Central e incremento por banda cambiaria."
    , funcionesAsociadas := ["fechaInicioPagoDTU", "procedePagoConCargoGobiernoCentralDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial y prevalencia sobre las que se le opongan."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_bonificacion_inferior_a_6_smvg_incumple :
    ∀ (area : AreaEducacionComunitaria) (smvg : Nat),
      smvg < 6 →
      bonificacionMinimaCumplidaArt1 area smvg = false := by
  intro area smvg h
  unfold bonificacionMinimaCumplidaArt1 minimoSalariosMinimosVitalesArt1
  have hn : ¬(6 ≤ smvg) := Nat.not_le.mpr h
  cases area <;> simp [hn]

theorem thm_profesor_fiscal_fuera_jornada_no_es_pluriempleo :
    constituyePluriempleoArt1Innum1 true true true = false ∧
    conservaRegimenJuridicoPropioArt1Innum1 true = .leyCarreraDocenteEscalafon := by
  exact ⟨rfl, rfl⟩

theorem thm_bonificacion_nunca_incide_en_iess :
    ∀ (b : Bool), incideEnAportesIESSOBeneficiosArt1Innum1 b = false := by
  intro b
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    bonificacionMinimaCumplidaArt1 .educacionPopularPermanenteHispana 5 = false ∧
    bonificacionMinimaCumplidaArt1 .educacionPopularPermanenteHispana 6 = true ∧
    bonificacionMinimaCumplidaArt1 .promotorComunitario 7 = true ∧
    bonificacionMinimaCumplidaArt1 .otraAreaAjena 10 = false ∧
    constituyePluriempleoArt1Innum1 true true true = false ∧
    constituyePluriempleoArt1Innum1 true true false = true ∧
    conservaRegimenJuridicoPropioArt1Innum1 false = .leyEducadoresComunitarios ∧
    procedePagoConCargoGobiernoCentralDTU ⟨1996, 12, 31⟩ true = false ∧
    procedePagoConCargoGobiernoCentralDTU ⟨1997, 1, 1⟩ true = true ∧
    procedePagoConCargoGobiernoCentralDTU ⟨1997, 1, 2⟩ true = true ∧
    leyVigenteYPrevalenteDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FijaBonificacionParaLosEducadoresComunitarios
