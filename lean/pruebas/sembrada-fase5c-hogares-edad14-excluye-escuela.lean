-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: la edad 14 encaja en ambos establecimientos descritos (arts. 25 y 27), no solo casaDeMenores
example : hogaresSistemaCEstablecimiento 14 = .determinado .casaDeMenores := by
  decide +kernel
