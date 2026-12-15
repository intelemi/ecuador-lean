-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SaludAlimentacion
open LeyesEc.Ejecutable.A6.SaludAlimentacion

-- Falsa (P0-08): la segunda reincidencia en Tabaco art. 32 es clausura 1–8 días, NO multa de 6–10 RBU
example :
    evaluarSancionTabaco .consumoEspacioLibreHumoArt32 .segundaReincidencia false =
      .multaRBU 6 10 := by decide +kernel
