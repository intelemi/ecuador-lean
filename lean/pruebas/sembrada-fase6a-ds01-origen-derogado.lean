-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Muta el origen `codigo-tributario:art-56-7` a `.derogado` e intenta certificar `DS01` como deriva vigente->vigente (debe fallar).
example : esDerivaSemanticaConRef6 (mutarEstadoUnidad6 «codigo-tributario» "art-56-7" .derogado) 73 "art-56-7" «codigo-tributario» 72 "art-56-6" «codigo-tributario» 68 "art-56-2" .vigente true false true true = true := by
  decide +kernel
