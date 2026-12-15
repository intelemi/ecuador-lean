-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyCompanias
open LeyesEc.Ejecutable.A3.LeyCompanias

-- Falsa: art. 95 Ley de Compañías prohíbe más de 15 socios en Cía. Ltda.
example : numeroSociosValido .ciaLtda 16 = true := by decide +kernel
