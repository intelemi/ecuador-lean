-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: la cobertura COSEDE de bancos privados y SFPS seg. 1 nunca baja de USD 32.000 (COMF art. 328).
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : coberturaCosedeCentavosArt328COMF true 1190200 = .determinado 2380400 := by decide +kernel
