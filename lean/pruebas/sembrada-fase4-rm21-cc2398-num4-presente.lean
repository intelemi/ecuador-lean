-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (pertenencia en activasDest): inserta numeral 4 como activo en CC art-2398.
example : esRemisionSubunidadRota aristasSubunidades «ley-de-companias» 694 "art-450" «codigo-civil» 2401 "art-2398" "raiz" [4] [1, 2, 3, 4] [] false = true := by
  decide +kernel
