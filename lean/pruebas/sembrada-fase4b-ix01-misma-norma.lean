-- Generado por scripts/generar_lean_fase4_cruces.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4

-- Condición aislada: una entrada con nA = nB (misma norma) debe ser rechazada por !(nA.slug == nB.slug).
theorem sembrada_negativa : (esContradiccionExpulsionFamiliar [{ id := "FAKE", frente := .f1CoipSectoriales, normaA := "codigo-organico-integral-penal", artA := "art-61", normaB := "codigo-organico-integral-penal", artB := "art-61" }] LeyesEc.Corpus.«codigo-organico-integral-penal» 65 "art-61" LeyesEc.Corpus.«codigo-organico-integral-penal» 65 "art-61" testigoIX01 24 0) = true := by
  decide +kernel
