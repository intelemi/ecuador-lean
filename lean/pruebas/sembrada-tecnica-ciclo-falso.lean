-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.Base
open LeyesEc.Tecnica
-- Cadena acíclica no es ciclo cerrado; debe fallar.
theorem fallo_ciclo_falso : esCicloCerrado [("art-1", "art-2"), ("art-2", "art-3")] = true := by
  decide +kernel
