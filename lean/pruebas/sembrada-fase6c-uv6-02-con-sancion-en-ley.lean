-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C16

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

example : esUltraViresSancionTerminoPlazo6C [(«ley-organica-de-la-defensoria-publica», 24, "art-25"), («ley-organica-de-la-defensoria-publica», 25, "art-26"), («ley-organica-de-la-defensoria-publica», 26, "art-27"), («constitucion-de-la-republica-del-ecuador», 75, "art-76"), («constitucion-de-la-republica-del-ecuador», 131, "art-132")] 30 15 30 true false true = true := by
  decide +kernel
