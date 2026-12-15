-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (EA13 literal): con E = 10.000 < 15.000, USD 6.000 viola el piso literal < 35.000 → ≥ USD 20.000
example : cumplePisosLiteralesAlcalde 10000 600000 = true := by decide +kernel
