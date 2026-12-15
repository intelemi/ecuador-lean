-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta admitir solape con un ancla ya modelada en Fase 4C (`art-62` CC) (debe fallar).
example : sinSolapeAnclas5D ["art-62"] (anclasNuevas_cc.map Prod.fst) = true := by
  decide +kernel
