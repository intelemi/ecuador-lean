-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C15

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

example : esUltraViresPermisionProhibido6C «ley-organica-de-comunicacion» 110 "art-94" 5 true false = true := by
  decide +kernel
