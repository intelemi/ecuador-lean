-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones

open LeyesEc.Reglas

def cotaCompatA : Cota :=
  { lo := some 4, hi := some 6, loEstricto := false, hiEstricto := false, excluye := false, fuente := "sembrada" }
def cotaCompatB : Cota :=
  { lo := some 5, hi := some 10, loEstricto := false, hiEstricto := false, excluye := false, fuente := "sembrada" }

/-- Debe fallar (defecto único): `[4, 6]` y `[5, 10]` se intersecan en `v = 5`. -/
theorem falla_cuant_falsa : choca [cotaCompatA, cotaCompatB] = true := by
  decide +kernel
