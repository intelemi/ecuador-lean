-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SaludAlimentacion
open LeyesEc.Ejecutable.A6.SaludAlimentacion

-- Falsa (EA17): art. 46 num. 3 tiene encabezado grave y texto literal leve (inconsistentes)
example :
    claseSegunEncabezadoLeche .art46Num3_EncabezadoGraveTextoLeve3SBU =
    claseSegunTextoNumeralLeche .art46Num3_EncabezadoGraveTextoLeve3SBU := by decide +kernel
