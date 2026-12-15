-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en COA art. 181 una medida expresamente levantada en la resolución de inicio no permanece vigente.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : evaluarMedidaProvisionalArt181COA 5 (some 5) (some .levantada) = .vigenteConfirmadaOModificada := by decide +kernel
