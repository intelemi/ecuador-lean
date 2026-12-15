-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta validar contribución básica FSP de 0,8 % (tope 0,7 %, art. 349 COMF) (debe fallar).
example : techoContribucionVariableArt349COMF { num := 8, den := 1000 } = .determinado { num := 8, den := 1000 } := by
  decide +kernel
