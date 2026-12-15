-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: liquidación universitaria de 9 años sin prórrogas autorizadas por la junta infringe art. 4
example : extincionUniversidadesPlazosFideicomiso 30 45 60 9 0 = .determinado true := by
  decide +kernel
