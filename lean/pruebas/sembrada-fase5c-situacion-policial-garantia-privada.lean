-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: art. 73 solo prohíbe garantías en causas políticas o servicios administrativos, no toda garantía privada
example : situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado false := by
  decide +kernel
