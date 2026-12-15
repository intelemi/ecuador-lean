-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta atribuir eficacia íntegra de USD 801 a donación sin insinuación (art. 1417 CC: eficaz solo USD 800, nulo USD 1) (debe fallar).
example : (efectoDonacionSinInsinuacionArt1417CC 801 false).montoEficazUsd = 801 := by
  decide +kernel
