-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coa
open LeyesEc.Ejecutable.A4.Coa

-- Falsa (P0-10): art. 306 («dentro de 48 horas», sin calificar término/plazo) no es violación automática de art. 158
example : esValidoArt158COA .lapsoSinCalificar .horas = false := by decide +kernel
