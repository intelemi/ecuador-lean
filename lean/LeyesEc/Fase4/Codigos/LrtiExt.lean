-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C13

/-!
# LeyesEc.Fase4.Codigos.LrtiExt — Profundización ejecutable de la LRTI (15 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/ley-de-regimen-tributario-interno.jsonl`):
- Art. 4-1: residencia fiscal por permanencia `≥ 183 días`.
- Art. 10-innum-2: rebaja 18 % en `Q4C` cubriendo discapacidad, enfermedades catastróficas, raras y/o huérfanas (100 canastas).
- Art. 11: separación entre saldo legal deducible en liquidación (100 % de pérdida acumulada de últimos 5 ejercicios) y
  compensación ordinaria acotada al 25 % de la utilidad gravable (`Q4C`).
- Art. 13, 27, 37-1, 37-2 y 66: pagos al exterior, bananero, reducciones 10 %/8 %/3 % y vigencia 5 años del crédito tributario IVA.
- Art. 27-1: tablas agropecuarias local y exportación en **centavos exactos** (`Q4C` con denominador `10000`, cero truncamiento:
  USD 20.001,00 produce exactamente `USD 0,01` = 1 centavo).
- Arts. 39-2 y 39-2-1: dividendos incluyendo exención a establecimientos permanentes en Ecuador, y tabla de utilidades no distribuidas en `Q4C`.
- Arts. 72, 74, 74-innum-1 y 82: devoluciones IVA y tarifas ICE para vehículos `≤ 3,5` toneladas contemplando las 4 categorías
  (camionetas, furgonetas, camiones y vehículos de rescate).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Beneficiarios objetivos de devolución del IVA (LRTI arts. 72, 74 y 74-innum-1). -/
inductive TipoDevolucionIVALRTI where
  | exportador
  | personaConDiscapacidad
  | adultoMayor
  deriving DecidableEq, Repr

/-- Art. 4-1 lit. a LRTI: residencia fiscal por permanencia ≥ 183 días calendario en el ejercicio fiscal. -/
def esResidentePorPermanenciaArt4_1LRTI (diasEnEcuador : Nat) : Bool :=
  diasEnEcuador ≥ 183

/-- Art. 10 innumerado 2 LRTI: número de canastas familiares básicas (0→7, 1→9, 2→11, 3→14, 4→17, ≥5→20;
    discapacidad, enfermedad catastrófica, rara y/o huérfana → 100). -/
def canastasGastosPersonalesArt10Innum2LRTI
    (cargas : Nat) (conDiscapacidadOCatastroficaRaraOHuerfana : Bool) : Nat :=
  if conDiscapacidadOCatastroficaRaraOHuerfana then 100
  else match cargas with
    | 0 => 7
    | 1 => 9
    | 2 => 11
    | 3 => 14
    | 4 => 17
    | _ => 20

/-- Art. 10 innumerado 2 LRTI: rebaja exacta en `Q4C` (`18 %` del menor entre gastos declarados y tope de canastas,
    acotada al IR causado sin derecho a devolución). -/
def rebajaGastosPersonalesExactaArt10Innum2LRTI
    (gastosDeclaradosCentavos valorCanastaCentavos cargas irCausadoCentavos : Nat)
    (conDiscapacidadOCatastroficaRaraOHuerfana : Bool) : Q4C :=
  let tope := canastasGastosPersonalesArt10Innum2LRTI cargas conDiscapacidadOCatastroficaRaraOHuerfana * valorCanastaCentavos
  let base := Nat.min gastosDeclaradosCentavos tope
  Q4C.min { num := base * 18, den := 100 } { num := irCausadoCentavos * 100, den := 100 }

/-- Art. 11 LRTI: saldo legal deducible de pérdidas tributarias en `Q4C` (en liquidación es deducible en su totalidad
    sin tope del 25 %; en operación ordinaria máx 25 % de utilidad gravable durante los 5 ejercicios siguientes). -/
def saldoDeduciblePerdidaArt11LRTI
    (periodosDesdePerdida utilidadGravableCentavos perdidaAcumuladaCentavos : Nat) (enLiquidacion : Bool) : Q4C :=
  if periodosDesdePerdida = 0 || periodosDesdePerdida > 5 then
    { num := 0, den := 4 }
  else if enLiquidacion then
    { num := perdidaAcumuladaCentavos * 4, den := 4 }
  else
    Q4C.min { num := perdidaAcumuladaCentavos * 4, den := 4 } { num := utilidadGravableCentavos, den := 4 }

/-- Art. 13 LRTI: deducibilidad sin retención de importaciones de bienes y financiamiento externo calificado dentro de tasa máx JPRF. -/
def pagoExteriorExentoRetencionArt13LRTI
    (esImportacionBienes esFinanciamientoExternoCalificadoYRegistrado dentroTasaMaxJPRF : Bool) : Bool :=
  esImportacionBienes || (esFinanciamientoExternoCalificadoYRegistrado && dentroTasaMaxJPRF)

/-- Art. 27 LRTI: banda legal en puntos básicos del impuesto único bananero (producción local `[125, 200]` pb o `100` pb
    microproductor/buenas prácticas; exportación `300` pb = 3 %). -/
def tarifaBananeroPBArt27LRTI (esExportacion esMicroOBuenasPracticas : Bool) : Nat × Nat :=
  if esExportacion then (300, 300)
  else if esMicroOBuenasPracticas then (100, 100)
  else (125, 200)

/-- Art. 27-1 LRTI: impuesto a la renta único agropecuario local en **centavos exactos** (`Q4C` con denominador `10000`).
    Entrada `ingresosCentavos` en centavos (ej. USD 20.001,00 = `2000100` → `10000 / 10000 = 1` centavo = USD 0,01). -/
def irAgropecuarioLocalExactoArt27_1LRTI (ingresosCentavos : Nat) : Q4C :=
  if ingresosCentavos ≤ 2000000 then
    { num := 0, den := 10000 }
  else if ingresosCentavos ≤ 30000000 then
    { num := (ingresosCentavos - 2000000) * 100, den := 10000 }
  else if ingresosCentavos ≤ 100000000 then
    { num := 280000 * 10000 + (ingresosCentavos - 30000000) * 140, den := 10000 }
  else if ingresosCentavos ≤ 500000000 then
    { num := 1260000 * 10000 + (ingresosCentavos - 100000000) * 160, den := 10000 }
  else
    { num := 7660000 * 10000 + (ingresosCentavos - 500000000) * 180, den := 10000 }

/-- Art. 27-1 LRTI: impuesto a la renta único agropecuario exportación en **centavos exactos** (`Q4C` con denominador `10000`). -/
def irAgropecuarioExportExactoArt27_1LRTI (ingresosCentavos : Nat) : Q4C :=
  if ingresosCentavos ≤ 30000000 then
    { num := ingresosCentavos * 130, den := 10000 }
  else if ingresosCentavos ≤ 100000000 then
    { num := 390000 * 10000 + (ingresosCentavos - 30000000) * 160, den := 10000 }
  else if ingresosCentavos ≤ 500000000 then
    { num := 1510000 * 10000 + (ingresosCentavos - 100000000) * 180, den := 10000 }
  else
    { num := 8710000 * 10000 + (ingresosCentavos - 500000000) * 200, den := 10000 }

/-- Arts. 37-1 y 37-2 LRTI: reducción de tarifa IR por reinversión (10 % prioritarios / 8 % otros) y nuevas inversiones (3 pp hasta 15 años). -/
def reduccionIRReinversionPctArt37_1LRTI (esProyectoPrioritario : Bool) : Nat :=
  if esProyectoPrioritario then 10 else 8

def aplicaReduccionNuevaInversionArt37_2LRTI (aniosDesdePrimerasUtilidades : Nat) : Bool :=
  (aniosDesdePrimerasUtilidades ≥ 1) && (aniosDesdePrimerasUtilidades ≤ 15)

/-- Art. 39-2 LRTI: tarifa porcentual del impuesto único a dividendos (0 % si perceptor es sociedad residente o establecimiento
    permanente en Ecuador; 14 % sobre la porción con incumplimiento de composición societaria o cadena en paraíso con BE residente;
    10 % no residente con BE no residente; 12 % regla general). -/
def tarifaDividendosPctArt39_2LRTI
    (perceptorSociedadOEstablecimientoPermanenteEnEcuador esNoResidente benefEfectivoResidente
     cadenaParaiso porcionIncumpleComposicion : Bool) : Nat :=
  if perceptorSociedadOEstablecimientoPermanenteEnEcuador then 0
  else if porcionIncumpleComposicion || (cadenaParaiso && benefEfectivoResidente) then 14
  else if esNoResidente && (!benefEfectivoResidente) then 10
  else 12

/-- Art. 39-2-1 LRTI: impuesto exacto a utilidades acumuladas no distribuidas en `Q4C` (centavos exactos sobre `10000`). -/
def impuestoUtilidadesNoDistribuidasExactoArt39_2_1LRTI (saldoCentavos : Nat) : Q4C :=
  if saldoCentavos ≤ 10000000 then { num := 0, den := 10000 }
  else if saldoCentavos ≤ 100000000 then { num := saldoCentavos * 75, den := 10000 }
  else if saldoCentavos ≤ 1000000000 then { num := saldoCentavos * 125, den := 10000 }
  else if saldoCentavos ≤ 10000000000 then { num := saldoCentavos * 175, den := 10000 }
  else if saldoCentavos ≤ 50000000000 then { num := saldoCentavos * 225, den := 10000 }
  else { num := saldoCentavos * 250, den := 10000 }

/-- Arts. 66, 72, 74 y 74-innum-1 LRTI: vigencia de crédito tributario IVA (5 años) y base máxima mensual de devolución (`2 × SBU`). -/
def creditoTributarioIVAVigenteArt66LRTI (aniosDesdeExigibilidad : Nat) : Bool :=
  aniosDesdeExigibilidad ≤ 5

def baseMaxMensualDevolucionIVAArt74LRTI (tipo : TipoDevolucionIVALRTI) (sbuCentavos : Nat) : Eval4C Nat :=
  match tipo with
  | .personaConDiscapacidad => .determinado (2 * sbuCentavos)
  | .adultoMayor            => .determinado (2 * sbuCentavos)
  | .exportador             => .indeterminadoL4 "LRTI art. 72: devolución a exportadores depende del IVA efectivamente pagado en adquisiciones exportadas."

/-- Art. 82 Grupo II LRTI: tarifa porcentual ad valorem ICE para vehículos terrestres `≤ 3,5` toneladas de carga,
    contemplando las 4 categorías del tramo 5 % hasta USD 30.000 (camionetas, furgonetas, camiones y rescate). -/
def tarifaICEVehiculoPctArt82LRTI
    (pvpUSD : Nat) (capacidadCargaHasta3500Kg esCamionetaFurgonetaCamionORescate : Bool) : Eval4C Nat :=
  if !capacidadCargaHasta3500Kg then
    .entradaInvalida "LRTI art. 82 Grupo II num. 1: la escala aplica únicamente a vehículos de hasta 3,5 toneladas de carga."
  else if pvpUSD ≤ 20000 then .determinado 5
  else if pvpUSD ≤ 30000 then .determinado (if esCamionetaFurgonetaCamionORescate then 5 else 10)
  else if pvpUSD ≤ 40000 then .determinado 15
  else if pvpUSD ≤ 50000 then .determinado 20
  else if pvpUSD ≤ 60000 then .determinado 25
  else if pvpUSD ≤ 70000 then .determinado 30
  else .determinado 35

/-- Certifica la monotonicidad estricta de la tabla de canastas de gastos personales (art. 10-innum-2 LRTI). -/
theorem f4c_lrti_art10_innum2_canastas_estrictamente_crecientes :
    canastasGastosPersonalesArt10Innum2LRTI 0 false < canastasGastosPersonalesArt10Innum2LRTI 1 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 1 false < canastasGastosPersonalesArt10Innum2LRTI 2 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 2 false < canastasGastosPersonalesArt10Innum2LRTI 3 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 3 false < canastasGastosPersonalesArt10Innum2LRTI 4 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 4 false < canastasGastosPersonalesArt10Innum2LRTI 5 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 5 false < canastasGastosPersonalesArt10Innum2LRTI 0 true := by
  decide

/-- Certifica que en centavos exactos un ingreso de USD 20.001,00 (`2000100` ctvs) causa exactamente 1 centavo (`10000/10000`)
    y verifica la continuidad exacta en todos los cortes de art. 27-1 LRTI. -/
theorem f4c_lrti_art27_1_precision_centavos_y_continuidad :
    irAgropecuarioLocalExactoArt27_1LRTI 2000100 = { num := 10000, den := 10000 } ∧
    irAgropecuarioLocalExactoArt27_1LRTI 30000000 = { num := 280000 * 10000, den := 10000 } ∧
    irAgropecuarioLocalExactoArt27_1LRTI 100000000 = { num := 1260000 * 10000, den := 10000 } ∧
    irAgropecuarioLocalExactoArt27_1LRTI 500000000 = { num := 7660000 * 10000, den := 10000 } ∧
    irAgropecuarioExportExactoArt27_1LRTI 30000000 = { num := 390000 * 10000, den := 10000 } ∧
    irAgropecuarioExportExactoArt27_1LRTI 100000000 = { num := 1510000 * 10000, den := 10000 } ∧
    irAgropecuarioExportExactoArt27_1LRTI 500000000 = { num := 8710000 * 10000, den := 10000 } := by
  decide

/-- Certifica la deducibilidad íntegra en liquidación (sin tope 25 %) y el tope exacto del 25 % fuera de liquidación (art. 11 LRTI). -/
theorem f4c_lrti_art11_liquidacion_vs_ordinario (per util perd : Nat) :
    saldoDeduciblePerdidaArt11LRTI 1 100 500 true = { num := 2000, den := 4 } ∧
    Q4C.le (saldoDeduciblePerdidaArt11LRTI per util perd false) { num := util, den := 4 } = true := by
  refine ⟨rfl, ?_⟩
  simp only [saldoDeduciblePerdidaArt11LRTI, Bool.false_eq_true, ↓reduceIte, Q4C.min, Q4C.le]
  split
  · simp
  · by_cases hcmp : perd * 4 * 4 ≤ util * 4 <;> simp [hcmp] <;> omega

/-- Certifica exención de dividendos para establecimiento permanente (art. 39-2) y control de carga 3,5 t en ICE (art. 82). -/
theorem f4c_lrti_art39_2_y_art82 :
    tarifaDividendosPctArt39_2LRTI true true false false false = 0 ∧
    tarifaICEVehiculoPctArt82LRTI 25000 true true = .determinado 5 ∧
    tarifaICEVehiculoPctArt82LRTI 25000 true false = .determinado 10 ∧
    (match tarifaICEVehiculoPctArt82LRTI 25000 false true with | .entradaInvalida _ => true | _ => false) = true := by
  decide

/-- Lista de 15 anclas literales NUEVAS (id, índice real en corpus) verificadas en `ley-de-regimen-tributario-interno`. -/
def anclasNuevas_lrti : List (String × Nat) := [
  ("art-4-1", 5),
  ("art-10-innum-2", 27),
  ("art-11", 30),
  ("art-13", 32),
  ("art-27", 53),
  ("art-27-1", 54),
  ("art-37-1", 77),
  ("art-37-2", 78),
  ("art-39-2", 85),
  ("art-39-2-1", 86),
  ("art-66", 130),
  ("art-72", 139),
  ("art-74", 148),
  ("art-74-innum-1", 149),
  ("art-82", 161)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `ley-de-regimen-tributario-interno` (control de 0 solape). -/
def anclasPreviasA1A6_lrti : List String := ["art-10", "art-100", "art-36", "art-37", "art-45", "art-50", "art-55-innum-1", "art-65", "art-97-6"]

/-- Certifica en kernel que las 15 anclas nuevas de `ley-de-regimen-tributario-interno` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_lrti_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas_lrti = true := by
  decide +kernel

/-- Certifica en kernel que las 15 anclas nuevas de `ley-de-regimen-tributario-interno` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_lrti_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_lrti.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_lrti.map Prod.fst) anclasPreviasA1A6_lrti = true ∧
    anclasNuevas_lrti.length = 15 := by
  decide +kernel

end LeyesEc.Fase4
