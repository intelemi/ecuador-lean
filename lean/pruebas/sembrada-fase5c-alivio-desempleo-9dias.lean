-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: 9 días de desempleo incumple el piso de 10 días del art. 3
example : alivioSeguroDesempleoElegible 24 6 9 9 true true false true = .determinado true := by
  decide +kernel
