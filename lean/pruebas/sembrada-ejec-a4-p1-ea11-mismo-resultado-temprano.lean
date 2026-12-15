-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa (P1-05): antes de ambos vencimientos (2025-03-15), ambas lecturas coinciden en vigente (no emitir L4)
example :
    evaluarProfundoA4 (.cogepAbandono
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 2, 10⟩, ⟨2025, 3, 15⟩, true, false, false⟩) =
      .indeterminadoL4 ⟨"codigo-organico-general-de-procesos", "art-245"⟩
        "EA11_divergencia_decisoria_art245_gestion_util_vs_art246" := by
  decide +kernel
