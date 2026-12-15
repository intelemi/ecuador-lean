-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
open LeyesEc
def dest : Norma :=
  { slug := "dest", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [{ id := "art-1", estado := .vigente }, { id := "art-2", estado := .vigente }] }
def refs : List RefU := [{ sitio := "art-1", unidad := "art-1", pu := 1 }]
example : fallasGrupo dest refs = [] := by decide +kernel
