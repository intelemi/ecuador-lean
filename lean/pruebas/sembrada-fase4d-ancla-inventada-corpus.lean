-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Guarda de fidelidad al corpus: un artículo inexistente en Defensoría Pública debe fallar en kernel.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» [("art-999", 0)] = true := by decide +kernel
