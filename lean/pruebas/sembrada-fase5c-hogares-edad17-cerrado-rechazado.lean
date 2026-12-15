-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: por cláusula abierta (arts. 24 y 3, D5C_11), edad 17 debe abstenerse en .indeterminadoL4 y no asignarse cerradamente
example : hogaresSistemaCEstablecimiento 17 = .determinado .escuelaDelTrabajo := by
  decide +kernel
