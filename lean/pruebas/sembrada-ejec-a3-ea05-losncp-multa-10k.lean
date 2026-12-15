-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.ContratacionCompetencia
open LeyesEc.Ejecutable.A3.ContratacionCompetencia

-- Falsa (EA05): con pago retenido USD 10.000 (< 100 SBU), el intervalo literal [10 SBU, 10 % V] es vacío
example : rangoMultaArt114LOSNCPNoVacio 1000000 46000 = true := by decide +kernel
