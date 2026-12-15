-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta validar remuneración de vocal parroquial rural > 40 % del ejecutivo (art. 358 COOTAD) (debe fallar).
example : remuneracionValidaArt358COOTAD .vocalParroquialRural 2050 5000 true true = .determinado true := by
  decide +kernel
