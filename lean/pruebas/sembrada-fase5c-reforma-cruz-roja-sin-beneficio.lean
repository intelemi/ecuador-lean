-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: vehículo de Cruz Roja (art. 6 lit. d) está exento totalmente, no sinBeneficio
example : reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg = .determinado .sinBeneficio := by
  decide +kernel
