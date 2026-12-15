-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa: omitir una norma de A4 rompe la cobertura 100 % respecto a la partición 44/44
example : (modelosA4.tail.map ModeloNorma.slug) = slugsDeArea .a4ProcesalPenalAdministrativo := by
  decide +kernel
