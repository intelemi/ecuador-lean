-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C22

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas08

open LeyesEc.Ejecutable

def modelo_ley_sustitutiva_del_centro_de_reconversion_economica_del_azuay_c : ModeloNorma :=
  { slug := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 22
    totalUnidadesVigentes := 22
    articulosEjecutables := ["art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "disposicion-general-primera", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-15", "art-16", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-13", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-8:001", "art-8", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-10:001", "art-10", .plazo, "general", .dias, (some ⟨.ge, 5, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-11:001", "art-11", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-11:002", "art-11", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-12:001", "art-12", .plazo, "general", .dias, (some ⟨.gt, 3, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-14:002", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelosShard08 : List ModeloNorma := [
  modelo_ley_sustitutiva_del_centro_de_reconversion_economica_del_azuay_c
]

noncomputable def shard08FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_sustitutiva_del_centro_de_reconversion_economica_del_azuay_c LeyesEc.Corpus.«ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c»

theorem shard08_fiel_al_corpus :
    shard08FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas08
