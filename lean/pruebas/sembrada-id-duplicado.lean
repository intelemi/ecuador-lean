-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
open LeyesEc
def mala : Norma :=
  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [{ id := "art-1", estado := .vigente }, { id := "art-1", estado := .vigente }] }
example : normaValida mala 2 = true := by decide +kernel
