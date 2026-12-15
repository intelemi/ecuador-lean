-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Descarte D4D_16: a las 24 h exactas SÍ se cumplen ambos artículos (55 y 56), NO falla.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : violenciaMujeresCumpleAmbosPlazos 24 = .determinado false := by decide +kernel
