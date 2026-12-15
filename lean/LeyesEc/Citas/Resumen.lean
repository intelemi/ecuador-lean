-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
import LeyesEc.Citas.S000
import LeyesEc.Citas.S001
import LeyesEc.Citas.S002
import LeyesEc.Citas.S003
import LeyesEc.Citas.S004
import LeyesEc.Citas.S005
import LeyesEc.Citas.S006
import LeyesEc.Citas.S007
import LeyesEc.Citas.S008
import LeyesEc.Citas.S009
import LeyesEc.Citas.S010
import LeyesEc.Citas.S011
import LeyesEc.Citas.S012

set_option maxRecDepth 200000

namespace LeyesEc.Citas
open LeyesEc

noncomputable def resumenGlobalCitas : ResumenCitas :=
  sumarResumenCitas [
    resumenS000,
    resumenS001,
    resumenS002,
    resumenS003,
    resumenS004,
    resumenS005,
    resumenS006,
    resumenS007,
    resumenS008,
    resumenS009,
    resumenS010,
    resumenS011,
    resumenS012]

theorem citas_resumen_total : resumenGlobalCitas = { totalRefs := 6664, internas := 2303, externas := 4361, validas := 5916, inexistentes := 16, derogadas := 59, inconstitucionales := 28, erroresPosicion := 0, normasFuera := 645 } := by
  decide +kernel

theorem citas_ecuacion_balance :
    resumenGlobalCitas.validas + resumenGlobalCitas.inexistentes +
    resumenGlobalCitas.derogadas + resumenGlobalCitas.inconstitucionales +
    resumenGlobalCitas.erroresPosicion + resumenGlobalCitas.normasFuera =
    resumenGlobalCitas.totalRefs := by
  decide +kernel

theorem citas_cero_errores_posicion : resumenGlobalCitas.erroresPosicion = 0 := by
  decide +kernel

end LeyesEc.Citas
