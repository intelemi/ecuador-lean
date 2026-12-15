-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: el día 179 cae fuera de la ventana de derecho [180, 300] del art. 62 CC.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : ventanaConcepcionArt62CC 179 = true := by decide +kernel
