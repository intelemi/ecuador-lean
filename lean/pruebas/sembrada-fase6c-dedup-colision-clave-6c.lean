-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

example : todosUnicosStr6 ("reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-242" :: clavesNuevas6C) = true := by
  decide +kernel
