-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A3

-- Falsa (P1-03): SBU = 0 no puede emitir sanción válida en art. 114 LOSNCP
example :
    evaluarProfundoA3 (.losncpMultaRetencionArt114 1000000 0) =
      .sancion ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica", "art-114"⟩ 0 100000 := by
  decide +kernel
