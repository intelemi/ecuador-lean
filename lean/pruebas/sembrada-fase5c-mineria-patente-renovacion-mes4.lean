-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: renovación anual de patente minera en abril (mes 4 > 3) prohibida sin prórroga (art. 5)
example : mineriaPatenteConservacion false 0 4 1 false false false = .determinado { num := 25, den := 1000 } := by
  decide +kernel
