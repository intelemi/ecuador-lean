-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.Comf
open LeyesEc.Ejecutable.A1.Comf

-- Falsa: entidad con activos de USD 100M tiene techo 0,001 % (USD 1.000) < piso 30 SBU (USD 13.800)
example : rangoMultaCOMFValido .leve .publicaPrivadaOSfpsSeg1 10000000000 46000 = true := by
  decide +kernel
