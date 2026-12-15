-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa (P0-08): notificación en día 40 nunca puede clasificarse como resuelta dentro de 30 días hábiles
example :
    evaluarProfundoA4 (.coaSilencioAdministrativo ⟨true, some 40, false, false⟩) =
      .cumple ⟨"codigo-organico-administrativo", "art-207"⟩ "coa_art207_resuelto_dentro_30_dias_habiles" := by
  decide +kernel
