-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P1-12, Astra #11): un año y un día después del cese es extemporáneo
example :
    evaluarJuicioPolitico ⟨.otraAutoridadArt131, 137, 35, 70, some ⟨2024, 5, 1⟩, ⟨2025, 5, 2⟩, false⟩ =
      .censuradoExAutoridadInhabilitacion2Anios := by
  decide +kernel
