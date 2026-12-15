-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones
import LeyesEc.Corpus.C01

open LeyesEc.Contradicciones LeyesEc.Corpus

/-- Debe fallar (defecto único: ausencia en la tabla cerrada `hechosDeonticos`).
    Los artículos `art-1` y `art-2` están activos en `LeyesEc.Corpus` y `.prohibido`/`.permitido`
    son incompatibles, pero el par inventado `"CD99"` no consta en `hechosDeonticos`. -/
theorem falla_deontica_inventada :
    esDeonticoCertificado "CD99"
      «constitucion-de-la-republica-del-ecuador» 0 "art-1" "000000000000"
      «constitucion-de-la-republica-del-ecuador» 1 "art-2" "000000000000"
      "conducta_inventada" .prohibido .permitido = true := by
  decide +kernel
