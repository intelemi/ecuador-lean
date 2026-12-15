-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A2

-- Falsa: omitir un slug de A2 rompe la cobertura estructural 49/49 respecto a la partición 420/420
example : (modelosA2.tail.map ModeloNorma.slug) = slugsDeArea .a2LaboralSeguridadSocial := by
  decide +kernel
