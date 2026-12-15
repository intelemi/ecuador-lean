-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido
example :
    evaluarReglaHibrida
      ⟨"test:exc", "art-1", .conservaCotasYUnidad, .desbloqueada .plazo .cumplimientoCota .diasCalendario none (some ⟨.le, 15, 1⟩) .incondicional (.excepcionAcotada "e")⟩
      { valorNum := some 30, valorDen := 1, unidadValor := .diasCalendario, premisas := [], excepciones := [("e", true)] }
    = .incumple "test:exc" := by
  decide +kernel
