-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones

open LeyesEc.Contradicciones

/-- Debe fallar (defecto único: misma entidad en `tieneSupervisionDuplicada`).
    Los sectores coinciden y `coordEnArt = false`, pero ambas asignaciones recaen en la misma entidad. -/
theorem falla_competencia_misma_entidad :
    tieneSupervisionDuplicada
      "Superintendencia de Bancos" "Superintendencia de Bancos"
      ["publico", "privado"] ["publico", "privado"] false = true := by
  decide +kernel
