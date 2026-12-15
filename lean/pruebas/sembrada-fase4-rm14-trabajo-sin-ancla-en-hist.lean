-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (anclaEnHist): conserva arista e índices exactos de RM14 y SOLO cambia anclaEnHist a false.
example : esRelativaDesfasada aristasRelativasDesfasadas «codigo-del-trabajo» 175 "art-153" 174 "art-152-innum-1" 169 "art-152" false false = true := by
  decide +kernel
