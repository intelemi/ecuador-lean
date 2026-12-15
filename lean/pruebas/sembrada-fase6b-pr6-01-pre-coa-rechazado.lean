-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C15

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Inyecta año igual al COA (`2017 = 2017`) para probar desigualdad estricta post-COA en `PR6_01` (debe fallar).
example : esConflictoPlazoPostCOA6B «ley-organica-de-educacion-intercultural» 176 "art-175" «codigo-organico-administrativo» 41 "art-42" «codigo-organico-administrativo» 223 "art-224" «codigo-organico-administrativo» 157 "art-158" 2017 2017 30 10 true true true = true := by
  decide +kernel
