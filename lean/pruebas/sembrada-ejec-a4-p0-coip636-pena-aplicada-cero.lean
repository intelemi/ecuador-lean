-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coip
open LeyesEc.Ejecutable.A4.Coip

-- Falsa (P0-02): COIP art. 636 nunca admite pena aplicada de 0 meses en procedimiento abreviado
example : evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 24, 0⟩ = some true := by
  decide +kernel
