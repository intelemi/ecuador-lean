-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre LD08: falla si la identidad normativa real sí existe en `titulosNormalizados420` (`"codigo civil"`).
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» 134 "art-104" «codigo-organico-administrativo» 370 "disposicion-derogatoria-segunda" "codigo civil" false = true := by
  decide
