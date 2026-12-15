-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A6 (Tierras Rurales art. 63): a 21 km pero en área protegida NO es adjudicable.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : tierrasRuralesAdjudicableExtranjero 21 false true true (some true) = .determinado true := by decide +kernel
