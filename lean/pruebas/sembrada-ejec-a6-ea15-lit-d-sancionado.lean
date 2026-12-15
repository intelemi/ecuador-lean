-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa (EA15): art. 211 lit. d NO tiene sanción directa asignada en el catálogo del art. 212 LOEI
example : (sancionDirectaArt212 .litD_DeteriorarODestruirBienes).isSome = true := by decide +kernel
