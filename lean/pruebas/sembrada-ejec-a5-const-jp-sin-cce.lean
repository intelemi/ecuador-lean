-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (Const. art. 129): no cabe censurar al Presidente sin dictamen previo de admisibilidad CCE
example :
    evaluarJuicioPolitico ⟨.presidenteOVicepresidente, 137, 46, 92, none, ⟨2025, 5, 1⟩, false⟩ =
      .censuradoYDestituido := by
  decide +kernel
