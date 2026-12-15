-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

-- Falsa: concurrencia de atenuante y agravante en COA art. 327 debe abstener (none)
example : (calcularMultaCOAExactaCtv .grave .grupoA 46000 true true none).isSome = true := by decide +kernel
