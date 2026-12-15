-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Muta `LOPAM:disposicion-derogatoria-novena` a `.vigente` e intenta certificar `CC6_01` (debe fallar).
example : esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 57 "art-58" (mutarEstadoUnidad6 «ley-organica-de-las-personas-adultas-mayores» "disposicion-derogatoria-novena" .vigente) 106 "disposicion-derogatoria-novena" «ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud» 46 "art-47" true true false = true := by
  decide +kernel
