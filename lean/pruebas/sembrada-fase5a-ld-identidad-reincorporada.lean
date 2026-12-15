-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre LD22: falla si se reincorpora la identidad real `"ley de aguas"` al inventario de 420 títulos.
example : esCitaLeyDerogadaSinSust5 (reincorporarIdentidad420 "ley de aguas") «codigo-civil» 876 "art-873" «ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua» 185 "disposicion-derogatoria-novena" "ley de aguas" false = true := by
  decide
