-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa (P0-09): con USD 12.000 transportados y USD 3.000 omitidos, la multa al 30 % es USD 900 (no .noAplica ni USD 3.600)
example :
    evaluarProfundoA4 (.lavadoMultaAduanera ⟨1200000, 300000, false, true⟩) =
      .noAplica ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos", "art-84"⟩ := by
  decide +kernel
