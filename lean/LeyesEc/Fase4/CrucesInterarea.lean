-- Generado por scripts/generar_lean_fase4_cruces.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.


import LeyesEc.Fase4.CrucesBase
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C16

namespace LeyesEc.Fase4
open LeyesEc

/-- Catálogo único estructurado de hallazgos certificados en Fase 4B (`IX01`–`IX02`). -/
def catalogoFase4B : List RegistroIX := [
  { id := "IX01", frente := .f1CoipSectoriales, normaA := "codigo-organico-integral-penal", artA := "art-61", normaB := "ley-organica-de-movilidad-humana", artB := "art-147" },
  { id := "IX02", frente := .f2CogepCoaEspeciales, normaA := "codigo-organico-administrativo", artA := "art-219", normaB := "ley-organica-de-las-personas-con-discapacidad", artB := "art-138" }
]

/-- Identificadores derivados directamente desde `catalogoFase4B`. -/
def todosIdsFase4B : List String := catalogoFase4B.map RegistroIX.id

/-- Pares inter-ley derivados directamente desde `catalogoFase4B`. -/
def paresInterleyFase4B : List (String × String × String × String) := catalogoFase4B.map RegistroIX.par

/-- Claves textuales únicas derivadas directamente desde `catalogoFase4B`. -/
def clavesUnicasFase4B : List String := catalogoFase4B.map RegistroIX.clave

/-- Resumen certificado derivado directamente desde `catalogoFase4B` y los 120 previos. -/
def resumenFase4B : ResumenFase4B := construirResumenFase4B catalogoFase4B

/-- Los 120 identificadores históricos certificados (Bloques 1–3F + Fase 4A). -/
def idsPrevios120 : List String := ["CC01", "CD01", "CD02", "CI01", "CI02", "CI03", "CI04", "CQ01", "CQ02", "CQ03", "CQ04", "CR01", "CR02", "CR03", "CR04", "CR05", "D01", "D02", "DD01", "DD02", "DD03", "DD04", "DD05", "DD06", "DD07", "DD08", "DD09", "DD10", "DD11", "DD12", "DD13", "DD14", "DD15", "DD16", "DD17", "DD18", "DD19", "DD20", "DD21", "DD22", "DD23", "DD24", "DD25", "DD26", "DD27", "DD28", "DD29", "DD30", "DD31", "DD32", "DD33", "DI01", "EA01", "EA02", "EA03", "EA04", "EA05", "EA06", "EA07", "EA08", "EA09", "EA10", "EA11", "EA12", "EA13", "EA14", "EA15", "EA16", "EA17", "ET01", "ET02", "ET03", "ET04", "ET05", "ET06", "ET07", "LC01", "R01", "R02", "R03", "R04", "R05", "R06", "R07", "R08", "R09", "R10", "R11", "R12", "R13", "R14", "R15", "R16", "RC01", "RC02", "RC03", "RM01", "RM02", "RM03", "RM04", "RM05", "RM06", "RM07", "RM08", "RM09", "RM10", "RM11", "RM12", "RM13", "RM14", "RM15", "RM16", "RM17", "RM18", "RM19", "RM20", "RM21", "RM22", "RM23", "T06"]

/-- Inventario completo de los 67 pares inter-ley presentes en los 120 hallazgos previos (incluyendo DD03/DD22/DD23/DD31/DD32). -/
def paresPreviosInterley120 : List (String × String × String × String) := [
  ("codigo-civil", "art-2398", "ley-de-companias", "art-450"),
  ("codigo-civil", "art-314", "codigo-de-la-ninez-y-adolescencia", "art-157"),
  ("codigo-civil", "art-316", "codigo-de-la-ninez-y-adolescencia", "art-159"),
  ("codigo-civil", "art-33", "codigo-organico-general-de-procesos", "art-245"),
  ("codigo-civil", "art-33", "codigo-organico-general-de-procesos", "art-246"),
  ("codigo-civil", "art-33", "codigo-organico-general-de-procesos", "art-248"),
  ("codigo-civil", "art-33", "codigo-organico-general-de-procesos", "art-73"),
  ("codigo-civil", "art-33", "codigo-organico-general-de-procesos", "art-78"),
  ("codigo-civil", "art-33", "ley-del-sistema-ecuatoriano-de-la-calidad", "art-53-3"),
  ("codigo-civil", "art-33", "ley-del-sistema-ecuatoriano-de-la-calidad", "art-56"),
  ("codigo-civil", "art-33", "ley-del-sistema-ecuatoriano-de-la-calidad", "art-56-3"),
  ("codigo-civil", "art-37", "ley-organica-del-servicio-publico", "art-43-innum-1"),
  ("codigo-civil", "art-37", "ley-organica-del-servicio-publico", "disposicion-general-decima-primera"),
  ("codigo-civil", "art-38", "ley-organica-del-servicio-publico", "art-43-innum-1"),
  ("codigo-civil", "art-38", "ley-organica-del-servicio-publico", "disposicion-general-decima-primera"),
  ("codigo-de-comercio", "art-3", "ley-de-camaras-de-comercio", "art-8"),
  ("codigo-de-comercio", "art-726", "codigo-organico-monetario-y-financiero", "libro-iii-ley-general-de-seguros-codific--art-42"),
  ("codigo-del-trabajo", "art-568", "ley-organica-de-empresas-publicas", "art-29"),
  ("codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-508", "ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-27"),
  ("codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "disposicion-transitoria-tercera", "constitucion-de-la-republica-del-ecuador", "disposicion-transitoria-primera"),
  ("codigo-organico-monetario-y-financiero", "art-13-2", "ley-organica-de-la-funcion-legislativa", "art-95-2"),
  ("codigo-organico-monetario-y-financiero", "art-47-3", "ley-organica-de-la-funcion-legislativa", "art-95-2"),
  ("codigo-tributario", "art-103", "ley-de-regimen-tributario-interno", "art-111"),
  ("constitucion-de-la-republica-del-ecuador", "art-138", "ley-organica-de-la-funcion-legislativa", "art-64"),
  ("constitucion-de-la-republica-del-ecuador", "art-138", "ley-organica-de-la-funcion-legislativa", "art-8"),
  ("constitucion-de-la-republica-del-ecuador", "art-230", "ley-organica-del-servicio-publico", "art-12"),
  ("constitucion-de-la-republica-del-ecuador", "art-66", "ley-de-ejercicio-profesional-de-los-choferes-profesionales", "art-2"),
  ("constitucion-de-la-republica-del-ecuador", "art-76", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-207"),
  ("constitucion-de-la-republica-del-ecuador", "art-76", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-278"),
  ("constitucion-de-la-republica-del-ecuador", "art-76", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-279"),
  ("constitucion-de-la-republica-del-ecuador", "art-76", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-330"),
  ("ley-de-regimen-tributario-interno", "art-106", "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento", "disposicion-general-primera"),
  ("ley-de-regimen-tributario-interno", "art-9-3", "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones", "disposicion-general-decima"),
  ("ley-de-regimen-tributario-interno", "art-9-3", "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento", "disposicion-general-sexta"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-24", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-21"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-24", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-30"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-24", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-37"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-24", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-38"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-24", "ley-de-seguridad-social-de-las-fuerzas-armadas", "disposicion-transitoria-decima-cuarta"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-32", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-21"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-32", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-30"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-32", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-37"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-32", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-38"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-32", "ley-de-seguridad-social-de-las-fuerzas-armadas", "disposicion-transitoria-decima-cuarta"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-38", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-21"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-38", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-30"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-38", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-37"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-38", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-38"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-38", "ley-de-seguridad-social-de-las-fuerzas-armadas", "disposicion-transitoria-decima-cuarta"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-39", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-21"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-39", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-30"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-39", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-37"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-39", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-38"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "art-39", "ley-de-seguridad-social-de-las-fuerzas-armadas", "disposicion-transitoria-decima-cuarta"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "disposicion-transitoria-decima-sexta", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-21"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "disposicion-transitoria-decima-sexta", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-30"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "disposicion-transitoria-decima-sexta", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-37"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "disposicion-transitoria-decima-sexta", "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-38"),
  ("ley-de-seguridad-social-de-la-policia-nacional", "disposicion-transitoria-decima-sexta", "ley-de-seguridad-social-de-las-fuerzas-armadas", "disposicion-transitoria-decima-cuarta"),
  ("ley-organica-del-derecho-al-cuidado-humano", "art-14", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "art-2", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "art-21", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "disposicion-derogatoria-unica", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "disposicion-general-decima", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "disposicion-general-novena", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-derecho-al-cuidado-humano", "disposicion-reformatoria-servicio-publico-cuarta", "ley-organica-del-servicio-publico", "art-28"),
  ("ley-organica-del-servicio-exterior", "art-128", "ley-organica-del-servicio-publico", "art-30")
]

/-- Testigo fáctico-jurídico delimitado de `IX01`: matrimonio con ecuatoriano/a celebrado antes del delito (< 24 meses), sin hijos ecuatorianos ni exclusiones de COIP art. 61. -/
def testigoIX01 : CasoExpulsionFamiliar := {
  esExtranjeroCondenado      := true,
  casadoConEcuatoriano       := true,
  sinHijosEcuatorianos       := true,
  sinProteccionInternacional := true,
  delitoNoExcluidoArt61      := true,
  sinConmocionInterna        := true,
  mesesPreviosMatrimonio     := 1
}

/-- IX01 (A4 x A5): Excepción familiar contra la expulsión penal de extranjeros: antigüedad mínima de 2 años (COIP art. 61 num. 2) vs. simple anterioridad al delito (LOMH art. 147 inc. 2). -/
theorem f4b_IX01_excepcion_familiar_expulsion_coip_lomh :
    esContradiccionExpulsionFamiliar catalogoFase4B
      LeyesEc.Corpus.«codigo-organico-integral-penal» 65 "art-61"
      LeyesEc.Corpus.«ley-organica-de-movilidad-humana» 178 "art-147"
      testigoIX01 24 0 = true := by
  decide +kernel

/-- IX02 (A4 x A5): Tensión textual de exclusividad impugnatoria y tipado de términos: COA arts. 42, 158 y 219 (2017) vs. recurso de reposición y término en horas de LOPD art. 138 (2025). -/
theorem f4b_IX02_exclusividad_y_unidad_termino_coa_lopd :
    esConflictoExclusividadYUnidadCOA catalogoFase4B
      LeyesEc.Corpus.«codigo-organico-administrativo» 218 "art-219"
      41 "art-42" 157 "art-158"
      LeyesEc.Corpus.«ley-organica-de-las-personas-con-discapacidad» 137 "art-138"
      130 "art-131" 136 "art-137"
      156 "disposicion-derogatoria-segunda"
      true
      ["apelacion", "extraordinario_revision"] "reposicion"
      ["dias"] "horas"
      3 48 = true := by
  decide +kernel

/-- Balance exacto de los 4 frentes derivado desde `catalogoFase4B` (`1 + 1 + 0 + 0 = 2`). -/
theorem fase4b_balance_frentes :
    resumenFase4B.f1CoipSectoriales + resumenFase4B.f2CogepCoaEspeciales +
    resumenFase4B.f3LosepCtRegimenes + resumenFase4B.f4DefinicionesSanciones =
    resumenFase4B.totalNuevosIX := by
  decide +kernel

/-- Total exacto de nuevos errores certificados en Fase 4B (`IX01`–`IX02`). -/
theorem fase4b_total_exacto : resumenFase4B.totalNuevosIX = 2 := by
  decide +kernel

/-- Total acumulado exacto del proyecto en kernel (`120 + 2 = 122`). -/
theorem fase4b_acumulado_exacto : resumenFase4B.totalAcumulado = 122 := by
  decide +kernel

/-- Unicidad estricta de identificadores y claves derivados de `catalogoFase4B`. -/
theorem fase4b_unicidad_catalogo :
    todosUnicosStr todosIdsFase4B = true ∧ todosUnicosStr clavesUnicasFase4B = true := by
  decide +kernel

/-- Completitud del inventario histórico cargado en kernel (120 IDs únicos y 67 pares inter-ley). -/
theorem fase4b_inventario_previo_120_completo :
    idsPrevios120.length = 120 ∧ todosUnicosStr idsPrevios120 = true ∧
    paresPreviosInterley120.length = 67 := by
  decide +kernel

/-- Cero solapamiento entre `paresInterleyFase4B` y los 67 pares inter-ley de los 120 previos. -/
theorem fase4b_sin_solapamiento_120_previos :
    noSolapaPrevios120 paresInterleyFase4B paresPreviosInterley120 = true := by
  decide +kernel

/-- Ningún hallazgo de `catalogoFase4B` repite un ID del conjunto histórico de 120 previos. -/
theorem fase4b_ids_disjuntos_120_previos :
    todosIdsFase4B.all (fun id => !(idsPrevios120.contains id)) = true := by
  decide +kernel

end LeyesEc.Fase4
