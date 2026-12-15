-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable
open LeyesEc.Ejecutable

-- Falsa: la suma de unidades vigentes conservadas es exacta (0 perdidas), no inferior en 1
example : resumenGlobal420.ejecutables + resumenGlobal420.l4 + resumenGlobal420.estructurales + 1 =
    resumenGlobal420.totalVigentes := by decide +kernel
