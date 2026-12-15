-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.LeyesEspecialesA2
open LeyesEc.Ejecutable.A2.LeyesEspecialesA2

-- Falsa (regresión P0-04): sin verificar afiliación IESS (none) no puede certificarse conformidad completa
example : evaluarPasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some true, none⟩ = some true := by
  decide +kernel
