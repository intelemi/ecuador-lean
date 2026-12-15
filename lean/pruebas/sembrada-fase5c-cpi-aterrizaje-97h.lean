-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: detención de 97 h excede tope absoluto de 96 h (art. 20)
example : cpiAterrizajeImprevistoDetencionValida 97 = .determinado true := by
  decide +kernel
