-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: diagnóstico adulto exige 5 años sin recaída tras tratamiento curativo, no 4 (art. 6)
example : cancerDerechoOlvidoOncologico 30 4 true true = .determinado true := by
  decide +kernel
