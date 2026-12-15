-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (existencia): art-14 existe y está vigente en COMF.
example : unidadAusenteEn «codigo-organico-monetario-y-financiero» "art-14" = true := by
  decide +kernel
