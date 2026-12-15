-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta constituir comité de empresa con exactamente 50 % (30 de 60; exige > 50 %, arts. 452 y 459 CT) (debe fallar).
example : comiteEmpresaConstituidoArt452_459CT 30 60 = .determinado true := by
  decide +kernel
