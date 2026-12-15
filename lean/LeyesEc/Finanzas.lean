import LeyesEc.Jerarquia
import LeyesEc.Instituciones
import LeyesEc.Finanzas.Presupuesto
import LeyesEc.Finanzas.ContratacionSERCOP

/-!
# LeyesEc.Finanzas — Pilar 3 de Gobierno Completo (`Finanzas/`)

Namespace canónico del Pilar 3 de `intelemi/ecuador-lean` (`0.1.0-dev`).
Define las especificaciones formales base para:
1. Regla fiscal constitucional (Art. 286 CRE / COPLAFIP): egresos permanentes
   financiados exclusivamente con ingresos permanentes (salvo excepciones
   constitucionales expresas de salud, educación y justicia).
2. Piso constitucional de asignaciones a GADs (Art. 271 CRE / COOTAD Art. 192):
   al menos 15 % de ingresos permanentes y 5 % de ingresos no permanentes del PGE.
3. Contratación pública (LOSNCP / SERCOP OCDS): detección formal de
   fraccionamiento artificial de contratos respecto del umbral del procedimiento.

Nota arquitectónica: los datasets operativos reales (MEF PGE/COOTAD y SERCOP OCDS)
viven fuera de `.lean` en `datos/finanzas/` y se validan contra estas especificaciones.
-/

namespace LeyesEc.Finanzas

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

/-- Regla fiscal del Art. 286 CRE (COPLAFIP): los egresos permanentes deben financiarse
    con ingresos permanentes, salvo la excepción tasada (salud, educación o justicia). -/
def cumpleReglaFiscalArt286 (ingresosPermanentes egresosPermanentes : Nat)
    (esExcepcionSaludEducacionJusticia : Bool) : Bool :=
  esExcepcionSaludEducacionJusticia || Nat.ble egresosPermanentes ingresosPermanentes

/-- Piso constitucional Art. 271 CRE / COOTAD Art. 192 (en aritmética entera exacta x100):
    `100 * asignacionGAD ≥ 15 * ingresosPermanentes + 5 * ingresosNoPermanentes`. -/
def cumplePisoAsignacionGADArt271 (ingresosPermanentes ingresosNoPermanentes asignacionGAD : Nat) : Bool :=
  Nat.ble (15 * ingresosPermanentes + 5 * ingresosNoPermanentes) (100 * asignacionGAD)

/-- Procedimiento de contratación pública LOSNCP según coeficiente presupuestario. -/
inductive ProcedimientoLOSNCP where
  | infimaCuantia
  | menorCuantia
  | cotizacion
  | licitacion
  deriving DecidableEq, Repr, BEq

/-- Detecta potencial fraccionamiento artificial (prohibido por LOSNCP): varios procesos del
    mismo objeto y entidad en el mismo ejercicio individualmente por debajo del umbral de
    `infimaCuantia` cuya suma supera dicho umbral. -/
def detectaFraccionamientoLOSNCP (montosCentavos : List Nat) (umbralInfimaCentavos : Nat) : Bool :=
  Nat.blt 1 montosCentavos.length &&
  montosCentavos.all (fun m => Nat.ble m umbralInfimaCentavos) &&
  Nat.blt umbralInfimaCentavos (montosCentavos.foldl (· + ·) 0)

/-- Asigna el procedimiento mínimo obligatorio según monto y umbrales ordenados (`uInf < uMen < uCot`). -/
def procedimientoMinimoLOSNCP (monto uInf uMen uCot : Nat) : ProcedimientoLOSNCP :=
  if Nat.ble monto uInf then .infimaCuantia
  else if Nat.ble monto uMen then .menorCuantia
  else if Nat.ble monto uCot then .cotizacion
  else .licitacion

theorem finanzas_regla_fiscal_art286_valida_e_invalida :
    cumpleReglaFiscalArt286 1000 950 false = true ∧
    cumpleReglaFiscalArt286 1000 1050 false = false ∧
    cumpleReglaFiscalArt286 1000 1050 true = true := by
  decide +kernel

theorem finanzas_piso_gad_art271_exacto :
    cumplePisoAsignacionGADArt271 1000 1000 200 = true ∧
    cumplePisoAsignacionGADArt271 1000 1000 199 = false := by
  decide +kernel

theorem finanzas_losncp_fraccionamiento_y_procedimiento :
    detectaFraccionamientoLOSNCP [600000, 600000] 720000 = true ∧
    detectaFraccionamientoLOSNCP [300000, 300000] 720000 = false ∧
    procedimientoMinimoLOSNCP 1200000 720000 5000000 20000000 = .menorCuantia := by
  decide +kernel

end LeyesEc.Finanzas
