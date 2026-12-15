-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Condición aislada: falla el predicado de orden/unicidad estricta si una clave de la cola 172 se duplica.
example : estrictamenteOrdenadaStr5 ["INT:a->b[numeral:1]", "INT:a->b[numeral:1]"] = true := by
  decide
