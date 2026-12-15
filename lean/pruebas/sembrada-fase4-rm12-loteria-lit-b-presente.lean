-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (pertenencia en activasDest): inserta literal b) (ordinal 2) como activo en art-18.
example : esRemisionSubunidadRota aristasSubunidades «ley-para-la-concesion-de-la-loteria-del-futbol» 23 "disposicion-transitoria-quinta" «ley-para-la-concesion-de-la-loteria-del-futbol» 17 "art-18" "raiz" [2] [2] [] false = true := by
  decide +kernel
