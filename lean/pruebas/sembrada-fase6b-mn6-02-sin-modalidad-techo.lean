-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Desactiva `tieneModalidadTecho = false` (piso en lugar de techo) en `MN6_02` (debe fallar).
example : esTechoSucresSubcentavo6B «ley-de-camaras-de-comercio» 22 "art-23" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 30 25000 false = true := by
  decide +kernel
