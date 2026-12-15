-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Inyecta un ID de Fase 6A (`CC6_04`) en `idsNuevos6B` y afirma 0 solape contra `idsHistoricos170` (debe fallar).
example : sinSolapeStr6 ("CC6_04" :: idsNuevos6B) idsHistoricos170 = true := by
  decide +kernel
