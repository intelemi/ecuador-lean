-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta validar pena de cooperación eficaz < 20 % del mínimo (art. 493 COIP) (debe fallar).
example : penaCooperacionValidaArt493COIP 11 60 false true = .determinado true := by
  decide +kernel
