-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Fija notificación simultánea (`tNotif = 0`) donde ambos relojes coinciden en `PR6_02` (debe fallar).
example : esConflictoDiesAQuo6B «ley-organica-del-servicio-publico» 126 "art-91" «ley-organica-del-servicio-publico» 125 "art-90" «ley-organica-del-servicio-publico» 127 "art-92" «codigo-organico-general-de-procesos» 309 "art-306" 90 90 90 90 0 91 true = true := by
  decide +kernel
