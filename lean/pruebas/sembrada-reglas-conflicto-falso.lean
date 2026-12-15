-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base
open LeyesEc.Reglas
def compatibles : List Cota := [
  { lo := some 5, hi := none, fuente := "a" },
  { lo := none, hi := some 10, fuente := "b" }
]
example : ¬ ∃ v : Int, ∀ c ∈ compatibles, c.cumple v := choca_sound compatibles (by decide +kernel)
