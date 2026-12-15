-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C12

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Supone que `codigo-de-comercio:art-77` no es incompatible (`destTieneDominioIncompatible = false`) e intenta certificar `DS04` (debe fallar).
example : esDerivaSemantica6 «ley-de-los-corredores-de-bienes-raices» 2 "art-3" «codigo-de-comercio» 76 "art-77" true false false = true := by
  decide +kernel
