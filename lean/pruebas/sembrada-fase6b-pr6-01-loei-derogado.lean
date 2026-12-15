-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C15

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Muta `LOEI:art-175` a `.derogado` e intenta certificar `PR6_01` (debe fallar).
example : esConflictoPlazoPostCOA6B (mutarEstadoUnidad6 «ley-organica-de-educacion-intercultural» "art-175" .derogado) 176 "art-175" «codigo-organico-administrativo» 41 "art-42" «codigo-organico-administrativo» 223 "art-224" «codigo-organico-administrativo» 157 "art-158" 2024 2017 30 10 true true true = true := by
  decide +kernel
