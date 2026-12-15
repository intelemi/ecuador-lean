-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta suspender audiencia 3 días hábiles por absoluta necesidad (máx. 2d, art. 82 num. 1 COGEP) (debe fallar).
example : suspensionAudienciaValidaArt82COGEP 3 false true = true := by
  decide +kernel
