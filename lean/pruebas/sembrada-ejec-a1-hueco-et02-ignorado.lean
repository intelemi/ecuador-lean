-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.ConflictoArmado
open LeyesEc.Ejecutable.A1.ConflictoArmado

-- Falsa: USD 5.000.000,00 (500.000.000 centavos) cae exactamente en el hueco ET02
example : tarifaContribucionBancaPB 500000000 = some 500 := by decide +kernel
