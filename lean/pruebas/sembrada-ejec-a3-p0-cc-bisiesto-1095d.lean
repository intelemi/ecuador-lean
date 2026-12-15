-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoCivil
open LeyesEc.Ejecutable.A3.CodigoCivil

-- Falsa (P0-04): del 2023-01-01 al 2025-12-31 (1095 días con 2024 bisiesto) NO completa 3 años civiles (art. 33 CC)
example :
    cumplePrescripcionAdqCivil .ordinariaMueble ⟨2023, 1, 1⟩ ⟨2025, 12, 31⟩ 0 = some true := by decide +kernel
