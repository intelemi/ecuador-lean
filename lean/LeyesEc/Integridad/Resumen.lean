-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
import LeyesEc.Integridad.N000
import LeyesEc.Integridad.N001
import LeyesEc.Integridad.N002
import LeyesEc.Integridad.N003
import LeyesEc.Integridad.N004
import LeyesEc.Integridad.N005
import LeyesEc.Integridad.N006
import LeyesEc.Integridad.N007
import LeyesEc.Integridad.N008
import LeyesEc.Integridad.N009
import LeyesEc.Integridad.N010
import LeyesEc.Integridad.N011
import LeyesEc.Integridad.N012
import LeyesEc.Integridad.N013

set_option maxRecDepth 200000

namespace LeyesEc.Integridad
open LeyesEc

noncomputable def resumenGlobalNum : ResumenNum :=
  sumarResumenNum [resumenN000, resumenN001, resumenN002, resumenN003, resumenN004, resumenN005, resumenN006, resumenN007, resumenN008, resumenN009, resumenN010, resumenN011, resumenN012, resumenN013]

theorem integridad_num_resumen_total : resumenGlobalNum = { series := 1611, todasOrdenadas := true, seriesConDuplicados := 18, totalDuplicados := 24, seriesConHuecos := 140, totalTramosHuecos := 168 } := by
  decide +kernel

end LeyesEc.Integridad
