-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
open LeyesEc
def mala : Norma :=
  { slug := "prueba-org", tipo := .leyOrganica, jerarquia := 4,
    unidades := [{ id := "art-1", estado := .vigente }] }
example : normaValida mala 1 = true := by decide +kernel
