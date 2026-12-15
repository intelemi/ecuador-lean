-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoComercio
open LeyesEc.Ejecutable.A3.CodigoComercio

-- Falsa: art. 293 CCom prohíbe declarar la prescripción mercantil de oficio
example :
    evaluarPrescripcionCCom ⟨.letraCambioOPagare, ⟨2015, 1, 1⟩, ⟨2026, 1, 1⟩, false, some false, false⟩ = some true := by
  decide +kernel
