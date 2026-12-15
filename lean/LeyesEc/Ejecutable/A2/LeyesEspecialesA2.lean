-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A2.LeyesEspecialesA2

open LeyesEc.Ejecutable

def slugApoyoHumanitario : String := "ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar"
def slugPasantias : String := "ley-de-pasantias-en-el-sector-empresarial"
def slugArtesano : String := "ley-de-defensa-del-artesano"
def slugIncrementoPensiones : String := "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato"
def slugEscalafonMedicos : String := "ley-de-escalafon-para-medicos"
def slugEconomiaVioleta : String := "ley-organica-para-impulsar-la-economia-violeta"
def slugIgualdadSalarial : String := "ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres"
def slugFutbolista : String := "ley-del-futbolista-profesional"

/-! ### 1. Ley Orgánica de Apoyo Humanitario (art. 20 y DT 20.ª/23.ª concurrentes) -/

/-- Reducción emergente de jornada (art. 20, P1-10): exige fuerza mayor justificada, notificación
    a la autoridad laboral, reducción <= 50 %, período inicial <= 12 meses y una sola renovación <= 12 meses. -/
def reduccionJornadaAHValida
    (fuerzaMayorJustificada notificacionAutoridad : Bool)
    (porcReduccionPB mesesPeriodoInicial mesesRenovacionUnica : Nat) : Bool :=
  fuerzaMayorJustificada &&
  notificacionAutoridad &&
  porcReduccionPB ≤ 5000 &&
  mesesPeriodoInicial ≤ 12 &&
  mesesRenovacionUnica ≤ 12

/-- Remuneración exacta en fracción racional `(num, den)` y mínimo representable en centavos por techo
    para garantizar estrictamente `r * 10000 ≥ rem * 5500` sin vulnerar el piso legal del 55 % (P0-03). -/
def remuneracionReduccionAHExactaQ (remOriginalCentavos porcReduccionPB : Nat) : Option (Nat × Nat) :=
  if porcReduccionPB > 5000 then none
  else
    let pctEfectivo := Nat.max (10000 - porcReduccionPB) 5500
    some (remOriginalCentavos * pctEfectivo, 10000)

def remuneracionReduccionAHCentavos (remOriginalCentavos porcReduccionPB : Nat) : Option Nat :=
  if porcReduccionPB > 5000 then none
  else
    let pctEfectivo := Nat.max (10000 - porcReduccionPB) 5500
    some ((remOriginalCentavos * pctEfectivo + 9999) / 10000)

/-- Suspensión de procesos de coactiva ligados al estado de excepción COVID-19 (Decreto 1017, DT 20.ª y DT 23.ª):
    ambos fundamentos son concurrentes y compatibles (ex-EA05 retirado por contramodelo SAT). -/
def coactivaSuspendidaPorCausasConcurrentes
    (procesoPrevioDecreto1017 entidadPublica tienePagosPendientesEstado : Bool)
    (diaPostEmergencia : Nat) : Bool :=
  if !procesoPrevioDecreto1017 then false
  else
    let porDT20 := tienePagosPendientesEstado && 1 ≤ diaPostEmergencia && diaPostEmergencia ≤ 90
    let porDT23 := entidadPublica && 1 ≤ diaPostEmergencia && diaPostEmergencia ≤ 180
    porDT20 || porDT23

/-! ### 2. Ley de Pasantías en el Sector Empresarial (arts. 6, 7 y 7.1 — P0-04) -/

/-- Estructura completa para evaluar pasantías conforme a los arts. 6 y 7 (P0-04):
    incluye no interferencia con clases/exámenes (art. 6) y afiliación IESS sobre 100 % SBU (art. 7).
    Si cualquiera de las condiciones no cuantitativas es `none`, el evaluador se abstiene (`none`). -/
structure CasoPasantia where
  horasDia : Nat
  diasSemana : Nat
  mesesDuracion : Nat
  estipendioCentavos : Nat
  sbuCentavos : Nat
  sinCruceClasesNiExamenes : Option Bool
  afiliadoIessSobreSbuCompleto : Option Bool
  deriving Repr, DecidableEq, BEq

def requisitosCuantitativosPasantiaValidos (c : CasoPasantia) : Bool :=
  c.horasDia ≤ 6 &&
  c.diasSemana ≤ 5 &&
  c.mesesDuracion ≤ 6 &&
  c.estipendioCentavos * 3 ≥ c.sbuCentavos

def evaluarPasantiaArts6y7 (c : CasoPasantia) : Option Bool :=
  if !requisitosCuantitativosPasantiaValidos c then
    some false
  else match c.sinCruceClasesNiExamenes, c.afiliadoIessSobreSbuCompleto with
  | some true, some true => some true
  | some false, _ | _, some false => some false
  | _, _ => none

/-- Ponderación de inclusión femenina en cuota de pasantes (art. 7.1 / Economía Violeta art. 27). -/
def sumatoriaPasantesDecimas (hombres mujeres : Nat) : Nat :=
  hombres * 10 + mujeres * 15

/-! ### 3. Ley de Defensa del Artesano (arts. 2, 10, 21) y CT art. 285 (P1-10) -/

def calificaTallerArtesanal
    (calificadoJndaYDirigidoPorMaestro : Bool)
    (inversionTaller capitalPeqInd operarios aprendices : Nat) : Bool :=
  calificadoJndaYDirigidoPorMaestro &&
  inversionTaller * 100 ≤ capitalPeqInd * 25 &&
  operarios ≤ 15 &&
  aprendices ≤ 5

def costoTituloArtesanalValido (costoCentavos smvCentavos : Nat) : Bool :=
  costoCentavos * 100 ≤ smvCentavos * 60

/-- Subtotal de aportes personal (8 %) y estatal (13 %) al Seguro del Artesano (art. 21 lits. a-b;
    no incluye las primas actuariales de accidentes/enfermedades del lit. c, P1-10). -/
def subtotalAportePersonalYEstatalArtesanoPct : Nat := 8 + 13

/-! ### 4. Ley de Incremento de Pensiones Jubilares IESS (art. 1, parseada del corpus; enlace con ET03) -/

structure TramoIncrementoPension where
  minCentavos : Nat
  maxCentavos : Option Nat
  incrementoCentavos : Nat
  deriving Repr, DecidableEq, BEq

def tablaIncrementoPensionesArt1 : List TramoIncrementoPension := [
  ⟨0, some 20000, 3000⟩,
  ⟨20001, some 30000, 2500⟩,
  ⟨30001, none, 2000⟩
]

def pensionTrasIncrementoArt1 (pensionCentavos : Nat) : Nat :=
  let rec go : List TramoIncrementoPension → Nat
    | [] => pensionCentavos
    | t :: rest =>
        let ok :=
          match t.maxCentavos with
          | some hi => t.minCentavos ≤ pensionCentavos && pensionCentavos ≤ hi
          | none => t.minCentavos ≤ pensionCentavos
        if ok then pensionCentavos + t.incrementoCentavos else go rest
  go tablaIncrementoPensionesArt1

/-! ### 5. Ley de Escalafón para Médicos (arts. 12 y 14, parseada del corpus) -/

inductive ZonaGeograficaMedicos where
  | ruralGuayasPichincha
  | ruralOtrasSierraCosta
  | cantonesOrientales
  | galapagosORuralOriente
  deriving Repr, DecidableEq, BEq

def bonificacionGeograficaMedicosPB : ZonaGeograficaMedicos → Nat
  | .ruralGuayasPichincha => 1000
  | .ruralOtrasSierraCosta => 2500
  | .cantonesOrientales => 5000
  | .galapagosORuralOriente => 10000

structure TramoAcademicoMedicos where
  puntajeMin : Nat
  puntajeMax : Nat
  pctPB : Nat
  deriving Repr, DecidableEq, BEq

def tablaAcademicaMedicosArt14 : List TramoAcademicoMedicos := [
  ⟨1, 10, 1500⟩,
  ⟨11, 15, 2000⟩,
  ⟨16, 20, 2500⟩,
  ⟨21, 25, 3000⟩,
  ⟨26, 30, 4000⟩
]

def bonificacionAcademicaMedicosPB (puntaje : Nat) : Option Nat :=
  let rec go : List TramoAcademicoMedicos → Option Nat
    | [] => none
    | t :: rest =>
        if t.puntajeMin ≤ puntaje && puntaje ≤ t.puntajeMax then some t.pctPB else go rest
  go tablaAcademicaMedicosArt14

/-! ### 6. Economía Violeta (art. 28), Igualdad Salarial (art. 12) y Futbolista Profesional (arts. 7, 33-34) -/

/-- Cuota de género en directorios (Economía Violeta art. 28, P1-10):
    "por cada 3 integrantes uno de ellos sea de género femenino" -> `mujeres ≥ totalIntegrantes / 3`
    (sin redondeo extralegal en grupos incompletos); se abstiene (`none`) en regímenes sectoriales especiales. -/
def cumpleCuotaDirectorioVioleta (totalIntegrantes mujeres : Nat) (sujetaARegimenSectorialEspecial : Bool) : Option Bool :=
  if sujetaARegimenSectorialEspecial then none
  else if totalIntegrantes < 3 then some true
  else some (mujeres ≥ totalIntegrantes / 3)

def respuestaIgualdadSalarialEnTermino (diasHabiles : Nat) : Bool :=
  diasHabiles ≤ 15

def inscripcionContratoFutbolistaEnPlazo (dias : Nat) : Bool := dias ≤ 15

/-- Carta de libertad (Futbolista arts. 33 y 34, P1-10): > 24 meses consecutivos e ininterrumpidos
    descontando el tiempo de suspensión oficial. -/
def puedePedirCartaLibertad
    (inactividadConsecutivaIninterrumpida : Bool)
    (mesesInactivoTotales mesesSuspendido : Nat) : Bool :=
  inactividadConsecutivaIninterrumpida && (mesesInactivoTotales - mesesSuspendido) > 24

/-! ### Teoremas formales de las leyes especiales de A2 -/

/-- P0-03: garantía exacta del piso salarial del 55 % sin truncamiento perjudicial (`r * 10000 ≥ rem * 5500`). -/
theorem ah_art20_piso_55pct_garantizado (rem red : Nat) (h : red ≤ 5000) :
    ∃ r, remuneracionReduccionAHCentavos rem red = some r ∧ r * 10000 ≥ rem * 5500 := by
  unfold remuneracionReduccionAHCentavos
  have hnot : ¬ (red > 5000) := by omega
  simp only [hnot, ↓reduceIte]
  refine ⟨(rem * Nat.max (10000 - red) 5500 + 9999) / 10000, rfl, ?_⟩
  have hmax : 5500 ≤ Nat.max (10000 - red) 5500 := Nat.le_max_right _ _
  have hmul : rem * 5500 ≤ rem * Nat.max (10000 - red) 5500 := Nat.mul_le_mul_left rem hmax
  omega

/-- P0-03: contraejemplo concreto USD 460,01 con reducción 50 % -> USD 253,01 (nunca USD 253,00). -/
theorem ah_art20_contraejemplo_46001_sin_truncar :
    remuneracionReduccionAHCentavos 46001 5000 = some 25301 ∧
    25301 * 10000 ≥ 46001 * 5500 ∧
    25300 * 10000 < 46001 * 5500 := by
  decide

/-- Retiro de ex-EA05: las causales concurrentes de DT 20.ª y DT 23.ª son compatibles el día 120. -/
theorem ah_coactiva_concurrencia_compatible_dia_120 :
    coactivaSuspendidaPorCausasConcurrentes true true true 120 = true := by
  decide

/-- P0-04: pasantías solo certifican conformidad si constan clases/exámenes y afiliación IESS sobre SBU. -/
theorem pasantia_exige_afiliacion_y_clases :
    evaluarPasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some true, some true⟩ = some true ∧
    evaluarPasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some true, none⟩ = none ∧
    evaluarPasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some false, some true⟩ = some false ∧
    evaluarPasantiaArts6y7 ⟨6, 5, 6, 15333, 46000, some true, some true⟩ = some false := by
  decide

theorem escalafon_medicos_art14_monotona :
    tablaAcademicaMedicosArt14.length = 5 ∧
    bonificacionAcademicaMedicosPB 10 = some 1500 ∧
    bonificacionAcademicaMedicosPB 11 = some 2000 ∧
    bonificacionAcademicaMedicosPB 16 = some 2500 ∧
    bonificacionAcademicaMedicosPB 21 = some 3000 ∧
    bonificacionAcademicaMedicosPB 26 = some 4000 := by
  decide

/-- Enlace ejecutable con ET03 (sin duplicar conteo): doble inversión de monotonicidad en art. 1. -/
theorem inc_pensiones_et03_inversion_testigo :
    pensionTrasIncrementoArt1 20000 = 23000 ∧
    pensionTrasIncrementoArt1 20001 = 22501 ∧
    pensionTrasIncrementoArt1 20001 < pensionTrasIncrementoArt1 20000 := by
  decide

end LeyesEc.Ejecutable.A2.LeyesEspecialesA2
