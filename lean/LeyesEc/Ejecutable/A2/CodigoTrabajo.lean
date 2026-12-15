-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A2.CodigoTrabajo

open LeyesEc.Ejecutable

def slugCT : String := "codigo-del-trabajo"

/-- Prohibición de retener más del 10 % de la remuneración por multas (art. 44 lit. b CT, P0-01).
    Evaluación exacta sin truncamiento: `retencion * 100 ≤ remuneracion * 10` (equivale a `<= 10 %`). -/
def retencionMultaCTPermitida (retencionCentavos remuneracionCentavos : Nat) : Bool :=
  retencionCentavos * 100 ≤ remuneracionCentavos * 10

/-- Límite semanal de jornadas obligatorias (art. 50 CT, P0-02):
    máximo 5 jornadas en la semana y máximo 40 horas hebdomadarias. -/
def jornadaSemanalArt50Valida (jornadasSemana horasSemana : Nat) : Bool :=
  jornadasSemana ≤ 5 && horasSemana ≤ 40

/-- Tipo de jornada ordinaria o especial con presupuestos legales explícitos (arts. 47, 47.1, 47.2, 49, 136 CT, P1-08). -/
inductive TipoJornadaCT where
  | ordinaria
  | subsuelo (conProlongacionExcepcional1h : Bool)
  | nocturna
  | adolescente
  | prolongada (pactoEscritoYExcepcionalidad : Bool)
  | reducidaConsensual (acuerdoYAutorizacionMdt : Bool) (mesesAplicados : Nat)
  deriving Repr, DecidableEq, BEq

def jornadaCTValida (tipo : TipoJornadaCT) (horasDia horasSemana : Nat) : Bool :=
  match tipo with
  | .ordinaria => horasDia ≤ 8 && horasSemana ≤ 40
  | .subsuelo prol =>
      if prol then horasDia ≤ 7 && horasSemana ≤ 35 else horasDia ≤ 6 && horasSemana ≤ 30
  | .nocturna => horasDia ≤ 8 && horasSemana ≤ 40
  | .adolescente => horasDia ≤ 6 && horasSemana ≤ 30
  | .prolongada habil => habil && horasDia ≤ 10 && horasSemana ≤ 40
  | .reducidaConsensual habil meses =>
      habil && meses ≤ 12 && horasSemana ≥ 30 && horasSemana ≤ 40 && horasDia ≤ 8

/-- Multiplicador porcentual (en puntos base: 10000 = 100 %) de la hora según recargo (arts. 49 y 55 CT). -/
inductive TipoHoraCT where
  | diurnaOrdinaria            -- 100 %
  | nocturnaOrdinaria          -- art. 49: +25 % = 125 %
  | suplementariaHasta24h      -- art. 55 num. 2: +50 % = 150 %
  | suplementariaMadrugada     -- art. 55 num. 2 (24h00-06h00): +100 % = 200 %
  | extraordinariaSabDom       -- art. 55 num. 4: +100 % = 200 %
  deriving Repr, DecidableEq, BEq

def factorHoraCTPB : TipoHoraCT → Nat
  | .diurnaOrdinaria => 10000
  | .nocturnaOrdinaria => 12500
  | .suplementariaHasta24h => 15000
  | .suplementariaMadrugada => 20000
  | .extraordinariaSabDom => 20000

/-- Horas suplementarias válidas (art. 55 CT): exige convenio escrito, autorización del inspector
    y límites de 4 horas diarias y 12 horas semanales (P1-08). -/
def horasSuplementariasValidas (horasDia horasSemana : Nat) (convenioEscritoYAutorizacionInspector : Bool) : Bool :=
  convenioEscritoYAutorizacionInspector && horasDia ≤ 4 && horasSemana ≤ 12

/-- Vacaciones anuales legales supletorias SIN mejora por contrato individual o colectivo (art. 69 CT, P1-08):
    - Adultos: 15 días + 1 día por cada año excedente tras 5 años con el mismo empleador (máx +15 => 30 días).
    - Menores de 16 años: 20 días; adolescentes 16-17 años (lectura armónica >= 16): 18 días.
    Nota: el art. 69 permite expresamente ampliar el tope mediante contrato individual o colectivo. -/
def diasVacacionesLegalesMinimasSinMejoraCT (edad aniosMismaEmpresa : Nat) : Nat :=
  if edad < 16 then
    20
  else if edad < 18 then
    18
  else
    let adicionales := if aniosMismaEmpresa > 5 then Nat.min (aniosMismaEmpresa - 5) 15 else 0
    15 + adicionales

/-- Participación exacta en utilidades líquidas (art. 97 CT, P1-05) en fracción racional `(num, den)`:
    10 % trabajadores + 5 % cargas familiares = 15 % total sin truncamiento. -/
def utilidadesTrabajadoresQ (utilidadLiquidaCentavos : Nat) : Nat × Nat :=
  (utilidadLiquidaCentavos * 10, 100)

def utilidadesCargasQ (utilidadLiquidaCentavos : Nat) : Nat × Nat :=
  (utilidadLiquidaCentavos * 5, 100)

def utilidadesTotalQ (utilidadLiquidaCentavos : Nat) : Nat × Nat :=
  (utilidadLiquidaCentavos * 15, 100)

/-- Decimotercera (art. 111) y decimocuarta (art. 113) en fracción racional exacta `(num, den)`
    y descomposición mensual `(cuotaMensualPiso, residuoAnual)` con conservación exacta (P1-05). -/
def decimoMensualQ (baseAnualCentavos : Nat) : Nat × Nat :=
  (baseAnualCentavos, 12)

def decimoMensualConResiduo (baseAnualCentavos : Nat) : Nat × Nat :=
  (baseAnualCentavos / 12, baseAnualCentavos % 12)

/-- Licencia de maternidad remunerada en días (art. 152 inc. 1 CT): 12 semanas (84 d) + 10 d si múltiple. -/
def diasMaternidadCT (partoMultiple : Bool) : Nat :=
  84 + (if partoMultiple then 10 else 0)

/-- Escenario clínico de paternidad remunerada (art. 152 incs. 2-3 CT tras LOCH 2023).
    Cuando concurre enfermedad degenerativa/terminal/discapacidad severa con cesárea/múltiple o
    prematuridad, el texto legal no fija una regla expresa de prioridad ni absorción; el motor
    se abstiene (`none`) en lugar de imponer una prioridad extralegal (retiro de ex-EA06). -/
structure CasoPaternidadCT where
  cesareaOMultiple : Bool := false
  prematuroOCuidadoEspecial : Bool := false
  enfermedadDegenerativaODiscapacidadSevera : Bool := false
  deriving Repr, DecidableEq, BEq

def diasPaternidadCT (c : CasoPaternidadCT) : Option Nat :=
  if c.enfermedadDegenerativaODiscapacidadSevera then
    if c.cesareaOMultiple || c.prematuroOCuidadoEspecial then
      none
    else
      some 25
  else
    some (15 + (if c.cesareaOMultiple then 5 else 0) + (if c.prematuroOCuidadoEspecial then 8 else 0))

/-- Bonificación por desahucio exacta en fracción racional `(num, den)` (art. 185 CT, P1-05):
    25 % de la última remuneración mensual por cada año completo de servicio. -/
def bonificacionDesahucioCTQ (remuneracionMensualCentavos aniosCompletos : Nat) : Nat × Nat :=
  (remuneracionMensualCentavos * 25 * aniosCompletos, 100)

/-- Meses de indemnización MÍNIMA legal por despido intempestivo SIN mejora por mutuo acuerdo
    (art. 188 CT, P1-08): <= 3 años -> 3 meses; > 3 años -> min(años, 25), fracción = año completo.
    Nota: el art. 188 permite mejorarla por mutuo acuerdo y fija base promedio anual para destajo. -/
def mesesDespidoMinimoLegalSinMejoraCT (aniosCompletos : Nat) (tieneFraccion : Bool) : Nat :=
  let anios := aniosCompletos + (if tieneFraccion then 1 else 0)
  if anios == 0 then 0
  else if anios ≤ 3 then 3
  else Nat.min anios 25

def indemnizacionDespidoMinimoLegalCT (remBaseMensualCentavos aniosCompletos : Nat) (tieneFraccion : Bool) : Nat :=
  remBaseMensualCentavos * mesesDespidoMinimoLegalSinMejoraCT aniosCompletos tieneFraccion

/-- Derecho adicional a jubilación patronal proporcional por despido (art. 188 inc. 7 CT):
    20 <= años < 25 de servicio continuo o interrumpido. -/
def tieneJubilacionProporcionalPorDespido (aniosCompletos : Nat) : Bool :=
  20 ≤ aniosCompletos && aniosCompletos < 25

/-- Indemnización por despido ineficaz si la persona trabajadora opta por no continuar (art. 195.3 CT):
    12 meses adicionales + indemnización general por despido intempestivo. -/
def indemnizacionDespidoIneficazNoReintegro (remBaseMensualCentavos aniosCompletos : Nat) (tieneFraccion : Bool) : Nat :=
  remBaseMensualCentavos * 12 + indemnizacionDespidoMinimoLegalCT remBaseMensualCentavos aniosCompletos tieneFraccion

/-- Piso y techo de pensión mensual de jubilación patronal (art. 216 regla 2 CT, P1-08):
    excluye municipios y consejos provinciales (`esGadSeccional = true` -> `none`, regulado por ordenanza). -/
def pisoJubilacionPatronalCentavos (dobleJubilacion : Bool) : Nat :=
  if dobleJubilacion then 2000 else 3000

def pensionJubilacionPatronalValida (pensionCentavos rbuMediaCentavos : Nat) (dobleJubilacion esGadSeccional : Bool) : Option Bool :=
  if esGadSeccional then none
  else some (pisoJubilacionPatronalCentavos dobleJubilacion ≤ pensionCentavos && pensionCentavos ≤ rbuMediaCentavos)

/-- Prescripción de acciones laborales (arts. 635, 636, 637 CT) en meses. -/
inductive TipoPrescripcionCT where
  | cortoPlazoArt636
  | generalArt635
  | absolutaArt637
  deriving Repr, DecidableEq, BEq

def plazoPrescripcionCTMeses : TipoPrescripcionCT → Nat
  | .cortoPlazoArt636 => 1
  | .generalArt635 => 36
  | .absolutaArt637 => 60

/-- Techos de multa general (art. 628 CT) en centavos USD: USD 200 Director Regional, USD 50 Juez/Inspector. -/
def techoMultaArt628Centavos (esDirectorRegional : Bool) : Nat :=
  if esDirectorRegional then 20000 else 5000

/-! ### Teoremas formales del Código del Trabajo -/

/-- P0-01: pruebas exactas de frontera sobre la prohibición del art. 44 lit. b (9 %, 9,99 %, 10 %, 10,01 %, 11 %). -/
theorem ct_art44b_retencion_fronteras :
    retencionMultaCTPermitida 9000 100000 = true ∧
    retencionMultaCTPermitida 9990 100000 = true ∧
    retencionMultaCTPermitida 10000 100000 = true ∧
    retencionMultaCTPermitida 10010 100000 = false ∧
    retencionMultaCTPermitida 11000 100000 = false := by
  decide

/-- P0-02: concordancia exacta en art. 50 CT (36 h, 40 h válidas; 41 h o 6 jornadas inválidas). -/
theorem ct_art50_jornada_semanal_fronteras :
    jornadaSemanalArt50Valida 5 36 = true ∧
    jornadaSemanalArt50Valida 5 40 = true ∧
    jornadaSemanalArt50Valida 5 41 = false ∧
    jornadaSemanalArt50Valida 6 40 = false := by
  decide

/-- P1-05: conservación monetaria exacta de utilidades (10 % + 5 % = 15 %) para todo monto. -/
theorem ct_utilidades_conservacion_monetaria_exacta (u : Nat) :
    (utilidadesTrabajadoresQ u).1 + (utilidadesCargasQ u).1 = (utilidadesTotalQ u).1 ∧
    (utilidadesTrabajadoresQ u).2 = 100 ∧
    (utilidadesCargasQ u).2 = 100 ∧
    (utilidadesTotalQ u).2 = 100 := by
  simp [utilidadesTrabajadoresQ, utilidadesCargasQ, utilidadesTotalQ]
  omega

/-- P1-05: conservación anual exacta de decimotercera/decimocuarta con liquidación de residuo. -/
theorem ct_decimo_conservacion_anual_exacta (base : Nat) :
    (decimoMensualConResiduo base).1 * 12 + (decimoMensualConResiduo base).2 = base := by
  unfold decimoMensualConResiduo
  omega

theorem ct_vacaciones_supletorias_adulto_acotadas_30 (anios : Nat) :
    15 ≤ diasVacacionesLegalesMinimasSinMejoraCT 30 anios ∧
    diasVacacionesLegalesMinimasSinMejoraCT 30 anios ≤ 30 := by
  unfold diasVacacionesLegalesMinimasSinMejoraCT
  simp only [Nat.min_def]
  split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem ct_despido_supletorio_acotado_25_meses (anios : Nat) (frac : Bool) :
    mesesDespidoMinimoLegalSinMejoraCT anios frac ≤ 25 := by
  unfold mesesDespidoMinimoLegalSinMejoraCT
  cases frac <;> simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero, beq_iff_eq, Nat.min_def] <;>
    repeat (first | omega | split)

theorem ct_despido_supletorio_minimo_3_meses_si_trabajo (anios : Nat) (frac : Bool)
    (h : anios > 0 ∨ frac = true) :
    3 ≤ mesesDespidoMinimoLegalSinMejoraCT anios frac := by
  unfold mesesDespidoMinimoLegalSinMejoraCT
  cases frac
  · have ha : anios > 0 := by cases h with | inl h1 => exact h1 | inr h2 => contradiction
    simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero, beq_iff_eq, Nat.min_def]
    split
    · omega
    · split
      · omega
      · split <;> omega
  · simp only [↓reduceIte, beq_iff_eq, Nat.min_def]
    split
    · omega
    · split
      · omega
      · split <;> omega

theorem ct_prescripcion_jerarquia_plazos :
    plazoPrescripcionCTMeses .cortoPlazoArt636 < plazoPrescripcionCTMeses .generalArt635 ∧
    plazoPrescripcionCTMeses .generalArt635 < plazoPrescripcionCTMeses .absolutaArt637 := by
  decide

theorem ct_paternidad_abstiene_en_concurrencia_severa :
    diasPaternidadCT { cesareaOMultiple := true, prematuroOCuidadoEspecial := true,
                       enfermedadDegenerativaODiscapacidadSevera := true } = none ∧
    diasPaternidadCT { enfermedadDegenerativaODiscapacidadSevera := true } = some 25 := by
  decide

end LeyesEc.Ejecutable.A2.CodigoTrabajo
