-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SaludAlimentacion
open LeyesEc.Ejecutable.A6.SaludAlimentacion

-- Falsa (EA17): la concurrencia de art. 46.1 y art. 46.3 dispara contradicción EA17
example :
    evaluarConcurrenciaLeche43 .art46Num1_Grave2SBU .art46Num3_EncabezadoGraveTextoLeve3SBU false none =
      .sancionUnicaDecimasSBU 20 := by decide +kernel
