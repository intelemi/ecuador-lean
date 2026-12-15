-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C15

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Intenta anclar un artículo inexistente en la LOEI (debe fallar).
example : unidadConEstadoEn6 «ley-organica-de-educacion-intercultural» 176 "art-9999" .vigente = true := by
  decide +kernel
