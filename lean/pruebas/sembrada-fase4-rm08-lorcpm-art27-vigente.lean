-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (estado): art-27 de LORCPM está .derogado, no .vigente.
example : unidadVigenteEn «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 26 "art-27" = true := by
  decide +kernel
