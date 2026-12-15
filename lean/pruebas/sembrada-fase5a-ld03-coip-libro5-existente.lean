-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre LD03: falla si el COIP contara con 5 libros (`librosSucesor = 5`).
example : esCitaDerogadaLibroInexistente5 «ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob» 14 "art-15" «codigo-organico-integral-penal» 872 "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» 5 5 = true := by
  decide
