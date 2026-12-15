-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (EA13): bajo lectura administrativa USD 0,40/elector, el tope cae de 20.000 a 14.000 en 35.000
example :
    limiteGastoAlcaldeDisjuntoDecimasCtv .administrativa40Ctv 34999 ≤
      limiteGastoAlcaldeDisjuntoDecimasCtv .administrativa40Ctv 35000 := by
  decide +kernel
