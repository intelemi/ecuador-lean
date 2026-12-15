-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6
open LeyesEc.Ejecutable.A6

-- Falsa (P0-09): la revocatoria de título habilitante en LOTEL art. 121.4 JAMÁS es `.cumple`
example :
    evaluarProfundoA6 (.lotelSancion .cuartaDirecta (some 100000000) false 46000) =
      .cumple ⟨TelecomComunicacionPostal.slugLOTEL, "art-121"⟩ "lotel_art121_revocatoria_titulo_habilitante" := by
  decide +kernel
