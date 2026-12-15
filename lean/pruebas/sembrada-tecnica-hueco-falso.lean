-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.TablasEscalas
open LeyesEc.Tecnica
-- 8 meses SÍ está cubierto en tramos_ET01; afirmar que es hueco debe fallar.
theorem fallo_hueco_falso : esHueco tramos_ET01 8 = true := by
  decide +kernel
