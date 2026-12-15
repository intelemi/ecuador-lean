-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones

open LeyesEc.Contradicciones

/-- Debe fallar (defecto único): dos permisos son compatibles en Lógica Deóntica Estándar. -/
theorem falla_deontica_compatible :
    deonticamenteIncompatibles .permitido .permitido = true := by
  decide +kernel
