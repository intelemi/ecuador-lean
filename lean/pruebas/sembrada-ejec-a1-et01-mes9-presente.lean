-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.Lrti
open LeyesEc.Ejecutable.A1.Lrti

-- Falsa: el mes 9 consecutivo no existe en la tabla literal del art. 10 num. 9.1 LRTI (ET01)
example : (deduccionContratacionMujeresPB 9).isSome = true := by decide +kernel
