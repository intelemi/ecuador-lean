-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (pertenencia a aristasInexistentes): origen vigente y destino realmente ausente; SOLO falla aristas.contains.
example : esRemisionInexistente aristasInexistentes «constitucion-de-la-republica-del-ecuador» 0 "art-1" «codigo-civil» "art-9999" = true := by
  decide +kernel
