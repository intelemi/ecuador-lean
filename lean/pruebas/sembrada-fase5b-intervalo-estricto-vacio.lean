-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido
example : bandaValida (some ⟨.gt, 10, 1⟩) (some ⟨.lt, 10, 1⟩) = true := by
  decide +kernel
