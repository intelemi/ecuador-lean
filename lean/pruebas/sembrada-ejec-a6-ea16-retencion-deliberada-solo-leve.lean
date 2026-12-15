-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa (EA16): retener deliberadamente documentos académicos NO produce solo falta leve
example :
    evaluarRetencionDocumentosLOEI ⟨true, true, .publica, true, false⟩ =
      .soloLeveArt207cMulta10PctPublica := by decide +kernel
