-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (P0-02, Astra #14): 15 % exacto (1.950.000 de 13M) cumple el mínimo presidencial
example :
    evaluarRevocatoriaMandato ⟨true, 13000000, 1950000, 2, 4, 0⟩ = .firmasInsuficientes := by
  decide +kernel
