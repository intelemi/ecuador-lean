-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4

-- Falsa (P0-01): 20 % notarial sobre ingreso USD 3.000 (cat5 USD 1.000) nunca equivale a .monto 2000 (USD 20)
example :
    evaluarProfundoA4 (.cofjTasaNotarial 300000 100000 200000) =
      .monto ⟨"codigo-organico-de-la-funcion-judicial", "art-304"⟩ 2000 := by
  decide +kernel
