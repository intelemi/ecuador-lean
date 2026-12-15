-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C19

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Marca `salvadoPorSentencia = true` e intenta certificar `CC6_02` (debe fallar).
example : esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 58 "art-59" «ley-organica-de-las-personas-adultas-mayores» 107 "disposicion-derogatoria-decima" «ley-organica-para-el-equilibrio-de-las-finanzas-publicas» 4 "art-5" true true true = true := by
  decide +kernel
