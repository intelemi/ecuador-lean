-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Intenta anclar un artículo inexistente en el Código Tributario (debe fallar).
example : unidadConEstadoEn6 «codigo-tributario» 73 "art-9999" .vigente = true := by
  decide +kernel
