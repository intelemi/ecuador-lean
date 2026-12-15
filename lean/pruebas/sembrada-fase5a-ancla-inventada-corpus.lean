-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Condición aislada: falla al anclar una unidad inexistente (`art-9999`) en `LeyesEc.Corpus`.
example : unidadVigenteEn5 «codigo-tributario» 0 "art-9999" = true := by
  decide
