-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Supone que `art-56-6` sí contiene el dominio exigido (`destTieneDominioExigido = true`) e intenta certificar deriva (debe fallar).
example : esDerivaSemanticaConRef6 «codigo-tributario» 73 "art-56-7" «codigo-tributario» 72 "art-56-6" «codigo-tributario» 68 "art-56-2" .vigente true true true true = true := by
  decide +kernel
