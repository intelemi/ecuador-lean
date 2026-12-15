-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.Base
open LeyesEc.Tecnica
-- Suma 95 % != 100 %; afirmar que cuadra al 100 % debe fallar.
theorem fallo_reparto_roto : repartoCuadra100 [260, 550, 100, 10, 30] 1000 = true := by
  decide +kernel
