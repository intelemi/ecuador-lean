-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
open LeyesEc.Ejecutable.A3.LeyesEspecialesA3

-- Falsa (P1-02): el día exacto del aniversario de 6 meses (2025-07-15) aún NO prescribe bajo CC art. 33
example :
    prescritoInquilinatoArt50Fecha 7500000 ⟨2025, 1, 15⟩ ⟨2025, 7, 15⟩ = some true := by decide +kernel
