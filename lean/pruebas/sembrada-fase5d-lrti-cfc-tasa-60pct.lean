-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta calificar CFC con tasa efectiva exactamente igual al 60 % (exige estrictamente < 60 %, art. 51-1 LRTI) (debe fallar).
example : esCompaniaForaneaControladaArt51_1LRTI true true 25 { num := 15, den := 100 } { num := 25, den := 100 } false = .determinado true := by
  decide +kernel
