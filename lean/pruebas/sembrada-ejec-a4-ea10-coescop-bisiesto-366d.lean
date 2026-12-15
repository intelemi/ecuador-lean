-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.DisciplinarioSeguridad
open LeyesEc.Ejecutable.A4.DisciplinarioSeguridad

-- Falsa (EA10 bisiesto): 2023-03-01 -> 2024-03-01 son 366 días (> 365 días), fuera de ventana
example : dentroVentana365DiasCOESCOP ⟨2023, 3, 1⟩ ⟨2024, 3, 1⟩ = true := by decide +kernel
