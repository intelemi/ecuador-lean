-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: una ancla inexistente en `LeyesEc.Corpus.«codigo-civil»` es rechazada por el kernel.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : unidadVigenteEn LeyesEc.Corpus.«codigo-civil» 0 "art-99999" = true := by decide +kernel
