-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.Comf
open LeyesEc.Ejecutable.A1.Comf

-- Falsa (P0-03): títulos del Estado/BCE NO eximen del límite del 10 %/20 % del patrimonio técnico
example :
    cumpleLimiteCreditoCOMF
      { montoCentavos := 210, ptCentavos := 1000, pdCentavos := 1000,
        garantiaCentavos := 0, esTituloEstadoBCE := true } = some true := by
  decide +kernel
