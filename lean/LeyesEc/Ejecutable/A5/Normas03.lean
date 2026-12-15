-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C07
import LeyesEc.Corpus.C08
import LeyesEc.Corpus.C09
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas03

open LeyesEc.Ejecutable

def modelo_ley_de_creacion_del_canton_el_pan_en_la_provincia_del_azuay : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_el_pangui : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-el-pangui"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-el-pangui:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_el_tambo : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-el-tambo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_flavio_alfaro : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-flavio-alfaro"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_general_antonio_elizalde : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-general-antonio-elizalde"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_gonzalo_pizarro : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-gonzalo-pizarro"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-gonzalo-pizarro:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_guachapala : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-guachapala"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_huamboya : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-huamboya"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_isidro_ayora : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-isidro-ayora"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_jama : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-jama"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_la_concordia : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-la-concordia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-la-concordia:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_la_joya_de_los_sachas : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-la-joya-de-los-sachas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_la_mana_lcc_la_mana : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-la-mana-lcc-la-mana"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-la-mana-lcc-la-mana:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-la-mana-lcc-la-mana:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_las_naves : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-las-naves"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_logrono : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-logrono"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_lomas_de_sargentillo : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-lomas-de-sargentillo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_loreto : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-loreto"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_marcabeli : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-marcabeli"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-marcabeli:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-marcabeli:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_mocache : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-mocache"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_mocha : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-mocha"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-mocha:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-mocha:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_nabon : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-nabon"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_nangaritza : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-nangaritza"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_nobol : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-nobol"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_olmedo : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-olmedo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_olmedo_loja : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-olmedo-loja"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_ona : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-ona"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_pablo_sexto : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pablo-sexto"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_palanda : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-palanda"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-palanda:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_palestina : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-palestina"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_pallatanga : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pallatanga"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-pallatanga:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-pallatanga:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_pedernales : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pedernales"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_pedro_vicente_maldonado : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pedro-vicente-maldonado"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_pichincha : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pichincha"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-3", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-pichincha:art-3:001", "art-3", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-pichincha:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_pindal : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pindal"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_playas : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-playas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_pucara_lcc_pucara : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-pucara-lcc-pucara"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_puerto_lopez : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-puerto-lopez"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-puerto-lopez:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "juez", .dias, (some ⟨.ge, 90, 1⟩), none, false, true, "desde"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_puerto_quito : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-puerto-quito"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-puerto-quito:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_quinsaloma : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-quinsaloma"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_rioverde : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-rioverde"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_san_fernando : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-san-fernando"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-creacion-del-canton-san-fernando:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-san-fernando:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_san_juan_bosco : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-san-juan-bosco"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_san_miguel_de_los_bancos : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-san-miguel-de-los-bancos"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 10
    totalUnidadesVigentes := 10
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-5-innum-1", "art-5-innum-2", "art-5-innum-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-san-miguel-de-los-bancos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_san_pedro_de_huaca : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-san-pedro-de-huaca"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-2", "art-3", "art-4"]
    articulosEstructurales := ["art-1", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_san_vicente : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-san-vicente"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_santa_clara : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-santa-clara"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_santa_lucia_lcc_santa_lucia : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_sevilla_de_oro : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-sevilla-de-oro"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_shushufindi_central : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-shushufindi-central"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-shushufindi-central:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_sigchos : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-sigchos"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_simon_bolivar_lcc_simon_bolivar : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-simon-bolivar-lcc-simon-bolivar"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_suscal : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-suscal"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-suscal:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "juez", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_taisha : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-taisha"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_tisaleo : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-tisaleo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_tiwintza : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-tiwintza"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-tiwintza:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_valencia : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-valencia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_comite_de_desarrollo_integral_de_la_provincia : ModeloNorma :=
  { slug := "ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_division_territorial_de_la_republica : ModeloNorma :=
  { slug := "ley-de-division-territorial-de-la-republica"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-20", "art-21", "art-22", "art-23", "formula-de-expedicion"]
    articulosEstructurales := []
    reglas := []
  }

def modelo_ley_de_organizacion_y_regimen_de_las_comunas : ModeloNorma :=
  { slug := "ley-de-organizacion-y-regimen-de-las-comunas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 27
    totalUnidadesVigentes := 27
    articulosEjecutables := ["art-14", "art-17"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-15", "art-16", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-organizacion-y-regimen-de-las-comunas:art-14:001", "art-14", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-organizacion-y-regimen-de-las-comunas:art-17:001", "art-17", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-organizacion-y-regimen-de-las-comunas:art-17:002", "art-17", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩
    ]
  }

def modelo_ley_de_reconocimiento_a_los_heroes_y_heroinas_nacionales : ModeloNorma :=
  { slug := "ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-3", "disposicion-general-tercera", "disposicion-final-primera"]
    articulosL4 := ["art-1", "art-2", "art-5", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-unica", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"]
    reglas := [
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:art-3:001", "art-3", .umbral, "general", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:art-3:002", "art-3", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:art-3:003", "art-3", .umbral, "militar_policial", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:art-3:004", "art-3", .umbral, "militar_policial", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:disposicion-general-tercera:001", "disposicion-general-tercera", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:disposicion-final-primera:001", "disposicion-final-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales:disposicion-final-primera:002", "disposicion-final-primera", .umbral, "administracion", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_regimen_para_el_distrito_metropolitano_de_quito : ModeloNorma :=
  { slug := "ley-de-regimen-para-el-distrito-metropolitano-de-quito"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 35
    totalUnidadesVigentes := 35
    articulosEjecutables := ["art-12", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-13", "art-15", "art-16", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29"]
    articulosEstructurales := ["art-14", "art-17", "art-18", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-regimen-para-el-distrito-metropolitano-de-quito:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-para-el-distrito-metropolitano-de-quito:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-para-el-distrito-metropolitano-de-quito:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_especial_de_gratitud_y_reconocimiento_nacional_a_los_combatie : ModeloNorma :=
  { slug := "ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-3", "art-4", "art-6", "art-7", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-3:001", "art-3", .umbral, "trabajador", .otra, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-3:002", "art-3", .umbral, "trabajador", .otra, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-3:003", "art-3", .umbral, "trabajador", .otra, (some ⟨.ge, 200, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-6:001", "art-6", .umbral, "administracion", .otra, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:art-7:001", "art-7", .umbral, "trabajador", .otra, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_acompanamiento_y_reparacion_transformadora_e_integral_a_familiares_de_victimas_de_femicidio_y_otras_muertes_violentas_por_razones_de_genero : ModeloNorma :=
  { slug := "ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 43
    totalUnidadesVigentes := 43
    articulosEjecutables := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "persona_natural", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-decima-primera:002", "disposicion-transitoria-decima-primera", .plazo, "administracion", .dias, (some ⟨.ge, 20, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_desarrollo_fronterizo : ModeloNorma :=
  { slug := "ley-organica-de-desarrollo-fronterizo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 56
    totalUnidadesVigentes := 56
    articulosEjecutables := ["art-2", "art-6", "art-9", "art-33", "art-46", "art-48", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-47", "art-49"]
    articulosEstructurales := ["art-22", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-desarrollo-fronterizo:art-2:001", "art-2", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:art-6:001", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:art-48:001", "art-48", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-desarrollo-fronterizo:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_garantias_jurisdiccionales_y_control_constitucional : ModeloNorma :=
  { slug := "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 225
    totalUnidadesVigentes := 224
    articulosEjecutables := ["art-2", "art-3", "art-4", "art-8", "art-10", "art-11", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-21", "art-22", "art-24", "art-25", "art-26", "art-29", "art-31", "art-32", "art-35", "art-38", "art-43", "art-44", "art-46", "art-49", "art-50", "art-54", "art-55", "art-57", "art-60", "art-61", "art-62", "art-63", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-72", "art-76", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-97", "art-100", "art-101", "art-105", "art-106", "art-109", "art-110", "art-111", "art-112", "art-116", "art-117", "art-124", "art-131", "art-132", "art-134", "art-142", "art-143", "art-146", "art-148", "art-149", "art-150", "art-151", "art-152", "art-155", "art-160", "art-163", "art-164", "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-179", "art-180", "art-181", "art-182", "art-183", "art-185", "art-186", "art-190", "art-197", "disposicion-transitoria-undecima", "disposicion-transitoria-decimo-octava"]
    articulosL4 := ["art-1", "art-5", "art-6", "art-9", "art-12", "art-23", "art-27", "art-28", "art-30", "art-33", "art-34", "art-36", "art-37", "art-39", "art-40", "art-41", "art-42", "art-45", "art-47", "art-51", "art-52", "art-53", "art-56", "art-58", "art-59", "art-64", "art-71", "art-73", "art-74", "art-77", "art-78", "art-79", "art-95", "art-96", "art-98", "art-99", "art-102", "art-103", "art-104", "art-107", "art-108", "art-113", "art-114", "art-115", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-133", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-144", "art-145", "art-147", "art-153", "art-154", "art-156", "art-157", "art-158", "art-159", "art-161", "art-162", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-177", "art-178", "art-184", "art-187", "art-188", "art-189", "art-192", "art-194", "art-195", "art-196", "art-198", "art-199", "art-200", "art-201", "art-202"]
    articulosEstructurales := ["art-7", "art-48", "art-75", "art-191", "art-193", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta", "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-novena", "disposicion-reformatoria-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-4:001", "art-4", .obligacion, "juez", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-8:001", "art-8", .obligacion, "juez", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-10:001", "art-10", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-11:001", "art-11", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-13:001", "art-13", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-13:002", "art-13", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-15:001", "art-15", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-16:001", "art-16", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-18:001", "art-18", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-20:001", "art-20", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-21:001", "art-21", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-22:001", "art-22", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-24:001", "art-24", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-24:002", "art-24", .plazo, "juez", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-24:003", "art-24", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-25:001", "art-25", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-25:002", "art-25", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-25:003", "art-25", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 40, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-31:001", "art-31", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-35:001", "art-35", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-38:001", "art-38", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-43:001", "art-43", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-43:002", "art-43", .sancion, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-43:003", "art-43", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-44:001", "art-44", .sancion, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-44:002", "art-44", .sancion, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-46:001", "art-46", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-50:001", "art-50", .obligacion, "persona_natural", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-54:001", "art-54", .plazo, "general", .diasHabiles, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-57:001", "art-57", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-57:002", "art-57", .plazo, "juez", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-57:003", "art-57", .plazo, "general", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-57:004", "art-57", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-60:001", "art-60", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-61:001", "art-61", .obligacion, "general", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-62:001", "art-62", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-62:002", "art-62", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-63:001", "art-63", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-65:001", "art-65", .plazo, "juez", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-66:001", "art-66", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-67:001", "art-67", .plazo, "administracion", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-68:001", "art-68", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-69:001", "art-69", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-72:001", "art-72", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-80:001", "art-80", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-80:002", "art-80", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-81:001", "art-81", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-83:001", "art-83", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-84:001", "art-84", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-85:001", "art-85", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-86:001", "art-86", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-87:001", "art-87", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-87:002", "art-87", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-88:001", "art-88", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-89:001", "art-89", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-89:002", "art-89", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-90:001", "art-90", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-91:001", "art-91", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-92:001", "art-92", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-93:001", "art-93", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-93:002", "art-93", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-94:001", "art-94", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-94:002", "art-94", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-97:001", "art-97", .plazo, "general", .dias, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-97:002", "art-97", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-97:003", "art-97", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-97:004", "art-97", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-101:001", "art-101", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-105:001", "art-105", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-106:001", "art-106", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-109:001", "art-109", .plazo, "juez", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-110:001", "art-110", .plazo, "juez", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-110:002", "art-110", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-111:001", "art-111", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-111:002", "art-111", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-112:001", "art-112", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-116:001", "art-116", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-117:001", "art-117", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-124:001", "art-124", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-131:001", "art-131", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-131:002", "art-131", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-132:001", "art-132", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-134:001", "art-134", .plazo, "juez", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-142:001", "art-142", .plazo, "juez", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-143:001", "art-143", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-146:001", "art-146", .plazo, "juez", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-148:001", "art-148", .plazo, "juez", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-148:002", "art-148", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-148:003", "art-148", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-148:004", "art-148", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-149:001", "art-149", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-149:002", "art-149", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-150:001", "art-150", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-150:002", "art-150", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-150:003", "art-150", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-151:001", "art-151", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-152:001", "art-152", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-152:002", "art-152", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-155:001", "art-155", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-160:001", "art-160", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-163:001", "art-163", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-164:001", "art-164", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-164:002", "art-164", .plazo, "juez", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-171:001", "art-171", .plazo, "juez", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-171:002", "art-171", .plazo, "juez", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-172:001", "art-172", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-173:001", "art-173", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-174:001", "art-174", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-175:001", "art-175", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-176:001", "art-176", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-179:001", "art-179", .plazo, "juez", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-179:002", "art-179", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-179:003", "art-179", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-180:001", "art-180", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-180:002", "art-180", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-181:001", "art-181", .tasa, "general", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-181:002", "art-181", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-181:003", "art-181", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-182:001", "art-182", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-182:002", "art-182", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-183:001", "art-183", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-185:001", "art-185", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-186:001", "art-186", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-186:002", "art-186", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-186:003", "art-186", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-186:004", "art-186", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-186:005", "art-186", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-190:001", "art-190", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-197:001", "art-197", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:disposicion-transitoria-undecima:001", "disposicion-transitoria-undecima", .plazo, "juez", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:disposicion-transitoria-decimo-octava:001", "disposicion-transitoria-decimo-octava", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_hogares_de_proteccion_social : ModeloNorma :=
  { slug := "ley-organica-de-hogares-de-proteccion-social"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 63
    totalUnidadesVigentes := 63
    articulosEjecutables := ["art-8", "art-11", "art-13", "art-15", "art-17", "art-22", "art-24", "art-25", "art-26", "art-27", "art-30", "art-32", "art-40", "art-42", "art-50", "art-54", "art-55"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10", "art-12", "art-14", "art-16", "art-18", "art-19", "art-20", "art-21", "art-23", "art-28", "art-29", "art-31", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-41", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-51", "art-52", "art-53", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-8:001", "art-8", .plazo, "general", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-8:002", "art-8", .umbral, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-11:001", "art-11", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 6, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-13:001", "art-13", .umbral, "general", .anios, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-13:002", "art-13", .umbral, "general", .anios, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-15:001", "art-15", .plazo, "beneficiario", .anios, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-15:002", "art-15", .plazo, "beneficiario", .anios, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-17:001", "art-17", .umbral, "general", .anios, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-17:002", "art-17", .umbral, "general", .anios, (some ⟨.ge, 14, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-22:001", "art-22", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 6, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-24:001", "art-24", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-24:002", "art-24", .plazo, "general", .anios, (some ⟨.ge, 14, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-25:001", "art-25", .umbral, "general", .anios, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-26:001", "art-26", .umbral, "general", .anios, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-27:001", "art-27", .plazo, "general", .anios, (some ⟨.ge, 14, 1⟩), (some ⟨.le, 16, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-30:001", "art-30", .umbral, "general", .anios, (some ⟨.ge, 8, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-32:001", "art-32", .umbral, "general", .anios, (some ⟨.ge, 8, 1⟩), (some ⟨.le, 14, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-40:001", "art-40", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-42:001", "art-42", .plazo, "general", .anios, (some ⟨.ge, 6, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-50:001", "art-50", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-50:002", "art-50", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-50:003", "art-50", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-50:004", "art-50", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-54:001", "art-54", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-hogares-de-proteccion-social:art-55:001", "art-55", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩
    ]
  }

def modelosShard03 : List ModeloNorma := [
  modelo_ley_de_creacion_del_canton_el_pan_en_la_provincia_del_azuay,
  modelo_ley_de_creacion_del_canton_el_pangui,
  modelo_ley_de_creacion_del_canton_el_tambo,
  modelo_ley_de_creacion_del_canton_flavio_alfaro,
  modelo_ley_de_creacion_del_canton_general_antonio_elizalde,
  modelo_ley_de_creacion_del_canton_gonzalo_pizarro,
  modelo_ley_de_creacion_del_canton_guachapala,
  modelo_ley_de_creacion_del_canton_huamboya,
  modelo_ley_de_creacion_del_canton_isidro_ayora,
  modelo_ley_de_creacion_del_canton_jama,
  modelo_ley_de_creacion_del_canton_la_concordia,
  modelo_ley_de_creacion_del_canton_la_joya_de_los_sachas,
  modelo_ley_de_creacion_del_canton_la_mana_lcc_la_mana,
  modelo_ley_de_creacion_del_canton_las_naves,
  modelo_ley_de_creacion_del_canton_logrono,
  modelo_ley_de_creacion_del_canton_lomas_de_sargentillo,
  modelo_ley_de_creacion_del_canton_loreto,
  modelo_ley_de_creacion_del_canton_marcabeli,
  modelo_ley_de_creacion_del_canton_mocache,
  modelo_ley_de_creacion_del_canton_mocha,
  modelo_ley_de_creacion_del_canton_nabon,
  modelo_ley_de_creacion_del_canton_nangaritza,
  modelo_ley_de_creacion_del_canton_nobol,
  modelo_ley_de_creacion_del_canton_olmedo,
  modelo_ley_de_creacion_del_canton_olmedo_loja,
  modelo_ley_de_creacion_del_canton_ona,
  modelo_ley_de_creacion_del_canton_pablo_sexto,
  modelo_ley_de_creacion_del_canton_palanda,
  modelo_ley_de_creacion_del_canton_palestina,
  modelo_ley_de_creacion_del_canton_pallatanga,
  modelo_ley_de_creacion_del_canton_pedernales,
  modelo_ley_de_creacion_del_canton_pedro_vicente_maldonado,
  modelo_ley_de_creacion_del_canton_pichincha,
  modelo_ley_de_creacion_del_canton_pindal,
  modelo_ley_de_creacion_del_canton_playas,
  modelo_ley_de_creacion_del_canton_pucara_lcc_pucara,
  modelo_ley_de_creacion_del_canton_puerto_lopez,
  modelo_ley_de_creacion_del_canton_puerto_quito,
  modelo_ley_de_creacion_del_canton_quinsaloma,
  modelo_ley_de_creacion_del_canton_rioverde,
  modelo_ley_de_creacion_del_canton_san_fernando,
  modelo_ley_de_creacion_del_canton_san_juan_bosco,
  modelo_ley_de_creacion_del_canton_san_miguel_de_los_bancos,
  modelo_ley_de_creacion_del_canton_san_pedro_de_huaca,
  modelo_ley_de_creacion_del_canton_san_vicente,
  modelo_ley_de_creacion_del_canton_santa_clara,
  modelo_ley_de_creacion_del_canton_santa_lucia_lcc_santa_lucia,
  modelo_ley_de_creacion_del_canton_sevilla_de_oro,
  modelo_ley_de_creacion_del_canton_shushufindi_central,
  modelo_ley_de_creacion_del_canton_sigchos,
  modelo_ley_de_creacion_del_canton_simon_bolivar_lcc_simon_bolivar,
  modelo_ley_de_creacion_del_canton_suscal,
  modelo_ley_de_creacion_del_canton_taisha,
  modelo_ley_de_creacion_del_canton_tisaleo,
  modelo_ley_de_creacion_del_canton_tiwintza,
  modelo_ley_de_creacion_del_canton_valencia,
  modelo_ley_de_creacion_del_comite_de_desarrollo_integral_de_la_provincia,
  modelo_ley_de_division_territorial_de_la_republica,
  modelo_ley_de_organizacion_y_regimen_de_las_comunas,
  modelo_ley_de_reconocimiento_a_los_heroes_y_heroinas_nacionales,
  modelo_ley_de_regimen_para_el_distrito_metropolitano_de_quito,
  modelo_ley_especial_de_gratitud_y_reconocimiento_nacional_a_los_combatie,
  modelo_ley_organica_de_acompanamiento_y_reparacion_transformadora_e_integral_a_familiares_de_victimas_de_femicidio_y_otras_muertes_violentas_por_razones_de_genero,
  modelo_ley_organica_de_desarrollo_fronterizo,
  modelo_ley_organica_de_garantias_jurisdiccionales_y_control_constitucional,
  modelo_ley_organica_de_hogares_de_proteccion_social
]

noncomputable def shard03FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_el_pan_en_la_provincia_del_azuay LeyesEc.Corpus.«ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_el_pangui LeyesEc.Corpus.«ley-de-creacion-del-canton-el-pangui» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_el_tambo LeyesEc.Corpus.«ley-de-creacion-del-canton-el-tambo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_flavio_alfaro LeyesEc.Corpus.«ley-de-creacion-del-canton-flavio-alfaro» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_general_antonio_elizalde LeyesEc.Corpus.«ley-de-creacion-del-canton-general-antonio-elizalde» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_gonzalo_pizarro LeyesEc.Corpus.«ley-de-creacion-del-canton-gonzalo-pizarro» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_guachapala LeyesEc.Corpus.«ley-de-creacion-del-canton-guachapala» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_huamboya LeyesEc.Corpus.«ley-de-creacion-del-canton-huamboya» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_isidro_ayora LeyesEc.Corpus.«ley-de-creacion-del-canton-isidro-ayora» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_jama LeyesEc.Corpus.«ley-de-creacion-del-canton-jama» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_la_concordia LeyesEc.Corpus.«ley-de-creacion-del-canton-la-concordia» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_la_joya_de_los_sachas LeyesEc.Corpus.«ley-de-creacion-del-canton-la-joya-de-los-sachas» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_la_mana_lcc_la_mana LeyesEc.Corpus.«ley-de-creacion-del-canton-la-mana-lcc-la-mana» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_las_naves LeyesEc.Corpus.«ley-de-creacion-del-canton-las-naves» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_logrono LeyesEc.Corpus.«ley-de-creacion-del-canton-logrono» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_lomas_de_sargentillo LeyesEc.Corpus.«ley-de-creacion-del-canton-lomas-de-sargentillo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_loreto LeyesEc.Corpus.«ley-de-creacion-del-canton-loreto» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_marcabeli LeyesEc.Corpus.«ley-de-creacion-del-canton-marcabeli» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_mocache LeyesEc.Corpus.«ley-de-creacion-del-canton-mocache» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_mocha LeyesEc.Corpus.«ley-de-creacion-del-canton-mocha» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_nabon LeyesEc.Corpus.«ley-de-creacion-del-canton-nabon» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_nangaritza LeyesEc.Corpus.«ley-de-creacion-del-canton-nangaritza» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_nobol LeyesEc.Corpus.«ley-de-creacion-del-canton-nobol» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_olmedo LeyesEc.Corpus.«ley-de-creacion-del-canton-olmedo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_olmedo_loja LeyesEc.Corpus.«ley-de-creacion-del-canton-olmedo-loja» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_ona LeyesEc.Corpus.«ley-de-creacion-del-canton-ona» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pablo_sexto LeyesEc.Corpus.«ley-de-creacion-del-canton-pablo-sexto» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_palanda LeyesEc.Corpus.«ley-de-creacion-del-canton-palanda» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_palestina LeyesEc.Corpus.«ley-de-creacion-del-canton-palestina» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pallatanga LeyesEc.Corpus.«ley-de-creacion-del-canton-pallatanga» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pedernales LeyesEc.Corpus.«ley-de-creacion-del-canton-pedernales» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pedro_vicente_maldonado LeyesEc.Corpus.«ley-de-creacion-del-canton-pedro-vicente-maldonado» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pichincha LeyesEc.Corpus.«ley-de-creacion-del-canton-pichincha» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pindal LeyesEc.Corpus.«ley-de-creacion-del-canton-pindal» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_playas LeyesEc.Corpus.«ley-de-creacion-del-canton-playas» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_pucara_lcc_pucara LeyesEc.Corpus.«ley-de-creacion-del-canton-pucara-lcc-pucara» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_puerto_lopez LeyesEc.Corpus.«ley-de-creacion-del-canton-puerto-lopez» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_puerto_quito LeyesEc.Corpus.«ley-de-creacion-del-canton-puerto-quito» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_quinsaloma LeyesEc.Corpus.«ley-de-creacion-del-canton-quinsaloma» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_rioverde LeyesEc.Corpus.«ley-de-creacion-del-canton-rioverde» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_san_fernando LeyesEc.Corpus.«ley-de-creacion-del-canton-san-fernando» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_san_juan_bosco LeyesEc.Corpus.«ley-de-creacion-del-canton-san-juan-bosco» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_san_miguel_de_los_bancos LeyesEc.Corpus.«ley-de-creacion-del-canton-san-miguel-de-los-bancos» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_san_pedro_de_huaca LeyesEc.Corpus.«ley-de-creacion-del-canton-san-pedro-de-huaca» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_san_vicente LeyesEc.Corpus.«ley-de-creacion-del-canton-san-vicente» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_santa_clara LeyesEc.Corpus.«ley-de-creacion-del-canton-santa-clara» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_santa_lucia_lcc_santa_lucia LeyesEc.Corpus.«ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_sevilla_de_oro LeyesEc.Corpus.«ley-de-creacion-del-canton-sevilla-de-oro» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_shushufindi_central LeyesEc.Corpus.«ley-de-creacion-del-canton-shushufindi-central» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_sigchos LeyesEc.Corpus.«ley-de-creacion-del-canton-sigchos» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_simon_bolivar_lcc_simon_bolivar LeyesEc.Corpus.«ley-de-creacion-del-canton-simon-bolivar-lcc-simon-bolivar» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_suscal LeyesEc.Corpus.«ley-de-creacion-del-canton-suscal» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_taisha LeyesEc.Corpus.«ley-de-creacion-del-canton-taisha» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_tisaleo LeyesEc.Corpus.«ley-de-creacion-del-canton-tisaleo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_tiwintza LeyesEc.Corpus.«ley-de-creacion-del-canton-tiwintza» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_valencia LeyesEc.Corpus.«ley-de-creacion-del-canton-valencia» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_comite_de_desarrollo_integral_de_la_provincia LeyesEc.Corpus.«ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia» &&
  modeloFielAlCorpus modelo_ley_de_division_territorial_de_la_republica LeyesEc.Corpus.«ley-de-division-territorial-de-la-republica» &&
  modeloFielAlCorpus modelo_ley_de_organizacion_y_regimen_de_las_comunas LeyesEc.Corpus.«ley-de-organizacion-y-regimen-de-las-comunas» &&
  modeloFielAlCorpus modelo_ley_de_reconocimiento_a_los_heroes_y_heroinas_nacionales LeyesEc.Corpus.«ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales» &&
  modeloFielAlCorpus modelo_ley_de_regimen_para_el_distrito_metropolitano_de_quito LeyesEc.Corpus.«ley-de-regimen-para-el-distrito-metropolitano-de-quito» &&
  modeloFielAlCorpus modelo_ley_especial_de_gratitud_y_reconocimiento_nacional_a_los_combatie LeyesEc.Corpus.«ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» &&
  modeloFielAlCorpus modelo_ley_organica_de_acompanamiento_y_reparacion_transformadora_e_integral_a_familiares_de_victimas_de_femicidio_y_otras_muertes_violentas_por_razones_de_genero LeyesEc.Corpus.«ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero» &&
  modeloFielAlCorpus modelo_ley_organica_de_desarrollo_fronterizo LeyesEc.Corpus.«ley-organica-de-desarrollo-fronterizo» &&
  modeloFielAlCorpus modelo_ley_organica_de_garantias_jurisdiccionales_y_control_constitucional LeyesEc.Corpus.«ley-organica-de-garantias-jurisdiccionales-y-control-constitucional» &&
  modeloFielAlCorpus modelo_ley_organica_de_hogares_de_proteccion_social LeyesEc.Corpus.«ley-organica-de-hogares-de-proteccion-social»

theorem shard03_fiel_al_corpus :
    shard03FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas03
