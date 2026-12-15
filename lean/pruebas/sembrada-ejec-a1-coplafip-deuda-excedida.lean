-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.Coplafip
open LeyesEc.Ejecutable.A1.Coplafip

-- Falsa: deuda del 50 % del PIB excede el límite permanente del 40 % (art. 177 innumerado 3)
example : cumpleLimiteDeudaSPNF 5000 10000 .permanente40 = some true := by decide +kernel
