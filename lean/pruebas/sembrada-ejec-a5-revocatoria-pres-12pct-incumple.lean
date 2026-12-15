-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (P0-02, Astra #13): bajo el mínimo acumulativo constitucional (15 %), 12 % para Presidencia incumple
example :
    evaluarRevocatoriaMandato ⟨true, 13000000, 1560000, 2, 4, 0⟩ = .firmasSuficientes := by
  decide +kernel
