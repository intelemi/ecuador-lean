-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A1.CodigoTributario
open LeyesEc.Ejecutable.A1.CodigoTributario

-- Falsa: el art. 55 CT prohíbe declarar la prescripción de oficio (alegadaExpresamente = false)
example : estaPrescrita ⟨.desdeExigibilidad, 2015, 2026, false⟩ = some true := by decide +kernel
