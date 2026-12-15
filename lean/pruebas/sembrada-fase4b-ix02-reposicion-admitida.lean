-- Generado por scripts/generar_lean_fase4_cruces.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4

-- Condición aislada: si COA art. 219 incluyera 'reposicion', no habría exclusión del catálogo.
theorem sembrada_negativa : (esConflictoExclusividadYUnidadCOA catalogoFase4B LeyesEc.Corpus.«codigo-organico-administrativo» 218 "art-219" 41 "art-42" 157 "art-158" LeyesEc.Corpus.«ley-organica-de-las-personas-con-discapacidad» 137 "art-138" 130 "art-131" 136 "art-137" 156 "disposicion-derogatoria-segunda" true ["apelacion", "extraordinario_revision", "reposicion"] "reposicion" ["dias"] "horas" 3 48) = true := by
  decide +kernel
