-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: art-64 está ausente en ley-de-reforma-tributaria (GA01)
example : articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = false := by
  decide +kernel
