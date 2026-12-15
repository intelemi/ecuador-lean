-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.ContratacionCompetencia
open LeyesEc.Ejecutable.A3.ContratacionCompetencia

-- Falsa (EA05): USD 45.999,99 (4.599.999 ctv) sigue bajo el punto de quiebre 100 SBU = USD 46.000,00
example : rangoMultaArt114LOSNCPNoVacio 4599999 46000 = true := by decide +kernel
