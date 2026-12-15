import LeyesEc.Instituciones
import LeyesEc.Operacion.TransparenciaLOSEP
import LeyesEc.Operacion.Ciudadania

/-!
# LeyesEc.Operacion — Pilar 4 de Gobierno Completo (`Operacion/`)

Namespace canónico del Pilar 4 de `intelemi/ecuador-lean` (`0.1.0-dev`).
Define los contratos formales base (estrictamente con **0 PII**) para:
1. Verificación de transparencia activa LOTAIP (organigrama, base legal,
   presupuesto, contratación pública y escalas salariales agregadas sin PII).
2. Techo remunerativo del Sector Público (LOSEP / Art. 230 CRE): ninguna escala
   pública puede superar la remuneración mensual unificada presidencial.
3. Cálculo verificable de aportación patronal/personal IESS (en puntos básicos exactos).
-/

namespace LeyesEc.Operacion

open LeyesEc.Instituciones

/-- Registro agregado (0 PII) de cumplimiento mensual de transparencia activa LOTAIP. -/
structure ReporteTransparenciaLOTAIP where
  institucionId : String
  tieneOrganigrama : Bool
  tieneBaseLegal : Bool
  tienePresupuesto : Bool
  tieneContratacion : Bool
  tieneEscalaSinPII : Bool
  contienePII : Bool
  deriving DecidableEq, Repr, BEq

/-- Verifica cumplimiento estructural LOTAIP y garantía estricta de 0 PII. -/
def cumpleTransparenciaLOTAIP (r : ReporteTransparenciaLOTAIP) : Bool :=
  (buscarInstitucion r.institucionId).isSome &&
  r.tieneOrganigrama &&
  r.tieneBaseLegal &&
  r.tienePresupuesto &&
  r.tieneContratacion &&
  r.tieneEscalaSinPII &&
  !r.contienePII

/-- Verifica que la escala salarial pública (sin PII) respeta el techo de la
    remuneración mensual unificada del Presidente de la República (LOSEP). -/
def cumpleTechoEscalaLOSEP (remuneracionMensualCentavos techoPresidencialCentavos : Nat) : Bool :=
  Nat.blt 0 remuneracionMensualCentavos &&
  Nat.ble remuneracionMensualCentavos techoPresidencialCentavos

/-- Calcula el aporte total IESS (personal + patronal) en centavos usando tasas en
    puntos básicos (`10000 = 100 %`, aritmética entera determinista). -/
def aporteTotalIESSCentavos (baseImponibleCentavos tasaPersonalBps tasaPatronalBps : Nat) : Nat :=
  (baseImponibleCentavos * (tasaPersonalBps + tasaPatronalBps)) / 10000

theorem operacion_lotaip_santo_domingo_valido_y_rechaza_pii :
    let ok : ReporteTransparenciaLOTAIP := {
      institucionId := "gad-municipal-santo-domingo"
      tieneOrganigrama := true
      tieneBaseLegal := true
      tienePresupuesto := true
      tieneContratacion := true
      tieneEscalaSinPII := true
      contienePII := false
    }
    let conPII : ReporteTransparenciaLOTAIP := { ok with contienePII := true }
    cumpleTransparenciaLOTAIP ok = true ∧
    cumpleTransparenciaLOTAIP conPII = false := by
  decide +kernel

theorem operacion_losep_techo_remunerativo :
    cumpleTechoEscalaLOSEP 450000 507200 = true ∧
    cumpleTechoEscalaLOSEP 507201 507200 = false ∧
    cumpleTechoEscalaLOSEP 0 507200 = false := by
  decide +kernel

theorem operacion_iess_aporte_exacto_bps :
    aporteTotalIESSCentavos 100000 945 1115 = 20600 := by
  decide +kernel

end LeyesEc.Operacion
