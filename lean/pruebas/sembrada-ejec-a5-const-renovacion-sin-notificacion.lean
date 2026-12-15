-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P1-11, Astra #10): prórroga de estado de excepción sin notificación no es conforme a Constitución
example : evaluarEstadoExcepcion ⟨24, 60, true, 30, true, false, false, 137, 0⟩ = .conformeConstitucion := by decide +kernel
