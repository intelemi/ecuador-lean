-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.CodigoTrabajo
open LeyesEc.Ejecutable.A2.CodigoTrabajo

-- Falsa (regresión P0-01): retener 11 % por multas está expresamente prohibido por art. 44 lit. b CT
example : retencionMultaCTPermitida 11000 100000 = true := by decide +kernel
