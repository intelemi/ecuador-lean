-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: art-10 de medicamentos genéricos está en estado .derogado
example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» [("art-10", 9)] = true := by
  decide +kernel
