-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4 LeyesEc.Corpus

-- Negativa aislada (pertenencia en activasDest): mantiene derogadasDest=[1, 2] válido y SOLO añade 1 a activasDest.
example : esRemisionSubunidadRota aristasSubunidades «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» 4 "art-5" «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» 0 "art-1" "raiz" [1] [1, 3] [1, 2] true = true := by
  decide +kernel
