-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Fija `relojesDivergen = false` en `PR6_02` e intenta certificar conflicto de dies a quo (debe fallar).
example : esConflictoDiesAQuo6B «ley-organica-del-servicio-publico» 126 "art-91" «ley-organica-del-servicio-publico» 125 "art-90" «ley-organica-del-servicio-publico» 127 "art-92" «codigo-organico-general-de-procesos» 309 "art-306" 90 90 90 90 1 91 false = true := by
  decide +kernel
