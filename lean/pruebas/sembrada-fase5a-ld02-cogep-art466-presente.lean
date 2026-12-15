-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación local fiel sobre LD02: añade solo `art-466` vigente al COGEP.
example : esCitaDerogadaArtInexistenteSucesor5 «codigo-organico-de-planificacion-y-finanzas-publicas» 248 "disposicion-general-decima-quinta" «codigo-organico-general-de-procesos» 472 "disposicion-derogatoria-primera" "codigo de procedimiento civil" (agregarUnidad5 «codigo-organico-general-de-procesos» "art-466" .vigente) "art-466" 466 = true := by
  decide
