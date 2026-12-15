-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A1.Lrti

open LeyesEc.Ejecutable

def slugLrti : String := "ley-de-regimen-tributario-interno"

/-- Tramo progresivo de IR personas naturales (art. 36 lit. a LRTI), extraído directamente del corpus.
    Nota de corpus: art-36 figura con estado=inconstitucional por afectación parcial documentada,
    conservando literalmente esta tabla de 10 tramos. -/
structure TramoIR where
  fbCentavos : Nat
  excesoCentavos : Option Nat
  impuestoFBCentavos : Nat
  tasaExcedentePB : Nat
  deriving Repr, DecidableEq, BEq

def tablaIRPersonasNaturales : List TramoIR := [
  ⟨0, some 1172200, 0, 0⟩,
  ⟨1172200, some 1493000, 0, 500⟩,
  ⟨1493000, some 1938500, 16000, 1000⟩,
  ⟨1938500, some 2563800, 60600, 1200⟩,
  ⟨2563800, some 3373800, 135600, 1500⟩,
  ⟨3373800, some 4472100, 257100, 2000⟩,
  ⟨4472100, some 5953700, 476800, 2500⟩,
  ⟨5953700, some 7938800, 847200, 3000⟩,
  ⟨7938800, some 10558000, 1442700, 3500⟩,
  ⟨10558000, none, 2359400, 3700⟩
]

/-- Evaluador único basado directamente en `tablaIRPersonasNaturales` (sin duplicación de tabla). -/
def calcularIRDesdeTabla : List TramoIR → Nat → Nat
  | [], _ => 0
  | t :: rest, baseCentavos =>
      match t.excesoCentavos with
      | some hi =>
          if baseCentavos ≤ hi then
            t.impuestoFBCentavos + ((baseCentavos - t.fbCentavos) * t.tasaExcedentePB) / 10000
          else
            calcularIRDesdeTabla rest baseCentavos
      | none =>
          t.impuestoFBCentavos + ((baseCentavos - t.fbCentavos) * t.tasaExcedentePB) / 10000

def calcularIRPersonasNaturales (baseCentavos : Nat) : Nat :=
  calcularIRDesdeTabla tablaIRPersonasNaturales baseCentavos

/-- Tablas RIMPE (art. 97.6 LRTI, vigente), extraídas directamente del corpus. -/
structure TramoRimpeNP where
  limInfCentavos : Nat
  limSupCentavos : Nat
  cuotaCentavos : Nat
  deriving Repr, DecidableEq, BEq

structure TramoRimpeEmp where
  limInfCentavos : Nat
  limSupCentavos : Nat
  impuestoFBCentavos : Nat
  tasaExcedentePB : Nat
  deriving Repr, DecidableEq, BEq

def tablaRimpeNegociosPopulares : List TramoRimpeNP := [
  ⟨0, 250000, 0⟩,
  ⟨250001, 500000, 500⟩,
  ⟨500001, 1000000, 1500⟩,
  ⟨1000001, 1500000, 3500⟩,
  ⟨1500001, 2000000, 6000⟩
]

def tablaRimpeEmprendedores : List TramoRimpeEmp := [
  ⟨2000000, 5000000, 6000, 100⟩,
  ⟨5000000, 7500000, 36000, 125⟩,
  ⟨7500000, 10000000, 67250, 150⟩,
  ⟨10000000, 20000000, 104750, 175⟩,
  ⟨20000000, 30000000, 279752, 200⟩
]

def calcularRimpeNPDesdeTabla : List TramoRimpeNP → Nat → Option Nat
  | [], _ => none
  | t :: rest, ing =>
      if ing ≤ t.limSupCentavos then some t.cuotaCentavos
      else calcularRimpeNPDesdeTabla rest ing

def calcularRimpeEmpDesdeTabla : List TramoRimpeEmp → Nat → Option Nat
  | [], _ => none
  | t :: rest, ing =>
      if ing ≤ t.limSupCentavos then
        some (t.impuestoFBCentavos + ((ing - t.limInfCentavos) * t.tasaExcedentePB) / 10000)
      else calcularRimpeEmpDesdeTabla rest ing

def calcularRimpeNegocioPopular (ingresosCentavos : Nat) : Option Nat :=
  calcularRimpeNPDesdeTabla tablaRimpeNegociosPopulares ingresosCentavos

def calcularRimpeEmprendedor (ingresosCentavos : Nat) : Option Nat :=
  if ingresosCentavos ≤ 2000000 then calcularRimpeNegocioPopular ingresosCentavos
  else calcularRimpeEmpDesdeTabla tablaRimpeEmprendedores ingresosCentavos

/-- Caso tipado para IR de sociedades (art. 37 LRTI, vigente):
    exige acreditar causales expresas de recargo (+3 pp por incumplimiento de deber de informar
    o por paraíso fiscal CON beneficiario efectivo residente fiscal del Ecuador), valida
    `porcParticipacionAfectadaPB ≤ 10000`, exige elegibilidad de reinversión por decreto
    (no aplicable al impuesto mínimo de exploración/explotación de hidrocarburos) y aplica el
    recargo proporcional sobre la BASE IMPONIBLE COMPLETA antes de descontar la reinversión (P0-01). -/
structure CasoIRSociedad where
  baseImponibleCentavos : Nat
  incumpleDeberInformar : Bool := false
  tieneParaisoConBeneficiarioResidenteEc : Bool := false
  porcParticipacionAfectadaPB : Nat := 0
  reinversionActivosProductivosCentavos : Nat := 0
  reinversionElegibleDecreto : Bool := false
  esExploracionExplotacionHidrocarburos : Bool := false
  deriving Repr, DecidableEq, BEq

def calcularIRSociedades (c : CasoIRSociedad) : Option Nat :=
  if c.porcParticipacionAfectadaPB > 10000 then
    none
  else
    let hayCausal := c.incumpleDeberInformar || c.tieneParaisoConBeneficiarioResidenteEc
    let p : Nat :=
      if !hayCausal then 0
      else if c.porcParticipacionAfectadaPB ≥ 5000 then 10000
      else c.porcParticipacionAfectadaPB
    let reinv : Nat :=
      if c.reinversionElegibleDecreto && !c.esExploracionExplotacionHidrocarburos then
        Nat.min c.reinversionActivosProductivosCentavos c.baseImponibleCentavos
      else 0
    some ((c.baseImponibleCentavos * 2500 * 10000 + c.baseImponibleCentavos * 300 * p - reinv * 1000 * 10000) / 100000000)

inductive CategoriaIVA where
  | general
  | materialesConstruccion
  | tarifaCero
  deriving Repr, DecidableEq, BEq

def tarifaIVADefectoPB : CategoriaIVA → Nat
  | .general => 1300
  | .materialesConstruccion => 500
  | .tarifaCero => 0

def tarifaIVAPresidencialValida (pb : Nat) (dictamenFinanzas : Bool) : Bool :=
  dictamenFinanzas && (1300 ≤ pb) && (pb ≤ 1500)

/-- Deducción adicional por contratación de mujeres (art. 10 num. 9.1 LRTI, vigente).
    Evidencia la brecha ET01 en el mes 9 consecutivo (tabla literal solo lista 6, 7, 8 y 10 meses). -/
def deduccionContratacionMujeresPB (mesesConsecutivos : Nat) : Option Nat :=
  match mesesConsecutivos with
  | 6 => some 10000
  | 7 => some 12000
  | 8 => some 13000
  | 10 => some 14000
  | _ => none

/-- Elegibilidad y vigencia temporal del incentivo por contratación de mujeres (art. 10 num. 9.1).
    Valida `porcNominaPB ≤ 10000` (≤ 100 %), aporte al IESS, no acumulación con num. 9
    y exclusión de trabajadoras previamente dependientes o parientes prohibidos (P2-02). -/
structure CasoIncentivoMujeres where
  nuevaPlazaConAporteIESS : Bool
  sinAcumulacionNum9 : Bool
  noDependientePreviaNiPariente : Bool
  mesesConsecutivos : Nat
  porcNominaPB : Nat
  deriving Repr, DecidableEq, BEq

def vigenciaBeneficioMujeresMeses (porcNominaPB : Nat) : Option Nat :=
  if porcNominaPB > 10000 then none
  else if porcNominaPB < 1000 then some 0
  else if porcNominaPB ≤ 2500 then some 12
  else if porcNominaPB ≤ 5000 then some 24
  else some 36

def evaluarIncentivoMujeres (c : CasoIncentivoMujeres) : Option (Nat × Nat) :=
  if !c.nuevaPlazaConAporteIESS || !c.sinAcumulacionNum9 || !c.noDependientePreviaNiPariente then
    none
  else
    match deduccionContratacionMujeresPB c.mesesConsecutivos, vigenciaBeneficioMujeresMeses c.porcNominaPB with
    | some dedPB, some vigMeses => some (dedPB, vigMeses)
    | _, _ => none

/-- Parámetros de retención en la fuente (arts. 45 y 50 LRTI, vigentes). -/
def retencionMaximaSRIPB : Nat := 1000
def retencionInterbancariaPB : Nat := 100
def plazoEntregaComprobanteDias : Nat := 5
def multaFaltaEntregaComprobantePB : Nat := 500

/-- Tipo de declaración para multa tardía del art. 100 LRTI (P1-02):
    en IVA la base es `ivaCausadoVentas - creditoTributario`, nunca las ventas antes del crédito. -/
inductive BaseDeclaracionTardia where
  | ir (impuestoCausadoCentavos : Nat)
  | iva (ivaCausadoVentasCentavos creditoTributarioCentavos : Nat)
  deriving Repr, DecidableEq, BEq

def baseImpuestoMultaArt100 : BaseDeclaracionTardia → Nat
  | .ir imp => imp
  | .iva causado credito => causado - credito

def calcularMultaDeclaracionTardia (decl : BaseDeclaracionTardia) (ingresosBrutosCentavos : Nat)
    (mesesOFraccionRetraso : Nat) (cobroPorSRI : Bool) : Nat :=
  let baseImp := baseImpuestoMultaArt100 decl
  let multaBase :=
    if baseImp > 0 then
      Nat.min ((baseImp * 300 * mesesOFraccionRetraso) / 10000) baseImp
    else
      Nat.min ((ingresosBrutosCentavos * 10 * mesesOFraccionRetraso) / 10000) ((ingresosBrutosCentavos * 500) / 10000)
  if cobroPorSRI then (multaBase * 120) / 100 else multaBase

def tasasEstrictamenteCrecientes : List TramoIR → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => (a.tasaExcedentePB < b.tasaExcedentePB) && tasasEstrictamenteCrecientes (b :: rest)

theorem lrti_ir_tabla_10_tramos : tablaIRPersonasNaturales.length = 10 := by
  decide +kernel

theorem lrti_ir_tasas_estrictamente_crecientes :
    tasasEstrictamenteCrecientes tablaIRPersonasNaturales = true := by
  decide +kernel

/-- Versión continua exacta al centavo de la tabla del art. 36 lit. a (sin redondeos de dólar). -/
def calcularIRContinuo (baseCentavos : Nat) : Nat :=
  if baseCentavos ≤ 1172200 then 0
  else if baseCentavos ≤ 1493000 then ((baseCentavos - 1172200) * 500) / 10000
  else if baseCentavos ≤ 1938500 then 16040 + ((baseCentavos - 1493000) * 1000) / 10000
  else if baseCentavos ≤ 2563800 then 60590 + ((baseCentavos - 1938500) * 1200) / 10000
  else if baseCentavos ≤ 3373800 then 135626 + ((baseCentavos - 2563800) * 1500) / 10000
  else if baseCentavos ≤ 4472100 then 257126 + ((baseCentavos - 3373800) * 2000) / 10000
  else if baseCentavos ≤ 5953700 then 476786 + ((baseCentavos - 4472100) * 2500) / 10000
  else if baseCentavos ≤ 7938800 then 847186 + ((baseCentavos - 5953700) * 3000) / 10000
  else if baseCentavos ≤ 10558000 then 1442716 + ((baseCentavos - 7938800) * 3500) / 10000
  else 2359436 + ((baseCentavos - 10558000) * 3700) / 10000

theorem lrti_ir_acotado_por_tasa_maxima (b : Nat) :
    calcularIRPersonasNaturales b ≤ (b * 3700) / 10000 := by
  simp only [calcularIRPersonasNaturales, calcularIRDesdeTabla, tablaIRPersonasNaturales]
  repeat (first | omega | split)

private theorem irContinuo_step (b : Nat) :
    calcularIRContinuo b ≤ calcularIRContinuo (b + 1) := by
  unfold calcularIRContinuo
  by_cases h1 : b ≤ 1172200
  · by_cases h1' : b + 1 ≤ 1172200 <;> simp [h1, h1'] <;> omega
  by_cases h2 : b ≤ 1493000
  · by_cases h2' : b + 1 ≤ 1493000
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      simp [h1, h2, ha, h2']; omega
    · have hb : b = 1493000 := by omega
      subst hb; decide
  by_cases h3 : b ≤ 1938500
  · by_cases h3' : b + 1 ≤ 1938500
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      simp [h1, h2, h3, ha, hb, h3']; omega
    · have hb : b = 1938500 := by omega
      subst hb; decide
  by_cases h4 : b ≤ 2563800
  · by_cases h4' : b + 1 ≤ 2563800
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      simp [h1, h2, h3, h4, ha, hb, hc, h4']; omega
    · have hb : b = 2563800 := by omega
      subst hb; decide
  by_cases h5 : b ≤ 3373800
  · by_cases h5' : b + 1 ≤ 3373800
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      have hd : ¬ (b + 1 ≤ 2563800) := by omega
      simp [h1, h2, h3, h4, h5, ha, hb, hc, hd, h5']; omega
    · have hb : b = 3373800 := by omega
      subst hb; decide
  by_cases h6 : b ≤ 4472100
  · by_cases h6' : b + 1 ≤ 4472100
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      have hd : ¬ (b + 1 ≤ 2563800) := by omega
      have he : ¬ (b + 1 ≤ 3373800) := by omega
      simp [h1, h2, h3, h4, h5, h6, ha, hb, hc, hd, he, h6']; omega
    · have hb : b = 4472100 := by omega
      subst hb; decide
  by_cases h7 : b ≤ 5953700
  · by_cases h7' : b + 1 ≤ 5953700
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      have hd : ¬ (b + 1 ≤ 2563800) := by omega
      have he : ¬ (b + 1 ≤ 3373800) := by omega
      have hf : ¬ (b + 1 ≤ 4472100) := by omega
      simp [h1, h2, h3, h4, h5, h6, h7, ha, hb, hc, hd, he, hf, h7']; omega
    · have hb : b = 5953700 := by omega
      subst hb; decide
  by_cases h8 : b ≤ 7938800
  · by_cases h8' : b + 1 ≤ 7938800
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      have hd : ¬ (b + 1 ≤ 2563800) := by omega
      have he : ¬ (b + 1 ≤ 3373800) := by omega
      have hf : ¬ (b + 1 ≤ 4472100) := by omega
      have hg : ¬ (b + 1 ≤ 5953700) := by omega
      simp [h1, h2, h3, h4, h5, h6, h7, h8, ha, hb, hc, hd, he, hf, hg, h8']; omega
    · have hb : b = 7938800 := by omega
      subst hb; decide
  by_cases h9 : b ≤ 10558000
  · by_cases h9' : b + 1 ≤ 10558000
    · have ha : ¬ (b + 1 ≤ 1172200) := by omega
      have hb : ¬ (b + 1 ≤ 1493000) := by omega
      have hc : ¬ (b + 1 ≤ 1938500) := by omega
      have hd : ¬ (b + 1 ≤ 2563800) := by omega
      have he : ¬ (b + 1 ≤ 3373800) := by omega
      have hf : ¬ (b + 1 ≤ 4472100) := by omega
      have hg : ¬ (b + 1 ≤ 5953700) := by omega
      have hh : ¬ (b + 1 ≤ 7938800) := by omega
      simp [h1, h2, h3, h4, h5, h6, h7, h8, h9, ha, hb, hc, hd, he, hf, hg, hh, h9']; omega
    · have hb : b = 10558000 := by omega
      subst hb; decide
  · have ha : ¬ (b + 1 ≤ 1172200) := by omega
    have hb : ¬ (b + 1 ≤ 1493000) := by omega
    have hc : ¬ (b + 1 ≤ 1938500) := by omega
    have hd : ¬ (b + 1 ≤ 2563800) := by omega
    have he : ¬ (b + 1 ≤ 3373800) := by omega
    have hf : ¬ (b + 1 ≤ 4472100) := by omega
    have hg : ¬ (b + 1 ≤ 5953700) := by omega
    have hh : ¬ (b + 1 ≤ 7938800) := by omega
    have hi : ¬ (b + 1 ≤ 10558000) := by omega
    simp [h1, h2, h3, h4, h5, h6, h7, h8, h9, ha, hb, hc, hd, he, hf, hg, hh, hi]; omega

theorem lrti_ir_continuo_monotona (b1 b2 : Nat) (h : b1 ≤ b2) :
    calcularIRContinuo b1 ≤ calcularIRContinuo b2 := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (irContinuo_step _)

private theorem lrti_ir_banda_continua (b : Nat) :
    calcularIRContinuo b ≤ calcularIRPersonasNaturales b + 40 ∧
    calcularIRPersonasNaturales b ≤ calcularIRContinuo b + 14 := by
  simp only [calcularIRContinuo, calcularIRPersonasNaturales, calcularIRDesdeTabla, tablaIRPersonasNaturales]
  repeat (first | omega | split)

theorem lrti_ir_cuasimonotona_redondeo (b1 b2 : Nat) (h : b1 ≤ b2) :
    calcularIRPersonasNaturales b1 ≤ calcularIRPersonasNaturales b2 + 54 := by
  have h1 := (lrti_ir_banda_continua b1).2
  have h2 := (lrti_ir_banda_continua b2).1
  have hm := lrti_ir_continuo_monotona b1 b2 h
  omega

theorem lrti_ir_testigo_salto_redondeo :
    calcularIRPersonasNaturales 1493000 = 16040 ∧ calcularIRPersonasNaturales 1493001 = 16000 := by
  decide +kernel

theorem lrti_rimpe_emprendedor_salto_200k :
    calcularRimpeEmprendedor 20000000 = some 279750 ∧
    calcularRimpeEmprendedor 20000001 = some 279752 := by
  decide +kernel

theorem lrti_sociedades_proporcional_con_reinversion :
    calcularIRSociedades
      { baseImponibleCentavos := 10000000, tieneParaisoConBeneficiarioResidenteEc := true,
        porcParticipacionAfectadaPB := 2500, reinversionActivosProductivosCentavos := 4000000,
        reinversionElegibleDecreto := true } = some 2175000 := by
  decide +kernel

theorem lrti_sociedades_tarifa_general (base : Nat) :
    calcularIRSociedades { baseImponibleCentavos := base } = some ((base * 2500) / 10000) := by
  simp [calcularIRSociedades]
  omega

theorem lrti_sociedades_recargo_50pct (base porc : Nat) (h1 : porc ≥ 5000) (h2 : porc ≤ 10000) :
    calcularIRSociedades
      { baseImponibleCentavos := base, incumpleDeberInformar := true,
        porcParticipacionAfectadaPB := porc } = some ((base * 2800) / 10000) := by
  have hnot : ¬ (porc > 10000) := by omega
  simp [calcularIRSociedades, h1, hnot]
  omega

theorem lrti_iva_rango_presidencial (pb : Nat) (d : Bool) :
    tarifaIVAPresidencialValida pb d = true ↔ (d = true ∧ 1300 ≤ pb ∧ pb ≤ 1500) := by
  cases d <;> simp [tarifaIVAPresidencialValida]

theorem lrti_et01_brecha_mes_9 :
    deduccionContratacionMujeresPB 9 = none ∧
    deduccionContratacionMujeresPB 8 = some 13000 ∧
    deduccionContratacionMujeresPB 10 = some 14000 := by
  decide +kernel

theorem lrti_multa_iva_descuenta_credito :
    calcularMultaDeclaracionTardia (.iva 100000 80000) 500000 1 false = 600 := by
  decide +kernel

theorem lrti_multa_tardia_acotada_sin_sri (decl : BaseDeclaracionTardia) (ing meses : Nat)
    (h : baseImpuestoMultaArt100 decl > 0) :
    calcularMultaDeclaracionTardia decl ing meses false ≤ baseImpuestoMultaArt100 decl := by
  simp [calcularMultaDeclaracionTardia, h]
  exact Nat.min_le_right _ _

end LeyesEc.Ejecutable.A1.Lrti
