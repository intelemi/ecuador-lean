-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en LRTI art. 10-innum-2, 3 cargas familiares corresponden exactamente a 14 canastas (no 12).
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : canastasGastosPersonalesArt10Innum2LRTI 3 false = 12 := by decide +kernel
