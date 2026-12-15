-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.Losep
open LeyesEc.Ejecutable.A2.Losep

-- Falsa (EA03): LOSEP art. 28 lit. f rechaza 15 meses adicionales con 84 d de maternidad (tope 12 m / 456 d)
example : licenciaSinRemuneracionPermitidaLOSEP 15 84 456 = true := by decide +kernel
