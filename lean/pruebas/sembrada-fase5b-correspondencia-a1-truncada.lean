-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Ejecutable.A1 LeyesEc.Fase5.MotorHibrido
example : correspondenciaContextualesArea modelosA1 reglasHibridasA1.tail = true := by
  decide +kernel
