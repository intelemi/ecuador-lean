-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5

-- Falsa: omitir una norma de A5 rompe la cobertura 100 % respecto a la partición 137/137
example : (modelosA5.tail.map ModeloNorma.slug) = slugsDeArea .a5ConstitucionalTerritorialDerechos := by
  decide +kernel
