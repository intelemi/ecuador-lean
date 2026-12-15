-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoComercio
open LeyesEc.Ejecutable.A3.CodigoComercio

-- Falsa (P0-07): con impedimento acreditado (art. 729 CCom) antes de los 5 años, no puede declararse prescrita
example :
    evaluarPrescripcionCCom ⟨.contratoSeguro, ⟨2021, 1, 10⟩, ⟨2024, 6, 1⟩, true, some false, true⟩ = some true := by
  decide +kernel
