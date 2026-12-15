-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-11, Astra #28): GAD parroquial rural no está sujeto a la reducción del art. 198.1
example : porcentajesTransferenciaGAD .parroquialRural ⟨2028, 6, 1⟩ 40 100 = some (15, 5) := by decide +kernel
