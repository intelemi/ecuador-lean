-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre SR02: falla si el artículo de referencia solo cubriera 7 de los 8 numerales solicitados (`[1..7]`).
example : esSubunidadRota5A «ley-organica-de-las-personas-con-discapacidad» 81 "art-82" «ley-organica-de-las-personas-con-discapacidad» 98 "art-99" «ley-organica-de-las-personas-con-discapacidad» 95 "art-96" [1, 2, 3, 4, 5, 6, 7, 8] [] [1, 2, 3, 4, 5, 6, 7] = true := by
  decide
