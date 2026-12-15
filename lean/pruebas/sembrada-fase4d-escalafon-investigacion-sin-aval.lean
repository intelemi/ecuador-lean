-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A2 (Escalafón Ing. Civiles art. 8): sin aval universitario/SENACYT NO hay +50 %.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : escalafonIngCivilesConInvestigacion 1000 true (some false) = .determinado { num := 3000, den := 2 } := by decide +kernel
