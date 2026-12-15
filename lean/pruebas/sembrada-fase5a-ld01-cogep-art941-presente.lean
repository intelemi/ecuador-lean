-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación local fiel sobre LD01: añade solo `art-941` vigente al COGEP (elevando `maxNumArtSimple5` a 941 y eliminando su ausencia).
example : esCitaDerogadaArtInexistenteSucesor5 «ley-organica-de-salud» 237 "art-233" «codigo-organico-general-de-procesos» 472 "disposicion-derogatoria-primera" "codigo de procedimiento civil" (agregarUnidad5 «codigo-organico-general-de-procesos» "art-941" .vigente) "art-941" 941 = true := by
  decide
