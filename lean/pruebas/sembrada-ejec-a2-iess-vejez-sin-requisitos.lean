-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.SeguridadSocialIess
open LeyesEc.Ejecutable.A2.SeguridadSocialIess

-- Falsa: con 59 años y 360 imposiciones no se cumplen los requisitos del art. 185 LSS
example : cumpleJubilacionOrdinariaVejez 59 360 = true := by decide +kernel
