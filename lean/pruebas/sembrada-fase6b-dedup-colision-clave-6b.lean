-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Inyecta una clave primaria duplicada en `clavesNuevas6B` y afirma unicidad (debe fallar).
example : todosUnicosStr6 ("ley-organica-de-educacion-intercultural:art-175" :: clavesNuevas6B) = true := by
  decide +kernel
