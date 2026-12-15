-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Inyecta una clave primaria duplicada dentro de `clavesNuevas6A` y afirma unicidad (debe fallar).
example : todosUnicosStr6 ("codigo-tributario:art-56-7" :: clavesNuevas6A) = true := by
  decide +kernel
