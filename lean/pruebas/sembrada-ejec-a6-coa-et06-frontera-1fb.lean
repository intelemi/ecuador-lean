-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

-- Falsa (ET06): exactamente 1 FB en COA art. 323 es frontera ambigua, no grupo A determinado
example : clasificarGrupoCOA false 1172200 1172200 = .determinado .grupoA := by decide +kernel
