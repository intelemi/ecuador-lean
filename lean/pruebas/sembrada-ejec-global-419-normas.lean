-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable
open LeyesEc.Ejecutable

-- Falsa: el cierre global ejecutable tiene exactamente 420 normas, no 419
example : todosModelos420.length = 419 := by decide +kernel
