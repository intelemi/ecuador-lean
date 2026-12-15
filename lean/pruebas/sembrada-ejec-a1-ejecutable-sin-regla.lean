-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
open LeyesEc.Ejecutable

-- Falsa (P1-12): un artículo declarado ejecutable sin ninguna regla compilada debe fallar
def normaUno : LeyesEc.Norma :=
  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,
    unidades := [⟨"art-1", .vigente⟩] }

def modeloVacio : ModeloNorma :=
  { slug := "prueba"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 1
    totalUnidadesVigentes := 1
    articulosEjecutables := ["art-1"]
    articulosL4 := []
    articulosEstructurales := []
    reglas := [] }

example : modeloFielAlCorpus modeloVacio normaUno = true := by decide +kernel
