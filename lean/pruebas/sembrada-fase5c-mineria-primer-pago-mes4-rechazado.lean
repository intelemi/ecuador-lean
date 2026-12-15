-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: primer pago minero dentro de 30 días en abril no puede rechazarse bajo regla de renovación hasta marzo
example : mineriaPatenteConservacion true 20 4 1 false false false = .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga" := by
  decide +kernel
