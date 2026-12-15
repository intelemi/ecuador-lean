-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa (P0-11): 20 horas semanales y 4 diarias NO constituyen jornada ordinaria de 40 horas (LOEI art. 192)
example :
    evaluarJornadaDocenteLOEI .presencialOrdinaria 20 4 = .ordinariaConforme40hMax8h := by decide +kernel
