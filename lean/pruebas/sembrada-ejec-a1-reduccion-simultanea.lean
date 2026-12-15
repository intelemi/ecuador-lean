-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
open LeyesEc.Ejecutable

-- Falsa (P1-12): reducir lista y totalUnidadesVigentes a la vez no engaña a modeloFielAlCorpus
def normaDos : LeyesEc.Norma :=
  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [⟨"art-1", .vigente⟩, ⟨"art-2", .vigente⟩] }

def modeloRecortado : ModeloNorma :=
  { slug := "prueba"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 2
    totalUnidadesVigentes := 1
    articulosEjecutables := []
    articulosL4 := ["art-1"]
    articulosEstructurales := []
    reglas := [] }

example : modeloFielAlCorpus modeloRecortado normaDos = true := by decide +kernel
