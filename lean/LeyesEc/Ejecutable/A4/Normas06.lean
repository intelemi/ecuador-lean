-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A4.Normas06

open LeyesEc.Ejecutable

def modelo_ley_que_crea_el_instituto_de_criminologia : ModeloNorma :=
  { slug := "ley-que-crea-el-instituto-de-criminologia"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["art-2", "disposicion-final-unica"]
    reglas := []
  }

def modelosShard06 : List ModeloNorma := [
  modelo_ley_que_crea_el_instituto_de_criminologia
]

noncomputable def shard06FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_que_crea_el_instituto_de_criminologia LeyesEc.Corpus.«ley-que-crea-el-instituto-de-criminologia»

theorem shard06_fiel_al_corpus :
    shard06FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Normas06
