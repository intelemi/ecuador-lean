-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (Astra #15): 300.000 corresponde al tramo 12,5 % (125‰), no al 10 % (100‰)
example : porcentajePorMilLOPC26 300000 = some 100 := by decide +kernel
