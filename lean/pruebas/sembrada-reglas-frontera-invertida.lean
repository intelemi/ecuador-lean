-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base
open LeyesEc.Reglas
def cotaEstricta : Cota := { lo := none, hi := some 18, hiEstricto := true, fuente := "menor de 18" }
example : cotaEstricta.cumple 18 := by simp only [← Cota.cumpleB_iff]; decide +kernel
