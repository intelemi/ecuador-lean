-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en CT art. 196 a los 13 meses aún no se ha completado un año posterior al primero.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : aniosCompletosFondoReservaArt196CT 13 = 1 := by decide +kernel
