-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A2 (Carrera Sanitaria art. 17): 4 h/d y 20 h/sem NO es jornada ordinaria válida.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : carreraSanitariaJornadaValida false 4 5 20 30 0 = .determinado true := by decide +kernel
