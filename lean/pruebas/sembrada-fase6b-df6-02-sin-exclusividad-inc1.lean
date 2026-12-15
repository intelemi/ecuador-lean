-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C17

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Suprime exclusividad del inciso 1 (`inc1SoloEspecialistas = false`) en `DF6_02` (debe fallar).
example : esConflictoHabilitacionPrescripcion6B «ley-organica-de-salud-mental» 51 "art-49" «ley-organica-de-salud-mental» 46 "art-45" «ley-organica-de-salud-mental» 73 "art-71" «ley-organica-de-salud» 172 "art-168" false true true true true = true := by
  decide +kernel
