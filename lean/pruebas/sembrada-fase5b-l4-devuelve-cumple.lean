-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido
example :
    evaluarReglaHibrida
      ⟨"test:l4", "art-1", .abstieneL4, .irreductibleL4 .remisionReglamentoONormaTecnica⟩
      { valorNum := some 10, valorDen := 1, unidadValor := .diasCalendario, premisas := [("p", true)], excepciones := [] }
    = .cumple "test:l4" := by
  decide +kernel
