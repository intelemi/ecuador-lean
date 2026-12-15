-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos: 37c21249a0f6). No editar a mano.

import LeyesEc.Fase6.Base6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C18

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6
open LeyesEc LeyesEc.Corpus

/-- Catálogo completo de los 9 nuevos identificadores certificados en Fase 6C (`UV6_01`–`RR6_04`). -/
def idsNuevos6C : List String := [
  "UV6_01",
  "UV6_02",
  "UV6_03",
  "DR6_01",
  "DR6_02",
  "RR6_01",
  "RR6_02",
  "RR6_03",
  "RR6_04"
]

/-- Claves primarias canónicas `(reglamento:articulo_id)` de los 9 hallazgos certificados en Fase 6C. -/
def clavesNuevas6C : List String := [
  "reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica:art-329",
  "reglamento-a-la-ley-organica-de-la-defensoria-publica:art-58",
  "reglamento-general-a-la-ley-organica-de-comunicacion:art-56",
  "reglamento-general-a-la-ley-organica-del-servicio-publico:art-90",
  "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-242",
  "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-173",
  "reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas:art-179",
  "reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado:art-67",
  "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-39"
]

/-- Catálogo de los 18 descartes auditados y documentados en Fase 6C (`D6C_01`–`D6C_18`). -/
def idsDescartes6C : List String := [
  "D6C_01",
  "D6C_02",
  "D6C_03",
  "D6C_04",
  "D6C_05",
  "D6C_06",
  "D6C_07",
  "D6C_08",
  "D6C_09",
  "D6C_10",
  "D6C_11",
  "D6C_12",
  "D6C_13",
  "D6C_14",
  "D6C_15",
  "D6C_16",
  "D6C_17",
  "D6C_18"
]

theorem f6c_UV6_01_certificado :
    esUltraViresDispensaClausulas6C «ley-organica-del-sistema-nacional-de-contratacion-publica» 82 "art-82" «ley-organica-del-sistema-nacional-de-contratacion-publica» 38 "art-38" «constitucion-de-la-republica-del-ecuador» 424 "art-425" «constitucion-de-la-republica-del-ecuador» 146 "art-147" 3 6 true true true true true = true := by
  decide +kernel

theorem f6c_UV6_02_certificado :
    esUltraViresSancionTerminoPlazo6C [(«ley-organica-de-la-defensoria-publica», 24, "art-25"), («ley-organica-de-la-defensoria-publica», 25, "art-26"), («ley-organica-de-la-defensoria-publica», 26, "art-27"), («constitucion-de-la-republica-del-ecuador», 75, "art-76"), («constitucion-de-la-republica-del-ecuador», 131, "art-132")] 30 15 30 true true true = true := by
  decide +kernel

theorem f6c_UV6_03_certificado :
    esUltraViresPermisionProhibido6C «ley-organica-de-comunicacion» 110 "art-94" 5 true true = true := by
  decide +kernel

theorem f6c_DR6_01_certificado :
    esDesfaseOrganoSancionador6C «ley-organica-del-servicio-publico» 50 "art-44" 1 2 true true true = true := by
  decide +kernel

theorem f6c_DR6_02_certificado :
    esDesfaseTarifaConRemDerogadas6C «ley-de-regimen-tributario-interno» 181 "art-90" «ley-de-regimen-tributario-interno» 74 "art-37" «ley-de-regimen-tributario-interno» 184 "art-93" «ley-de-regimen-tributario-interno» 185 "art-94" 250 444 true true true true = true := by
  decide +kernel

theorem f6c_RR6_01_certificado :
    esRemisionReglamentariaDerogada6C «ley-de-regimen-tributario-interno» 18 "art-9-1" true true = true := by
  decide +kernel

theorem f6c_RR6_02_certificado :
    esRemisionReglamentariaLeyDerogada6C «codigo-organico-monetario-y-financiero» 647 "disposicion-derogatoria-unica" true true true true = true := by
  decide +kernel

theorem f6c_RR6_03_certificado :
    esRemisionPenalDesplazada6C «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" «codigo-organico-integral-penal» 857 "disposicion-reformatoria-primera" «codigo-organico-integral-penal» 255 "art-234" true true true true true = true := by
  decide +kernel

theorem f6c_RR6_04_certificado :
    esRemisionReglamentariaLeyDerogada6C «codigo-organico-administrativo» 370 "disposicion-derogatoria-segunda" true true true true = true := by
  decide +kernel

theorem f6c_ids_nuevos_9_longitud : idsNuevos6C.length = 9 := by
  decide +kernel

theorem f6c_ids_nuevos_9_unicos : todosUnicosStr6 idsNuevos6C = true := by
  decide +kernel

theorem f6c_claves_nuevas_9_unicas :
    clavesNuevas6C.length = idsNuevos6C.length ∧ todosUnicosStr6 clavesNuevas6C = true := by
  decide +kernel

theorem f6c_sin_solape_ids_178 : sinSolapeStr6 idsNuevos6C idsHistoricos178 = true := by
  decide +kernel

theorem f6c_desglose_frentes_3_2_4 :
    (idsNuevos6C.filter (fun s => s.startsWith "UV6_")).length = 3 ∧
    (idsNuevos6C.filter (fun s => s.startsWith "DR6_")).length = 2 ∧
    (idsNuevos6C.filter (fun s => s.startsWith "RR6_")).length = 4 := by
  decide +kernel

theorem f6c_total_acumulado_187 : totalErroresPrevios178 + idsNuevos6C.length = 187 := by
  decide +kernel

theorem f6c_descartes_18_unicos :
    idsDescartes6C.length = 18 ∧ todosUnicosStr6 idsDescartes6C = true := by
  decide +kernel

end LeyesEc.Fase6
