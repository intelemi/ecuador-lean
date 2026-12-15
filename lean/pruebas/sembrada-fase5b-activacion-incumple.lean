-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido
example :
    evaluarReglaHibrida
      ⟨"test:act", "art-1", .conservaCotasYUnidad, .desbloqueada .umbralEdad .activacionSupuesto .aniosEdad (some ⟨.ge, 65, 1⟩) none .incondicional .sinExcepcion⟩
      { valorNum := some 40, valorDen := 1, unidadValor := .aniosEdad, premisas := [], excepciones := [] }
    = .incumple "test:act" := by
  decide +kernel
