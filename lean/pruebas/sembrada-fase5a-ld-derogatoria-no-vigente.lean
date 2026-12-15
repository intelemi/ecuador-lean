-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación local fiel sobre LD08: altera solo el estado de `disposicion-derogatoria-segunda` en COA a `.derogado`.
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» 134 "art-104" (mutarEstadoUnidad5 «codigo-organico-administrativo» "disposicion-derogatoria-segunda" .derogado) 370 "disposicion-derogatoria-segunda" "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada" false = true := by
  decide
