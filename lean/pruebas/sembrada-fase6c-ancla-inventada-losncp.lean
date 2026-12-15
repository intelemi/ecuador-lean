-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

example : unidadConEstadoEn6 «ley-organica-del-sistema-nacional-de-contratacion-publica» 82 "art-999-inexistente" .vigente = true := by
  decide +kernel
