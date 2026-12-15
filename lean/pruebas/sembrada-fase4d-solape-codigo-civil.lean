-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Guarda de 0 solape: inyectar 'codigo-civil' (de las 91 previas) debe ser rechazado.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : sinSolapeSlugs ["codigo-civil"] slugsPrevios91A1A6 = true := by decide +kernel
