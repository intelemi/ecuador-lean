-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coip
open LeyesEc.Ejecutable.A4.Coip

-- Falsa: con solo 2 delitos dolosos (no >= 3), la acumulación no puede exceder 40 años (480 meses)
example : penaAcumuladaCOIPMeses [360, 360] true true = some 720 := by decide +kernel
