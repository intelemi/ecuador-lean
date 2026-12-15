-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C05

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Intenta certificar como vigente un artículo `.derogado` real del Código Tributario (`art-354`, idx=379) (debe fallar).
example : unidadConEstadoEn6 «codigo-tributario» 379 "art-354" .vigente = true := by
  decide +kernel
