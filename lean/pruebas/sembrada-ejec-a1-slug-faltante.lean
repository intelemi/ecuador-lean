-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A1

-- Falsa: quitar un slug de A1 rompe la cobertura 100 % respecto a la partición
example : (modelosA1.tail.map ModeloNorma.slug) = slugsDeArea .a1TributarioFinanciero := by
  decide +kernel
