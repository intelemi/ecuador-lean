-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.CodigoTrabajo
open LeyesEc.Ejecutable.A2.CodigoTrabajo

-- Falsa (regresión P0-02): 41 horas semanales excede el límite máximo de 40 horas del art. 50 CT
example : jornadaSemanalArt50Valida 5 41 = true := by decide +kernel
