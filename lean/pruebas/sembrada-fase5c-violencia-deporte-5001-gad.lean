-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: aforo autorizado 5001 corresponde al ente rector de riesgos, no al GAD municipal
example : violenciaDeporteAutoridadPlan 5001 = .determinado .gadMunicipal := by
  decide +kernel
