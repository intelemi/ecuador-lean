-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Ejecutable LeyesEc.Fase5.MotorHibrido
example :
    transformacionCompatible
      ⟨"x:1", "art-1", .umbral, "general", .sbu, (some ⟨.gt, 40000, 1⟩), none, false, false, "superior"⟩
      ⟨"x:1", "art-1", .conservaCotasYUnidad, .desbloqueada .umbralCuantitativo .activacionSupuesto .sbu none (some ⟨.le, 40000, 1⟩) .incondicional .sinExcepcion⟩
    = true := by
  decide +kernel
