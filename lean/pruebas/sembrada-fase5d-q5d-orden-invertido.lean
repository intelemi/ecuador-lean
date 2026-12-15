-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta afirmar que 8/1000 ≤ 7/1000 en `Q5D` (debe fallar).
example : Q5D.le { num := 8, den := 1000 } { num := 7, den := 1000 } = true := by
  decide +kernel
