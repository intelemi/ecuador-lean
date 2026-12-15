-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

example : esUltraViresDispensaClausulas6C «ley-organica-del-sistema-nacional-de-contratacion-publica» 82 "art-82" «ley-organica-del-sistema-nacional-de-contratacion-publica» 38 "art-38" «constitucion-de-la-republica-del-ecuador» 424 "art-425" «constitucion-de-la-republica-del-ecuador» 146 "art-147" 3 6 true true true false true = true := by
  decide +kernel
