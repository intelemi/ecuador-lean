-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A3

-- Falsa (P0-10): informe CGE no autoriza automáticamente 35 % exclusivamente en órdenes de trabajo (art. 103 tope 2 %)
example :
    evaluarProfundoA3 (.losncpModificacionesObra 0 0 35 true) =
      .cumple ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica", "art-101"⟩
        "losncp_art101_modificaciones_dentro_tope" := by
  decide +kernel
