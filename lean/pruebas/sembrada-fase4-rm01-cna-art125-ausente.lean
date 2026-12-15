-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (existencia): art-125 existe y está vigente en CNA.
example : unidadAusenteEn «codigo-de-la-ninez-y-adolescencia» "art-125" = true := by
  decide +kernel
