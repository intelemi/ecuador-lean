-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-11, Astra #29): enero 2026 es anterior al 1-dic-2026 (DT 1.ª-2), no aplica reducción 15 %/5 %
example : porcentajesTransferenciaGAD .municipalODistrital ⟨2026, 1, 15⟩ 40 100 = some (15, 5) := by decide +kernel
