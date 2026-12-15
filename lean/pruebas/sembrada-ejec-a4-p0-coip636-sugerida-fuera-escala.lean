-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coip
open LeyesEc.Ejecutable.A4.Coip

-- Falsa (P0-02): pena sugerida de 600 meses excede el máximo legal de 60 meses del tipo penal
example : evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 600, 24⟩ = some true := by
  decide +kernel
