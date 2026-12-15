-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C11

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Muta `constitucion:art-46` a `.derogado` e intenta certificar `DS10` (debe fallar).
example : esDerivaSemantica6 «ley-de-hidrocarburos» 14 "art-12-a" (mutarEstadoUnidad6 «constitucion-de-la-republica-del-ecuador» "art-46" .derogado) 45 "art-46" true false true = true := by
  decide +kernel
