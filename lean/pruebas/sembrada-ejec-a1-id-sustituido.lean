-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
open LeyesEc.Ejecutable

-- Falsa (P1-12): sustituir un ID real del corpus por uno inventado conservando cardinalidad debe fallar
def normaReal : LeyesEc.Norma :=
  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [⟨"art-1", .vigente⟩, ⟨"art-2", .vigente⟩] }

def modeloSustituido : ModeloNorma :=
  { slug := "prueba"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 2
    totalUnidadesVigentes := 2
    articulosEjecutables := ["art-falso"]
    articulosL4 := ["art-2"]
    articulosEstructurales := []
    reglas := [⟨"r1", "art-falso", .obligacion, "general", .otra, none, none, false, true, "ok"⟩] }

example : modeloFielAlCorpus modeloSustituido normaReal = true := by decide +kernel
