-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoComercio
open LeyesEc.Ejecutable.A3.CodigoComercio

-- Falsa (P0-06): plan de ahorro con atrasos > valor de rescate SÍ caduca (art. 780 CCom)
example :
    evaluarCaducidadSeguroCCom (.vidaPlanAhorro 50001 50000) ⟨2025, 1, 15⟩ ⟨2025, 6, 1⟩ = some false := by
  decide +kernel
