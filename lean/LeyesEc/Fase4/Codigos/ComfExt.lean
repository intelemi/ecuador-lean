-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C05

/-!
# LeyesEc.Fase4.Codigos.ComfExt — Profundización ejecutable del COMF (16 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-monetario-y-financiero.jsonl`):
- Art. 165: capital suscrito y pagado en el intervalo `[50 %, 100 %]` del capital autorizado (verifica techo y piso).
- Art. 168: reserva legal `≥ 50 %` del capital suscrito y pagado o aporte anual `≥ 10 %` de utilidades.
- Arts. 190 y 193: solvencia diferenciando patrimonio técnico total (`≥ 9 %` APR), patrimonio técnico primario
  (exigencias adicionales contracíclica `[0,5–2,5 %]` y sistémica `[1,0–3,5 %]`), activos totales y contingentes
  (`≥ 4 %` para público, privado y SFPS seg. 1–2; abstención L4 para SFPS seg. 3–5 regulados por la JPRF) y filiales extranjeras `> 20 %`.
- Art. 195: dación en pago (tenencia máx 1 año; luego provisión 1/12 mensual).
- Arts. 169, 212–213, 215–216 y 450: propiedad con influencia `≥ 25 %`, solo sujeto `≥ 20 %`, vinculación diferenciando
  num. 1 (`≥ 1 %`), num. 3 (`> 3 %`), num. 5 (`> 12 %`), num. 7 (`≥ 3 %`) y ausencia de vinculación por propiedad en público/SFPS;
  crédito a empleados con techo legal 25 FBE + abstención L4 si falta límite JPRF; cupos COAC seg. 1 (`10 % / 1 %`).
- Arts. 283–284 y 303: supervisión intensiva en unidades exactas (`2 años` calendario vs `360 días` sin aproximación)
  y liquidación forzosa parametrizada con mínimos aplicables y mora en Seguro de Depósitos o Fondo de Liquidez.
- Arts. 328 y 333: cobertura COSEDE y acceso al Fondo de Liquidez.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Sector financiero a efectos de solvencia, vinculación y COSEDE (COMF arts. 190, 215, 328). -/
inductive SectorFinancieroCOMF where
  | publico
  | privado
  | sfpsSegmento1o2
  | sfpsOtrosSegmentos
  deriving DecidableEq, Repr

/-- Plazo máximo de supervisión intensiva en sus unidades literales exactas (COMF art. 284). -/
inductive PlazoSupervisionCOMF where
  | aniosCalendario (n : Nat)
  | diasCalendario (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 165 COMF: el capital suscrito y pagado debe ser al menos el 50 % y no superar el 100 % del capital autorizado. -/
def cumpleCapitalSuscritoArt165COMF (capitalAutorizado capitalSuscritoPagado : Nat) : Bool :=
  (capitalAutorizado > 0) && (2 * capitalSuscritoPagado ≥ capitalAutorizado) && (capitalSuscritoPagado ≤ capitalAutorizado)

/-- Art. 168 COMF: reserva legal ≥ 50 % del capital suscrito y pagado o aporte anual ≥ 10 % de utilidades. -/
def cumpleReservaLegalArt168COMF
    (capitalSuscritoPagado fondoReserva utilidadAnual aporteAnual : Nat) : Bool :=
  (2 * fondoReserva ≥ capitalSuscritoPagado) || (10 * aporteAnual ≥ utilidadAnual)

/-- Art. 190 y art. 193 COMF: verificación de solvencia distinguiendo patrimonio técnico total (`≥ 9 %` APR),
    patrimonio técnico primario (colchones contracíclico `[50, 250]` pb y sistémico `[100, 350]` pb), activos totales
    y contingentes (`≥ 4 %` salvo SFPS segmentos 3–5 en L4) y entrada inválida si un colchón está fuera de banda. -/
def cumpleSolvenciaArt190COMF
    (sector : SectorFinancieroCOMF)
    (patTecnicoTotal patTecnicoPrimario activosPonderados activosTotalesYContingentes
     minimoPrimarioBasePB recargoContraciclicoPB recargoSistemicoPB : Nat) : Eval4C Bool :=
  let contraValido := (recargoContraciclicoPB = 0) || (50 ≤ recargoContraciclicoPB && recargoContraciclicoPB ≤ 250)
  let sistValido := (recargoSistemicoPB = 0) || (100 ≤ recargoSistemicoPB && recargoSistemicoPB ≤ 350)
  if !(contraValido && sistValido) then
    .entradaInvalida "COMF art. 190: recargos adicionales fuera de las bandas legales [0,5–2,5 %] / [1,0–3,5 %]."
  else
    match sector with
    | .sfpsOtrosSegmentos =>
        .indeterminadoL4 "COMF art. 190 inc. final: el porcentaje sobre activos totales y contingentes para segmentos 3–5 SFPS lo fija la JPRF."
    | _ =>
        let cumpleAPR := patTecnicoTotal * 10000 ≥ 900 * activosPonderados
        let tasaPrimarioPB := minimoPrimarioBasePB + recargoContraciclicoPB + recargoSistemicoPB
        let cumplePrimario := patTecnicoPrimario * 10000 ≥ tasaPrimarioPB * activosPonderados
        let cumpleApalancamiento := patTecnicoTotal * 100 ≥ 4 * activosTotalesYContingentes
        .determinado (cumpleAPR && cumplePrimario && cumpleApalancamiento)

/-- Art. 193 COMF: aplica solvencia mínima ecuatoriana (9 %) a filiales financieras extranjeras con participación > 20 %. -/
def aplicaSolvenciaFilialExtranjeraArt193COMF (pctParticipacionEcuatoriana : Nat) : Bool :=
  pctParticipacionEcuatoriana > 20

/-- Art. 195 COMF: en bienes recibidos en dación en pago, vencido el primer año sin enajenación corresponde provisión
    de un doceavo (`1/12`) mensual sobre el valor en libros (en `Q4C`). -/
def provisionMensualDacionArt195COMF (mesesTenencia valorLibrosCentavos : Nat) : Q4C :=
  if mesesTenencia ≤ 12 then { num := 0, den := 12 } else { num := valorLibrosCentavos, den := 12 }

/-- Arts. 169, 212, 213, 215 y 216 COMF: clasificación de propiedad con influencia (`≥ 25 %`), solo sujeto (`≥ 20 %`),
    y vinculación diferenciada por sector y numeral (num. 1 `≥ 1 %`, num. 3 `> 3 %`, num. 5 `> 12 %`, num. 7 `≥ 3 %`). -/
def tienePropiedadConInfluenciaArt169COMF (pctCapital : Nat) : Bool := pctCapital ≥ 25
def esPresuncionSoloSujetoArt213COMF (pctCapitalComun : Nat) : Bool := pctCapitalComun ≥ 20

def esVinculadoArt215_216COMF
    (sector : SectorFinancieroCOMF)
    (pctCapitalEntidad pctSociedadAdminNum3 pctPaqueteParientes3y4Num5 pctSociedadParientesNum7 : Nat) : Bool :=
  let vincPropiedad :=
    match sector with
    | .privado => (pctCapitalEntidad ≥ 1) || (pctPaqueteParientes3y4Num5 > 12)
    | _        => false  -- art. 215 inc. 3: no existe vinculación por propiedad en público y SFPS
  vincPropiedad || (pctSociedadAdminNum3 > 3) || (pctSociedadParientesNum7 ≥ 3)

/-- Art. 215 inc. 4 COMF: techo legal absoluto `25 × FBE` para créditos a empleados no administradores; si está dentro
    del techo legal pero falta la resolución de la JPRF con el límite operativo, se abstiene en L4. -/
def evaluarCreditoEmpleadoArt215COMF
    (creditoCentavos fbeCentavos : Nat) (limiteJPRFCentavos : Option Nat) : Eval4C Bool :=
  if creditoCentavos > 25 * fbeCentavos then
    .determinado false
  else
    match limiteJPRFCentavos with
    | some lim => .determinado (creditoCentavos ≤ lim)
    | none     => .indeterminadoL4 "COMF art. 215 inc. 4: dentro del techo legal 25 FBE, requiere límite concreto fijado por la JPRF."

/-- Art. 450 COMF: cupo de crédito COAC segmento 1 (`≤ 10 %` PT grupo, `≤ 1 %` PT individual). -/
def cumpleCupoCoacSeg1Art450COMF (patTecnico cupoGrupo cupoIndividual : Nat) : Bool :=
  (cupoGrupo * 100 ≤ 10 * patTecnico) && (cupoIndividual * 100 ≤ patTecnico)

/-- Arts. 283, 284 y 303 COMF: gatillo cuantitativo parametrizado de liquidación forzosa (solvencia `< 50 %` del mínimo
    requerido, pérdidas `≥ 50 %` capital no cubiertas, mora `≥ 2 meses` en Seguro de Depósitos o Fondo de Liquidez,
    acefalía `> 30 días`). -/
def incurreLiquidacionForzosaArt303COMF
    (indicadorSolvenciaPB minimoRequeridoPB perdidasNetas capitalPagado
     mesesMoraSeguroDepositos mesesMoraFondoLiquidez diasAcefalia : Nat) : Bool :=
  (2 * indicadorSolvenciaPB < minimoRequeridoPB) ||
  (capitalPagado > 0 && 2 * perdidasNetas ≥ capitalPagado) ||
  (mesesMoraSeguroDepositos ≥ 2) ||
  (mesesMoraFondoLiquidez ≥ 2) ||
  (diasAcefalia > 30)

/-- Art. 284 COMF: plazo máximo de supervisión intensiva en sus unidades literales (`2 años` vs `360 días`). -/
def plazoMaxSupervisionArt284COMF (porDeficienciaPatrimonial : Bool) : PlazoSupervisionCOMF :=
  if porDeficienciaPatrimonial then .diasCalendario 360 else .aniosCalendario 2

/-- Arts. 328 y 333 COMF: monto protegido COSEDE en centavos (`max(2 × FBE, USD 32.000)` para privado y SFPS seg. 1;
    abstención L4 para otros segmentos SFPS) y elegibilidad al Fondo de Liquidez (`art. 333`). -/
def coberturaCosedeCentavosArt328COMF (esPrivadoOSfpsSeg1 : Bool) (fbeCentavos : Nat) : Eval4C Nat :=
  if esPrivadoOSfpsSeg1 then
    .determinado (Nat.max (2 * fbeCentavos) 3200000)
  else
    .indeterminadoL4 "COMF art. 328 inc. 3: cobertura de segmentos 2–5 SFPS la define la JPRF (techo ≤ seg. 1)."

def accedeFondoLiquidezArt333COMF (cumpleSolvenciaArt190 administroLiquidezRegulada : Bool) : Bool :=
  cumpleSolvenciaArt190 && administroLiquidezRegulada

/-- Certifica que el capital suscrito y pagado debe quedar acotado en `[50 %, 100 %]` del capital autorizado (art. 165 COMF). -/
theorem f4c_comf_art165_banda_capital :
    cumpleCapitalSuscritoArt165COMF 100 49 = false ∧
    cumpleCapitalSuscritoArt165COMF 100 50 = true ∧
    cumpleCapitalSuscritoArt165COMF 100 100 = true ∧
    cumpleCapitalSuscritoArt165COMF 100 150 = false := by
  decide

/-- Certifica que la cobertura COSEDE de bancos privados y SFPS seg. 1 nunca cae por debajo de USD 32.000,00 (art. 328 COMF). -/
theorem f4c_comf_art328_piso_32000 (fbe : Nat) :
    match coberturaCosedeCentavosArt328COMF true fbe with
    | .determinado v => v ≥ 3200000 ∧ v ≥ 2 * fbe
    | _ => False := by
  simp only [coberturaCosedeCentavosArt328COMF, ↓reduceIte]
  exact ⟨Nat.le_max_right _ _, Nat.le_max_left _ _⟩

/-- Certifica que recargos fuera de banda en art. 190 producen `.entradaInvalida` (no `.indeterminadoL4`) y que
    cumplir el mínimo requerido excluye la causal del art. 303 num. 7. -/
theorem f4c_comf_art190_y_303_exactos (ind minReq : Nat) (h : ind ≥ minReq) :
    (match cumpleSolvenciaArt190COMF .privado 10 10 100 100 600 10 0 with | .entradaInvalida _ => true | _ => false) = true ∧
    ¬ (2 * ind < minReq) := by
  refine ⟨by decide, by omega⟩

/-- Certifica la diferenciación exacta entre art. 216 num. 3 (`> 3 %`) y num. 7 (`≥ 3 %`) y la ausencia de vinculación
    por propiedad en el sector público/SFPS (art. 215 inc. 3 COMF). -/
theorem f4c_comf_art216_umbrales_exactos :
    esVinculadoArt215_216COMF .privado 0 3 0 0 = false ∧
    esVinculadoArt215_216COMF .privado 0 4 0 0 = true ∧
    esVinculadoArt215_216COMF .privado 0 0 0 3 = true ∧
    esVinculadoArt215_216COMF .sfpsSegmento1o2 5 0 0 0 = false := by
  decide

/-- Lista de 16 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-organico-monetario-y-financiero`. -/
def anclasNuevas_comf : List (String × Nat) := [
  ("art-165", 209),
  ("art-168", 212),
  ("art-169", 213),
  ("art-190", 234),
  ("art-193", 238),
  ("art-195", 240),
  ("art-212", 259),
  ("art-213", 260),
  ("art-215", 262),
  ("art-216", 263),
  ("art-283", 332),
  ("art-284", 333),
  ("art-303", 352),
  ("art-328", 377),
  ("art-333", 382),
  ("art-450", 508)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-organico-monetario-y-financiero` (control de 0 solape). -/
def anclasPreviasA1A6_comf : List String := ["art-160", "art-161", "art-162", "art-163", "art-210", "art-260", "art-264", "libro-iii-ley-general-de-seguros-codific--art-42"]

/-- Certifica en kernel que las 16 anclas nuevas de `codigo-organico-monetario-y-financiero` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_comf_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas_comf = true := by
  decide +kernel

/-- Certifica en kernel que las 16 anclas nuevas de `codigo-organico-monetario-y-financiero` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_comf_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_comf.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_comf.map Prod.fst) anclasPreviasA1A6_comf = true ∧
    anclasNuevas_comf.length = 16 := by
  decide +kernel

end LeyesEc.Fase4
