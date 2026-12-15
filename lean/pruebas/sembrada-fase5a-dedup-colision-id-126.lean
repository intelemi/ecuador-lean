-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Condición aislada: falla la guarda de no-solape si se reutiliza un ID histórico (`PL01`).
example : sinSolapeStr5 ["LD01", "PL01"] idsHistoricos126 = true := by
  decide
