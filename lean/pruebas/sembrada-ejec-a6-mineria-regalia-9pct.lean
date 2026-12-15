-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

-- Falsa: regalía minera general del 9 % (900 pb) excede el techo legal del 8 % (Ley de Minería art. 93)
example : regaliaMineraValidaPB .generalArt93 900 = true := by decide +kernel
