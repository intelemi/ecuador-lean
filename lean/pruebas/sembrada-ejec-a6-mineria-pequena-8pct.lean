-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

-- Falsa (P0-06): pequeña minería paga regalía fija del 3 % (300 pb), NO 8 % (800 pb)
example : regaliaMineraValidaPB .pequenaMineriaArt93 800 = true := by decide +kernel
