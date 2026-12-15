-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa (P0-10): un artículo inexistente ("art-999") nunca puede clasificarse como anomalía EA09
example :
    evaluarProfundoA4 (.coaTipadoLapsoArt158 "art-999" .plazo .dias) =
      .indeterminadoL4 ⟨"codigo-organico-administrativo", "art-999"⟩
        "EA09_inconsistencia_tipado_unidades_coa_art158" := by
  decide +kernel
