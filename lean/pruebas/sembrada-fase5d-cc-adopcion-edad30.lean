-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta admitir adopción art. 316 CC con adoptante de exactamente 30 años (exige > 30) (debe fallar).
example : adopcionAdmisibleArt316_317CC 30 10 true true false true = .determinado true := by
  decide +kernel
