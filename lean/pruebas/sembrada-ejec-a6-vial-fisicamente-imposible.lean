-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SectoresProductivosTransporte
open LeyesEc.Ejecutable.A6.SectoresProductivosTransporte

-- Falsa: no se puede portar en circulación un dispositivo con el que no se cuenta
example :
    evaluarDispositivosVial ⟨true, true, false, true, true⟩ = .sinInfraccion := by decide +kernel
