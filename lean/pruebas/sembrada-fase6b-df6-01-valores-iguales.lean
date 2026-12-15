-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Iguala `sbuRefCtvs = smvComfCtvs = 400` para probar desigualdad estricta en `DF6_01` (debe fallar).
example : esConflictoUnidadSMV6B «ley-de-companias» 715 "disposicion-general-decima-primera" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" «codigo-del-trabajo» 149 "art-133" 400 400 400 true true true true = true := by
  decide +kernel
