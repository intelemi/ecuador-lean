-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A6 (Plásticos art. 9): prohibición de fase 24 meses NO está vigente al mes 12.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : plasticosProhibicionVigentePorFase .fase24Meses 12 = .determinado true := by decide +kernel
