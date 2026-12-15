-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6.Base6
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6
open LeyesEc LeyesEc.Corpus

/-- Catálogo completo de los 14 nuevos identificadores certificados en Fase 6A (`DS01`–`DS10`, `CC6_01`–`CC6_04`). -/
def idsNuevos6A : List String := [
  "DS01",
  "DS02",
  "DS03",
  "DS04",
  "DS05",
  "DS06",
  "DS07",
  "DS08",
  "DS09",
  "DS10",
  "CC6_01",
  "CC6_02",
  "CC6_03",
  "CC6_04"
]

/-- Claves primarias canónicas `(norma:articulo_id)` de los 14 hallazgos certificados en Fase 6A. -/
def clavesNuevas6A : List String := [
  "codigo-tributario:art-56-7",
  "ley-de-companias:art-445",
  "ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta",
  "ley-de-los-corredores-de-bienes-raices:art-3",
  "ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-33",
  "codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-148",
  "ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-64",
  "ley-organica-del-servicio-exterior:art-169",
  "ley-para-la-concesion-de-la-loteria-del-futbol:art-12",
  "ley-de-hidrocarburos:art-12-a",
  "ley-organica-de-simplificacion-y-progresividad-tributaria:art-58",
  "ley-organica-de-simplificacion-y-progresividad-tributaria:art-59",
  "ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-reformatoria-segunda",
  "ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-3"
]

/-- Catálogo de los 19 descartes auditados y documentados en Fase 6A (`D6A_01`–`D6A_19`). -/
def idsDescartes6A : List String := [
  "D6A_01",
  "D6A_02",
  "D6A_03",
  "D6A_04",
  "D6A_05",
  "D6A_06",
  "D6A_07",
  "D6A_08",
  "D6A_09",
  "D6A_10",
  "D6A_11",
  "D6A_12",
  "D6A_13",
  "D6A_14",
  "D6A_15",
  "D6A_16",
  "D6A_17",
  "D6A_18",
  "D6A_19"
]

theorem f6a_DS01_certificado :
    esDerivaSemanticaConRef6 «codigo-tributario» 73 "art-56-7" «codigo-tributario» 72 "art-56-6" «codigo-tributario» 68 "art-56-2" .vigente true false true true = true := by
  decide +kernel

theorem f6a_DS02_certificado :
    esDerivaSemanticaConRef6 «ley-de-companias» 689 "art-445" «ley-de-companias» 559 "art-369" «ley-de-companias» 567 "art-377" .vigente true false true true = true := by
  decide +kernel

theorem f6a_DS03_certificado :
    esDerivaSemantica6 «ley-organica-de-comunicacion» 155 "disposicion-transitoria-decima-cuarta" «ley-organica-de-comunicacion» 121 "art-105" true false true = true := by
  decide +kernel

theorem f6a_DS04_certificado :
    esDerivaSemantica6 «ley-de-los-corredores-de-bienes-raices» 2 "art-3" «codigo-de-comercio» 76 "art-77" true false true = true := by
  decide +kernel

theorem f6a_DS05_certificado :
    esDerivaSemantica6 «ley-de-empresas-unipersonales-de-responsabilidad-limitada» 32 "art-33" «codigo-de-comercio» 32 "art-33" true false true = true := by
  decide +kernel

theorem f6a_DS06_certificado :
    esDerivaSemantica6 «codigo-organico-monetario-y-financiero» 884 "libro-ii-ley-de-mercado-de-valores-codif--art-148" «codigo-de-comercio» 206 "art-204" true false true = true := by
  decide +kernel

theorem f6a_DS07_certificado :
    esDerivaSemanticaConRef6 «ley-de-empresas-unipersonales-de-responsabilidad-limitada» 63 "art-64" «ley-de-companias» 587 "art-393" «ley-de-companias» 569 "art-380" .vigente true false true true = true := by
  decide +kernel

theorem f6a_DS08_certificado :
    esDerivaSemanticaConRef6 «ley-organica-del-servicio-exterior» 169 "art-169" «ley-organica-del-servicio-publico» 55 "art-49" «ley-organica-del-servicio-publico» 54 "art-48" .modulado true false true true = true := by
  decide +kernel

theorem f6a_DS09_certificado :
    esDerivaSemantica6 «ley-para-la-concesion-de-la-loteria-del-futbol» 11 "art-12" «ley-de-regimen-tributario-interno» 205 "art-100" true false true = true := by
  decide +kernel

theorem f6a_DS10_certificado :
    esDerivaSemantica6 «ley-de-hidrocarburos» 14 "art-12-a" «constitucion-de-la-republica-del-ecuador» 45 "art-46" true false true = true := by
  decide +kernel

theorem f6a_CC6_01_certificado :
    esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 57 "art-58" «ley-organica-de-las-personas-adultas-mayores» 106 "disposicion-derogatoria-novena" «ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud» 46 "art-47" true true false = true := by
  decide +kernel

theorem f6a_CC6_02_certificado :
    esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 58 "art-59" «ley-organica-de-las-personas-adultas-mayores» 107 "disposicion-derogatoria-decima" «ley-organica-para-el-equilibrio-de-las-finanzas-publicas» 4 "art-5" true true false = true := by
  decide +kernel

theorem f6a_CC6_03_certificado :
    esReboteCCReformaPostExpulsion6 «ley-de-fortalecimiento-y-sostenibilidad-crediticia» 4 "disposicion-reformatoria-segunda" «ley-de-seguridad-social» 30 "art-28-1" 20251001 20250320 true true true = true := by
  decide +kernel

theorem f6a_CC6_04_certificado :
    esReboteCCParcialSobreIntegra6 «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» 2 "art-3" «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» 3 "art-4" true true false = true := by
  decide +kernel

theorem f6a_ids_nuevos_14_longitud : idsNuevos6A.length = 14 := by
  decide +kernel

theorem f6a_ids_nuevos_14_unicos : todosUnicosStr6 idsNuevos6A = true := by
  decide +kernel

theorem f6a_claves_nuevas_14_unicas :
    clavesNuevas6A.length = idsNuevos6A.length ∧ todosUnicosStr6 clavesNuevas6A = true := by
  decide +kernel

theorem f6a_sin_solape_ids_156 : sinSolapeStr6 idsNuevos6A idsHistoricos156 = true := by
  decide +kernel

theorem f6a_desglose_frentes_10_y_4 :
    (idsNuevos6A.filter (fun s => s.startsWith "DS")).length = 10 ∧
    (idsNuevos6A.filter (fun s => s.startsWith "CC6_")).length = 4 := by
  decide +kernel

theorem f6a_total_acumulado_170 : totalErroresPrevios156 + idsNuevos6A.length = 170 := by
  decide +kernel

theorem f6a_descartes_19_unicos :
    idsDescartes6A.length = 19 ∧ todosUnicosStr6 idsDescartes6A = true := by
  decide +kernel

end LeyesEc.Fase6
