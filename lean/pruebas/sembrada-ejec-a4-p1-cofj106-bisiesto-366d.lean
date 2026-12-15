-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.DisciplinarioSeguridad
open LeyesEc.Ejecutable.A4.DisciplinarioSeguridad

-- Falsa (P1-15): de 2023-03-01 a 2024-03-01 (año bisiesto de 366 días), 1 año civil aún no ha expirado
example : accionDisciplinariaCOFJ106Prescrita .gravisimaDestitucion ⟨2023, 3, 1⟩ ⟨2024, 3, 1⟩ none = some true := by
  decide +kernel
