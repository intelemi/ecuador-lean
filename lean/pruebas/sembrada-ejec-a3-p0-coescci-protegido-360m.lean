-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
open LeyesEc.Ejecutable.A3.LeyesEspecialesA3

-- Falsa (P0-09): persona protegida en último tramo COESCCI art. 32-4 recibe hasta 360 meses, no 240
example : plazoConvenioCOESCCIMeses 5500001 true = some 240 := by decide +kernel
