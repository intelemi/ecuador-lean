-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Contradicciones
import LeyesEc.Corpus.C00

open LeyesEc.Contradicciones LeyesEc.Corpus

/-- Debe fallar (defecto único: ausencia en la tabla cerrada `hechosCompetencia`).
    Las tres unidades de `codigo-civil` están activas, las entidades difieren y comparten sector,
    pero `"CC99"` no existe en la tabla canónica `hechosCompetencia`. -/
theorem falla_competencia_inventada :
    esDuplicacionCompetenciaCertificada "CC99"
      «codigo-civil» 0 "art-1" "000000000000"
      «codigo-civil» 1 "art-2" "000000000000"
      «codigo-civil» 2 "art-3" "000000000000"
      "objeto_inventado" "Entidad A" "Entidad B"
      ["publico"] ["publico"] = true := by
  decide +kernel
