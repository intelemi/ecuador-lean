-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en COIP art. 39 las contravenciones no son punibles en grado de tentativa.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : rangoTentativaSextosMesArt39COIP true 12 = .determinado (24, 48) := by decide +kernel
