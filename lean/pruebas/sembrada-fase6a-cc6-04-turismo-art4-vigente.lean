-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C06

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Muta `ley-de-camaras-provinciales-de-turismo:art-4` a `.vigente` e intenta certificar `CC6_04` (debe fallar).
example : esReboteCCParcialSobreIntegra6 «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» 2 "art-3" (mutarEstadoUnidad6 «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» "art-4" .vigente) 3 "art-4" true true false = true := by
  decide +kernel
