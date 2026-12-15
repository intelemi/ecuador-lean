-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6.Base6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6
open LeyesEc LeyesEc.Corpus

/-- Catálogo completo de los 8 nuevos identificadores certificados en Fase 6B (`PR6_01`–`MN6_03`). -/
def idsNuevos6B : List String := [
  "PR6_01",
  "PR6_02",
  "DF6_01",
  "DF6_02",
  "CM6_01",
  "MN6_01",
  "MN6_02",
  "MN6_03"
]

/-- Claves primarias canónicas `(norma:articulo_id)` de los 8 hallazgos certificados en Fase 6B. -/
def clavesNuevas6B : List String := [
  "ley-organica-de-educacion-intercultural:art-175",
  "ley-organica-del-servicio-publico:art-91",
  "ley-de-companias:disposicion-general-decima-primera",
  "ley-organica-de-salud-mental:art-49",
  "ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion:art-34",
  "ley-de-inquilinato:art-11",
  "ley-de-camaras-de-comercio:art-23",
  "ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-8"
]

/-- Catálogo de los 19 descartes auditados y documentados en Fase 6B (`D6B_01`–`D6B_19`). -/
def idsDescartes6B : List String := [
  "D6B_01",
  "D6B_02",
  "D6B_03",
  "D6B_04",
  "D6B_05",
  "D6B_06",
  "D6B_07",
  "D6B_08",
  "D6B_09",
  "D6B_10",
  "D6B_11",
  "D6B_12",
  "D6B_13",
  "D6B_14",
  "D6B_15",
  "D6B_16",
  "D6B_17",
  "D6B_18",
  "D6B_19"
]

theorem f6b_PR6_01_certificado :
    esConflictoPlazoPostCOA6B «ley-organica-de-educacion-intercultural» 176 "art-175" «codigo-organico-administrativo» 41 "art-42" «codigo-organico-administrativo» 223 "art-224" «codigo-organico-administrativo» 157 "art-158" 2024 2017 30 10 true true true = true := by
  decide +kernel

theorem f6b_PR6_02_certificado :
    esConflictoDiesAQuo6B «ley-organica-del-servicio-publico» 126 "art-91" «ley-organica-del-servicio-publico» 125 "art-90" «ley-organica-del-servicio-publico» 127 "art-92" «codigo-organico-general-de-procesos» 309 "art-306" 90 90 90 90 1 91 true = true := by
  decide +kernel

theorem f6b_DF6_01_certificado :
    esConflictoUnidadSMV6B «ley-de-companias» 715 "disposicion-general-decima-primera" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" «codigo-del-trabajo» 149 "art-133" 400 400 46000 true true true true = true := by
  decide +kernel

theorem f6b_DF6_02_certificado :
    esConflictoHabilitacionPrescripcion6B «ley-organica-de-salud-mental» 51 "art-49" «ley-organica-de-salud-mental» 46 "art-45" «ley-organica-de-salud-mental» 73 "art-71" «ley-organica-de-salud» 172 "art-168" true true true true true = true := by
  decide +kernel

theorem f6b_CM6_01_certificado :
    esConflictoCompetencia6B [(«ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 33, "art-34"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 62, "art-63"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 229, "art-229")] [(«ley-organica-de-transparencia-social», 3, "art-4"), («ley-organica-de-transparencia-social», 5, "art-6"), («ley-organica-de-transparencia-social», 25, "disposicion-general-octava"), («ley-organica-de-transparencia-social», 26, "disposicion-general-novena"), («ley-organica-de-transparencia-social», 37, "disposicion-reformatoria-primera"), («ley-organica-de-transparencia-social», 38, "disposicion-reformatoria-segunda")] true true true true = true := by
  decide +kernel

theorem f6b_MN6_01_certificado :
    esTechoSucresSubcentavo6B «ley-de-inquilinato» 10 "art-11" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 5 25000 true = true := by
  decide +kernel

theorem f6b_MN6_02_certificado :
    esTechoSucresSubcentavo6B «ley-de-camaras-de-comercio» 22 "art-23" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 30 25000 true = true := by
  decide +kernel

theorem f6b_MN6_03_certificado :
    esEscalafonBajoSBU6B [(«ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador», 13, "art-14"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador», 10, "art-11"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador», 7, "art-8"), («ley-de-escalafon-y-sueldos-del-periodista-profesional», 6, "art-7")] [(«constitucion-de-la-republica-del-ecuador», 327, "art-328"), («codigo-del-trabajo», 94, "art-81"), («codigo-del-trabajo», 133, "art-117"), («codigo-del-trabajo», 149, "art-133"), («codigo-organico-monetario-y-financiero», 581, "disposicion-general-tercera")] 12 400 46000 true true true = true := by
  decide +kernel

theorem f6b_ids_nuevos_8_longitud : idsNuevos6B.length = 8 := by
  decide +kernel

theorem f6b_ids_nuevos_8_unicos : todosUnicosStr6 idsNuevos6B = true := by
  decide +kernel

theorem f6b_claves_nuevas_8_unicas :
    clavesNuevas6B.length = idsNuevos6B.length ∧ todosUnicosStr6 clavesNuevas6B = true := by
  decide +kernel

theorem f6b_sin_solape_ids_170 : sinSolapeStr6 idsNuevos6B idsHistoricos170 = true := by
  decide +kernel

theorem f6b_desglose_frentes_2_2_1_3 :
    (idsNuevos6B.filter (fun s => s.startsWith "PR6_")).length = 2 ∧
    (idsNuevos6B.filter (fun s => s.startsWith "DF6_")).length = 2 ∧
    (idsNuevos6B.filter (fun s => s.startsWith "CM6_")).length = 1 ∧
    (idsNuevos6B.filter (fun s => s.startsWith "MN6_")).length = 3 := by
  decide +kernel

theorem f6b_total_acumulado_178 : totalErroresPrevios170 + idsNuevos6B.length = 178 := by
  decide +kernel

theorem f6b_descartes_19_unicos :
    idsDescartes6B.length = 19 ∧ todosUnicosStr6 idsDescartes6B = true := by
  decide +kernel

end LeyesEc.Fase6
