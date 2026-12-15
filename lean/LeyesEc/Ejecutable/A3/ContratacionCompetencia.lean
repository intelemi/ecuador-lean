-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A3.ContratacionCompetencia

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugLOSNCP : String := "ley-organica-del-sistema-nacional-de-contratacion-publica"
def slugLOEPS : String := "ley-organica-de-economia-popular-y-solidaria"
def slugLORCPM : String := "ley-organica-de-regulacion-y-control-del-poder-de-mercado"
def slugLORCD : String := "ley-organica-de-regulacion-contra-la-competencia-desleal"
def slugPagosMypes : String := "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes"

/-- Garantía de fiel cumplimiento (LOSNCP art. 85 — P1-10):
    conserva la expresión racional completa hasta el redondeo final único (techo entero),
    y contempla las exenciones expresas (compraventa inmuebles, muebles contra entrega y cuantía < 0,000002*PIE). -/
structure CasoGarantiaLOSNCP where
  contratoCtv : Nat
  presRefCtv : Nat
  esObraOServReg : Bool
  esInmuebleOMuebleContraEntrega : Bool
  menorUmbralPIE : Bool
  deriving Repr, DecidableEq, BEq

def garantiaFielCumplimientoCentavos (c : CasoGarantiaLOSNCP) : Option Nat :=
  if c.esInmuebleOMuebleContraEntrega || c.menorUmbralPIE then
    none
  else
    let numBase := c.contratoCtv * 5
    let numAdic :=
      if c.esObraOServReg && c.presRefCtv > c.contratoCtv && (c.presRefCtv - c.contratoCtv) * 10 ≥ c.presRefCtv then
        (c.presRefCtv - c.contratoCtv) * 20
      else
        0
    some ((numBase + numAdic + 99) / 100)

/-- Tope porcentual de subcontratación (LOSNCP art. 91 — P1-10) separado de la habilitación completa. -/
def subcontratacionPorcentajeDentro30 (subcontratoCtv contratoReajustadoCtv : Nat) : Bool :=
  subcontratoCtv * 100 ≤ contratoReajustadoCtv * 30

def subcontratacionAutorizadaLOSNCP
    (subcontratoCtv contratoReajustadoCtv : Nat)
    (subcontratistaHabilitadoRUP : Bool)
    (autorizadaEnPliegosSiConsultoria : Bool) : Bool :=
  subcontratistaHabilitadoRUP &&
  autorizadaEnPliegosSiConsultoria &&
  subcontratacionPorcentajeDentro30 subcontratoCtv contratoReajustadoCtv

/-- Evaluación de modificaciones de obra (LOSNCP arts. 101, 102 y 103 — P0-10 corregido):
    - Sin informe CGE: `comp <= 8 %`, `dif <= 5 %`, `ord <= 2 %` y `suma <= 15 %`.
    - Con informe favorable CGE: si `suma > 35 %` es inválido; si `ord > 2 %` (o `dif > 5 %`)
      el texto no habilita automáticamente cubrir el 35 % mediante órdenes de trabajo -> abstiene L4. -/
inductive ResultadoModificacionObra where
  | valida
  | invalida
  | indeterminadoSublimitesExcepcionalL4
  deriving Repr, DecidableEq, BEq

def evaluarModificacionesObraLOSNCP
    (compPct difPct ordPct : Nat) (informeFavorableCGE : Bool) : ResultadoModificacionObra :=
  let suma := compPct + difPct + ordPct
  if !informeFavorableCGE then
    if compPct ≤ 8 && difPct ≤ 5 && ordPct ≤ 2 && suma ≤ 15 then .valida else .invalida
  else
    if suma > 35 then .invalida
    else if difPct ≤ 5 && ordPct ≤ 2 then .valida
    else .indeterminadoSublimitesExcepcionalL4

/-- HALLAZGO EA05 recalificado (LOSNCP art. 114, sustitución integral R.O. 140 4S, 07-10-2025):
    inviabilidad aritmética condicionada del intervalo literal `[10 * SBU, 10 % * V]` bajo la
    premisa interpretativa de que «que podrá llegar al diez (10%) por ciento» fija un techo máximo obligatorio.
    Requiere `sbuCtv > 0` y `valorRetenidoCtv > 0` (P1-03). -/
def multaArt114EnIntervaloLiteral (multaCtv valorRetenidoCtv sbuCtv : Nat) : Bool :=
  sbuCtv > 0 && valorRetenidoCtv > 0 &&
  multaCtv ≥ 10 * sbuCtv && multaCtv * 100 ≤ valorRetenidoCtv * 10

def rangoMultaArt114LOSNCPNoVacio (valorRetenidoCtv sbuCtv : Nat) : Bool :=
  sbuCtv > 0 && valorRetenidoCtv > 0 && 10 * sbuCtv * 100 ≤ valorRetenidoCtv * 10

/-- Lectura correctiva separada (P1-01): multa fija `max(10 SBU, 10 % V)` cuando el 10 % no alcanza 10 SBU. -/
def multaCorrectivaArt114Ctv (valorRetenidoCtv sbuCtv : Nat) : Option Nat :=
  if sbuCtv == 0 || valorRetenidoCtv == 0 then none
  else some (Nat.max (10 * sbuCtv) (valorRetenidoCtv / 10))

def suspensionRupDiasValidaLOSNCP (esReincidencia : Bool) (dias : Nat) : Bool :=
  if esReincidencia then 181 ≤ dias && dias ≤ 360
  else 60 ≤ dias && dias ≤ 180

/-- Distribución de excedentes netos de cooperativas (LOEPS art. 54 — P0-08 corregido):
    excluye expresamente a las Cooperativas de Ahorro y Crédito (COAC) del reparto ordinario. -/
inductive TipoCooperativaLOEPS where
  | noFinanciera
  | ahorroYCreditoCOAC
  deriving Repr, DecidableEq, BEq

def distribucionExcedentesLOEPS (tipo : TipoCooperativaLOEPS) (reservaPct sepsPct : Nat) : Option Bool :=
  match tipo with
  | .ahorroYCreditoCOAC => none
  | .noFinanciera =>
      some (20 + reservaPct + 40 + sepsPct + 5 == 100 && reservaPct ≥ 30 && sepsPct ≤ 5)

def aporteSocioLOEPSValido (esCOAC : Bool) (aporteCtv capitalSocialCtv : Nat) : Bool :=
  if esCOAC then aporteCtv * 100 ≤ capitalSocialCtv * 5
  else aporteCtv * 100 ≤ capitalSocialCtv * 10

/-- Plazo de pago MYPES (art. 4 y DG 1.ª — P1-11) con fechas civiles reales, año >= 1
    e interrupción por subsanación (<= 15 días calendario). -/
def plazoPagoMypeValidoCivil
    (anioVigencia : Nat)
    (fechaInicio fechaPago : FechaCivil)
    (diasInterrupcionSubsanacion : Nat) : Option Bool :=
  if anioVigencia == 0 || !fechaCivilValida fechaInicio || !fechaCivilValida fechaPago ||
     !fechaLe fechaInicio fechaPago || diasInterrupcionSubsanacion > 15 then
    none
  else
    let diasTrans := diasEntreFechas fechaInicio fechaPago
    let diasNetos := diasTrans - Nat.min diasTrans diasInterrupcionSubsanacion
    let tope := if anioVigencia == 1 then 45 else 30
    some (diasNetos ≤ tope)

/-- Techos sancionatorios ordinarios de LORCPM art. 79 (sin perjuicio de la excepción cuando el
    beneficio ilícito supera dichos umbrales, P1-12). -/
inductive NivelInfraccionLORCPM where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

def techoOrdinarioMultaLORCPMPct : NivelInfraccionLORCPM → Nat
  | .leve => 8
  | .grave => 10
  | .muyGrave => 12

theorem losncp_ea05_intervalo_vacio_menor_100_sbu (v sbu m : Nat) (hv : v < 100 * sbu) :
    multaArt114EnIntervaloLiteral m v sbu = false := by
  simp [multaArt114EnIntervaloLiteral]
  omega

theorem losncp_ea05_testigo_10k_usd_y_frontera_46k :
    rangoMultaArt114LOSNCPNoVacio 1000000 46000 = false ∧
    rangoMultaArt114LOSNCPNoVacio 4599999 46000 = false ∧
    rangoMultaArt114LOSNCPNoVacio 4600000 46000 = true ∧
    rangoMultaArt114LOSNCPNoVacio 1000000 0 = false ∧
    multaArt114EnIntervaloLiteral 460000 4600000 46000 = true ∧
    rangoMultaArt114LOSNCPNoVacio 5000000 46000 = true := by
  decide

theorem losncp_complementarios_sublimites_y_ordenes_35pct :
    evaluarModificacionesObraLOSNCP 8 5 2 false = .valida ∧
    evaluarModificacionesObraLOSNCP 9 0 0 false = .invalida ∧
    evaluarModificacionesObraLOSNCP 28 5 2 true = .valida ∧
    evaluarModificacionesObraLOSNCP 0 0 35 true = .indeterminadoSublimitesExcepcionalL4 ∧
    evaluarModificacionesObraLOSNCP 30 4 2 true = .invalida := by
  decide

theorem losncp_garantia_exencion_y_redondeo_unico :
    garantiaFielCumplimientoCentavos ⟨100000, 100000, true, true, false⟩ = none ∧
    garantiaFielCumplimientoCentavos ⟨100000, 100000, true, false, true⟩ = none ∧
    garantiaFielCumplimientoCentavos ⟨80001, 100001, true, false, false⟩ = some 8001 := by
  decide

theorem losncp_suspension_rup_particion_contigua :
    suspensionRupDiasValidaLOSNCP false 180 = true ∧
    suspensionRupDiasValidaLOSNCP false 181 = false ∧
    suspensionRupDiasValidaLOSNCP true 180 = false ∧
    suspensionRupDiasValidaLOSNCP true 181 = true := by
  decide

theorem loeps_art54_rigidez_y_excepcion_coac (b d : Nat)
    (h : distribucionExcedentesLOEPS .noFinanciera b d = some true) :
    b + d = 35 ∧ 30 ≤ b ∧ b ≤ 35 ∧ (d = 5 → b = 30) ∧
    distribucionExcedentesLOEPS .ahorroYCreditoCOAC 30 5 = none := by
  simp [distribucionExcedentesLOEPS] at h
  refine ⟨?_, ?_, ?_, ?_, rfl⟩ <;> omega

theorem pagos_mypes_sin_interrupcion_en_dos_meses_civiles :
    plazoPagoMypeValidoCivil 2 ⟨2025, 1, 15⟩ ⟨2025, 2, 14⟩ 0 = some true ∧
    fechaLe ⟨2025, 2, 14⟩ (sumarMesesCivil ⟨2025, 1, 15⟩ 2) = true ∧
    plazoPagoMypeValidoCivil 0 ⟨2025, 1, 15⟩ ⟨2025, 2, 14⟩ 0 = none := by
  decide

theorem lorcpm_multas_ordinarias_estrictamente_crecientes :
    techoOrdinarioMultaLORCPMPct .leve < techoOrdinarioMultaLORCPMPct .grave ∧
    techoOrdinarioMultaLORCPMPct .grave < techoOrdinarioMultaLORCPMPct .muyGrave := by
  decide

end LeyesEc.Ejecutable.A3.ContratacionCompetencia
