-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Integridad.Jerarquia
open LeyesEc LeyesEc.Integridad
set_option maxRecDepth 200000
example : paresReforma rangoInferior reformasTexto = [(64, 0), (64, 3), (99999, 99999)] := by decide +kernel
