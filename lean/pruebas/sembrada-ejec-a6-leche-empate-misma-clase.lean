-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SaludAlimentacion
open LeyesEc.Ejecutable.A6.SaludAlimentacion

-- Falsa (P1-04): dos faltas distintas de igual clase en art. 43 abstienen (no usan Nat.max inventado)
example :
    evaluarConcurrenciaLeche43 .art46Num1_Grave2SBU .art46Num2_Grave3SBU false none =
      .sancionUnicaDecimasSBU 30 := by decide +kernel
