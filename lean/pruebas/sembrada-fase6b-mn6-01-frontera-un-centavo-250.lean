-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C12

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Prueba frontera exacta `250 sucres = USD 0,01` (ya satisfacible en centavos) en `MN6_01` (debe fallar).
example : esTechoSucresSubcentavo6B «ley-de-inquilinato» 10 "art-11" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 250 25000 true = true := by
  decide +kernel
