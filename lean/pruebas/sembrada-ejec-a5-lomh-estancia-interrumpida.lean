-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios
open LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios

-- Falsa (P1-23, Astra #34): 25 meses interrumpidos no cumplen la permanencia ininterrumpida del art. 38
example :
    evaluarPersonaRetornadaLOMH ⟨25, false, true, false, false⟩ = .calificaConsensuadoMasDosAnios := by
  decide +kernel
