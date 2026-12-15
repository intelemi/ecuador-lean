-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyCompanias
open LeyesEc.Ejecutable.A3.LeyCompanias

-- Falsa (P0-02 y P0-03): EURL exige reserva legal 10 % (art. 47) y prohíbe aportes en especie (art. 20)
example :
    aporteMinimoReservaAnualCtv .eurl 100000 500000 0 = 0 ∨
    capitalInicialValido ⟨.eurl, 460000, 460000, 46000, true, true, 0⟩ = true := by decide +kernel
