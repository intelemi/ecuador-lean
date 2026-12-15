-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa (EA16): el artículo precedente a art. 210 es art. 209 (muy graves), no art. 207 (leves)
example : articuloPrecedenteArt210 = articuloInfraccionesLevesLOEI := by decide +kernel
