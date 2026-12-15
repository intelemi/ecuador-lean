-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A3

-- Falsa (P0-08): las COAC están expresamente excepcionadas del reparto ordinario del art. 54 LOEPS
example :
    evaluarProfundoA3 (.loepsExcedentesArt54 .ahorroYCreditoCOAC 30 5) =
      .cumple ⟨"ley-organica-de-economia-popular-y-solidaria", "art-54"⟩ "loeps_art54_distribucion_valida_100pct" := by
  decide +kernel
