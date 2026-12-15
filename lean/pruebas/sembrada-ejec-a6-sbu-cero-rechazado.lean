-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6
open LeyesEc.Ejecutable.A6

-- Falsa: SBU = 0 debe abstener en evaluarProfundoA6 (no producir sanción de 0 centavos)
example : evaluarProfundoA6 (.lorhuaaMulta .leve 0) =
    .sancion ⟨AmbienteRecursosEnergia.slugLORHUAA, "art-162"⟩ 0 0 := by decide +kernel
