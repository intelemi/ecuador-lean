-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa: exactamente la mitad (5 de 10) NO cumple «más de la mitad» (LOES art. 63)
example : cumpleQuorumCogobiernoLOES 10 5 = some true := by decide +kernel
