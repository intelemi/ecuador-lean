-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
open LeyesEc.Ejecutable.A3.LeyesEspecialesA3

-- Falsa (EA07): con canon USD 300 (7.500.000 sucres) al año civil exacto, art. 19 y art. 50 discrepan
example :
    prescritoInquilinatoArt19Fecha ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ =
    prescritoInquilinatoArt50Fecha 7500000 ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ := by decide +kernel
