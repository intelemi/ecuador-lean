-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta admitir tercería excluyente bajo juramento a 31 días hábiles (tope 30d, art. 324 COA) (debe fallar).
example : terminoTerceriaExcluyenteValidoArt324COA false true 31 = true := by
  decide +kernel
