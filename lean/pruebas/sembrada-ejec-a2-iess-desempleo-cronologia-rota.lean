-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.SeguridadSocialIess
open LeyesEc.Ejecutable.A2.SeguridadSocialIess

-- Falsa (regresión P1-06): solicitud el día 106 con solo 60 días de cesantía es cronológicamente inconsistente
example : cumpleRequisitosAccesoDesempleoIESS 24 6 60 106 false = true := by decide +kernel
