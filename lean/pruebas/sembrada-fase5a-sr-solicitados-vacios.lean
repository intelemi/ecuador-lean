-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre SR01: `esSubunidadRota5A` rechaza lista vacía de subunidades solicitadas.
example : esSubunidadRota5A «ley-organica-de-educacion-superior» 247 "disposicion-general-decima-segunda-2" «ley-organica-de-educacion-superior» 25 "art-24" «ley-organica-de-educacion-superior» 31 "art-30" [] [] [1, 2, 3, 4, 5, 6] = true := by
  decide
