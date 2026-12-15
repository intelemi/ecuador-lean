-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Inyecta un ID histórico previo (`CA03`) dentro de la lista de nuevos IDs y afirma 0 solape (debe fallar).
example : sinSolapeStr6 ("CA03" :: idsNuevos6A) idsHistoricos156 = true := by
  decide +kernel
