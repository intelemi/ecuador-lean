-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.Lrti
open LeyesEc.Ejecutable.A1.Lrti

-- Falsa: la tarifa presidencial de IVA no puede superar el 15 % (1600 pb = 16 %)
example : tarifaIVAPresidencialValida 1600 true = true := by decide +kernel
