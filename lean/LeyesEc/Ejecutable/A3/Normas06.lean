-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A3.Normas06

open LeyesEc.Ejecutable

def modelo_ley_para_la_construccion_y_mantenimiento_de_obras_publicas : ModeloNorma :=
  { slug := "ley-para-la-construccion-y-mantenimiento-de-obras-publicas"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 16
    articulosEjecutables := ["art-2", "art-6", "art-11", "art-14"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-construccion-y-mantenimiento-de-obras-publicas:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-construccion-y-mantenimiento-de-obras-publicas:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-construccion-y-mantenimiento-de-obras-publicas:art-11:001", "art-11", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-la-construccion-y-mantenimiento-de-obras-publicas:art-14:001", "art-14", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard06 : List ModeloNorma := [
  modelo_ley_para_la_construccion_y_mantenimiento_de_obras_publicas
]

noncomputable def shard06FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_para_la_construccion_y_mantenimiento_de_obras_publicas LeyesEc.Corpus.«ley-para-la-construccion-y-mantenimiento-de-obras-publicas»

theorem shard06_fiel_al_corpus :
    shard06FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A3.Normas06
