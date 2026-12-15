-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A3

-- Falsa: omitir una norma de A3 rompe la cobertura 100 % respecto a la partición 37/37
example : (modelosA3.tail.map ModeloNorma.slug) = slugsDeArea .a3SocietarioMercantilCivil := by
  decide +kernel
