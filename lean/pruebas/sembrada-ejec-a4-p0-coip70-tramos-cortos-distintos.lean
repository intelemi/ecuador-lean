-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coip
open LeyesEc.Ejecutable.A4.Coip

-- Falsa (P0-03): 1-30 días (25 % SBU), 1-2 meses (1-2 SBU) y 2-6 meses (2-3 SBU) son distintos en COIP art. 70
example : rangoMultaArt70COIP .dias1a30 = rangoMultaArt70COIP .meses1a2 := by decide +kernel
