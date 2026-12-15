-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C21
import LeyesEc.Corpus.C22

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A2.Normas05

open LeyesEc.Ejecutable

def modelo_ley_que_crea_una_compensacion_para_los_educadores_nocturnos_que_s : ModeloNorma :=
  { slug := "ley-que-crea-una-compensacion-para-los-educadores-nocturnos-que-s"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2"]
    articulosEstructurales := ["art-3"]
    reglas := [
      ⟨"ley-que-crea-una-compensacion-para-los-educadores-nocturnos-que-s:art-1:001", "art-1", .plazo, "administracion", .anios, (some ⟨.gt, 20, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-que-crea-una-compensacion-para-los-educadores-nocturnos-que-s:art-1:002", "art-1", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_que_fija_bonificacion_para_los_educadores_comunitarios : ModeloNorma :=
  { slug := "ley-que-fija-bonificacion-para-los-educadores-comunitarios"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-1-innum-1"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-que-fija-bonificacion-para-los-educadores-comunitarios:art-1:001", "art-1", .umbral, "trabajador", .otra, (some ⟨.ge, 6, 1⟩), none, false, false, "no inferior"⟩
    ]
  }

def modelo_ley_sustitutiva_a_la_ley_de_ejercicio_profesional_de_los_economis : ModeloNorma :=
  { slug := "ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-6", "art-10", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-7", "art-8", "art-9", "art-11"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis:art-10:001", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_que_crea_una_compensacion_para_los_educadores_nocturnos_que_s,
  modelo_ley_que_fija_bonificacion_para_los_educadores_comunitarios,
  modelo_ley_sustitutiva_a_la_ley_de_ejercicio_profesional_de_los_economis
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_que_crea_una_compensacion_para_los_educadores_nocturnos_que_s LeyesEc.Corpus.«ley-que-crea-una-compensacion-para-los-educadores-nocturnos-que-s» &&
  modeloFielAlCorpus modelo_ley_que_fija_bonificacion_para_los_educadores_comunitarios LeyesEc.Corpus.«ley-que-fija-bonificacion-para-los-educadores-comunitarios» &&
  modeloFielAlCorpus modelo_ley_sustitutiva_a_la_ley_de_ejercicio_profesional_de_los_economis LeyesEc.Corpus.«ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A2.Normas05
