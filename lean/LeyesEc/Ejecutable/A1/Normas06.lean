-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C22

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1.Normas06

open LeyesEc.Ejecutable

def modelo_ley_sustitutiva_a_la_ley_de_creacion_del_fondo_de_vialidad_para_l : ModeloNorma :=
  { slug := "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-1", "art-4", "disposicion-transitoria-unica"]
    articulosL4 := ["art-3", "art-5", "art-6"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:art-1:002", "art-1", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelosShard06 : List ModeloNorma := [
  modelo_ley_sustitutiva_a_la_ley_de_creacion_del_fondo_de_vialidad_para_l
]

noncomputable def shard06FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_sustitutiva_a_la_ley_de_creacion_del_fondo_de_vialidad_para_l LeyesEc.Corpus.«ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l»

theorem shard06_fiel_al_corpus :
    shard06FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Normas06
