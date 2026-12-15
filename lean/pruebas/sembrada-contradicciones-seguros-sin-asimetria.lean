-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones

open LeyesEc.Contradicciones

/-- Debe fallar (defecto único): si `pPost = 0` tras aceptación en día 30, pagar el día 35 viola `tPago ≤ tAcept + pPost`. -/
theorem falla_seguros_sin_asimetria :
    asimetriaSeguros 30 0 30 30 35 = true := by
  decide +kernel
