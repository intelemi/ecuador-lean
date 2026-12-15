-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base
open LeyesEc.Reglas
def cotaExcl : Cota := { lo := none, hi := some 200, hiEstricto := true, excluye := true, fuente := "inadmisible < 200/3%" }
example : cotaExcl.cumple 199 := by simp only [← Cota.cumpleB_iff]; decide +kernel
