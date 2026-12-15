-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Afirma un total acumulado incorrecto (`177` en lugar de `178`) (debe fallar).
example : totalErroresPrevios170 + idsNuevos6B.length = 177 := by
  decide +kernel
