-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.LogjccGarantias
open LeyesEc.Ejecutable.A5.LogjccGarantias

-- Falsa (P1-14, Astra #31): tercero que debió ser parte computa 20 días hábiles desde conocimiento, no desde notificación previa
example :
    aepTempestivaCaso ⟨.terceroDebioSerParte, some ⟨2025, 1, 2⟩, some ⟨2025, 3, 3⟩, none, ⟨2025, 3, 31⟩, []⟩ = some false := by
  decide +kernel
