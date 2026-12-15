-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en COOTAD art. 322 una ordenanza con 0 votos favorables NO puede entrar en vigor por silencio de 8 días.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : ordenanzaVigenteArt322COOTAD 10 0 2 .silencioMasDe8Dias = true := by decide +kernel
