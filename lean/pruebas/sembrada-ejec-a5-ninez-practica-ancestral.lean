-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios
open LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios

-- Falsa (P1-24, Astra #35): práctica ancestral formativa con las 4 condiciones del art. 86 está permitida a los 14 años
example : cumpleTrabajoAdolescenteNinez ⟨14, 4, 5, false, false, true, true⟩ = false := by decide +kernel
