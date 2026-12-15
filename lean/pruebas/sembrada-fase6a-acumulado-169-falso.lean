-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Afirma un total acumulado incorrecto (`169` en lugar de `170`) (debe fallar).
example : totalErroresPrevios156 + idsNuevos6A.length = 169 := by
  decide +kernel
