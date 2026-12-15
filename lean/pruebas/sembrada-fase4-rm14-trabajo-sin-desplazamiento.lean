-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (idxHist < idxAdj): arista local válida, unidades vigentes, idxAdj+1=idxOrig, anclas válidas; SOLO viola idxHist < idxAdj.
example : esRelativaDesfasada [("codigo-del-trabajo", "art-153", "art-152-innum-1", "art-152-innum-1")] «codigo-del-trabajo» 175 "art-153" 174 "art-152-innum-1" 174 "art-152-innum-1" false true = true := by
  decide +kernel
