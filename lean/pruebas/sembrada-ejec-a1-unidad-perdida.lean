-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C03
open LeyesEc.Ejecutable

-- Falsa: un ModeloNorma que omite una unidad vigente no pasa modeloFielAlCorpus
def normaMini : LeyesEc.Norma :=
  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [⟨"art-1", .vigente⟩, ⟨"art-2", .vigente⟩, ⟨"art-3", .vigente⟩] }

def modeloRoto : ModeloNorma :=
  { slug := "prueba"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2"]
    articulosEstructurales := []
    reglas := [⟨"r1", "art-1", .obligacion, "general", .otra, none, none, false, true, "ok"⟩] }

example : modeloFielAlCorpus modeloRoto normaMini = true := by decide +kernel
