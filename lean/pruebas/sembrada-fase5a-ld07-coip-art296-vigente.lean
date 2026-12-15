-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación local fiel sobre LD07: altera solo el estado de `art-296` del COIP a `.vigente`.
example : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» 70 "art-65" «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" "codigo penal" (mutarEstadoUnidad5 «codigo-organico-integral-penal» "art-296" .vigente) 327 "art-296" "art-296-" 285 "art-257" true true = true := by
  decide
