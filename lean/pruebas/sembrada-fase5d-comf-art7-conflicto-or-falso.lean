-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta activar conflicto patrimonial art. 7 COMF con 1 % = 500 SBU < 1.000 SBU (exige el mayor de ambos) (debe fallar).
example : conflictoInteresPatrimonialArt7COMF 230000 23000000 460 = .determinado true := by
  decide +kernel
