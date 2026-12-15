-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
import LeyesEc.Corpus.Indice
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C07
import LeyesEc.Corpus.C08
import LeyesEc.Corpus.C09
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21
import LeyesEc.Corpus.C22

namespace LeyesEc.Corpus
open LeyesEc

noncomputable def estadosGlobalCorpus : DistEstados :=
  sumarDistEstados [estadosC00, estadosC01, estadosC02, estadosC03, estadosC04, estadosC05, estadosC06, estadosC07, estadosC08, estadosC09, estadosC10, estadosC11, estadosC12, estadosC13, estadosC14, estadosC15, estadosC16, estadosC17, estadosC18, estadosC19, estadosC20, estadosC21, estadosC22]

theorem corpus_distribucion_estados : estadosGlobalCorpus = { vigente := 30009, derogado := 1110, inconstitucional := 165, modulado := 96 } := by
  decide +kernel

end LeyesEc.Corpus
