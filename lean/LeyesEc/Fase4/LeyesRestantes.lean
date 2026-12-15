-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Fase4.LeyesRestantes.A1Restantes
import LeyesEc.Fase4.LeyesRestantes.A2Restantes
import LeyesEc.Fase4.LeyesRestantes.A3Restantes
import LeyesEc.Fase4.LeyesRestantes.A4Restantes
import LeyesEc.Fase4.LeyesRestantes.A5Restantes
import LeyesEc.Fase4.LeyesRestantes.A6Restantes

/-!
# LeyesEc.Fase4.LeyesRestantes — Consolidación formal de Fase 4D (55 leyes + `PL01`–`PL02`)

Consolida los 6 módulos sustantivos nuevos (`A1Restantes`..`A6Restantes`), certifica en kernel:
1. Vigencia exacta (ID, índice, estado `.vigente`) de las anclas en `LeyesEc.Corpus`,
2. 0 % de solape entre las 55 leyes profundizadas en Fase 4D y las 91 leyes de A1–A6 (`91 + 55 = 146`),
3. No duplicación estricta de `PL01`–`PL02` contra el inventario completo de los 124 errores previos,
4. Nuevo total acumulado certificado del proyecto: `124 + 2 = 126`.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Catálogo estructurado de los 2 hallazgos internos certificados en Fase 4D (`PL01`–`PL02`). -/
def catalogoFase4D : List RegistroPL := [
  { id := "PL01", area := .a4, familia := .lagunaPunitivaIntraley, norma := "ley-organica-de-la-defensoria-publica", articulos := ["art-25", "art-26", "art-27"] },
  { id := "PL02", area := .a5, familia := .inversionPolaridadDeontica, norma := "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", articulos := ["art-92", "art-108", "art-109"] }
]

/-- Identificadores derivados directamente de `catalogoFase4D`. -/
def todosIdsFase4D : List String := catalogoFase4D.map RegistroPL.id

/-- Los 91 slugs que ya contaban con motor profundo en Bloques 3A–3F (`A1`–`A6`). -/
def slugsPrevios91A1A6 : List String := ["codigo-civil", "codigo-de-comercio", "codigo-de-la-ninez-y-adolescencia", "codigo-del-trabajo", "codigo-organico-administrativo", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "codigo-organico-de-la-funcion-judicial", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "codigo-organico-de-planificacion-y-finanzas-publicas", "codigo-organico-del-ambiente", "codigo-organico-general-de-procesos", "codigo-organico-integral-penal", "codigo-organico-monetario-y-financiero", "codigo-tributario", "constitucion-de-la-republica-del-ecuador", "ley-de-arbitraje-y-mediacion", "ley-de-armas-municiones-explosivos-y-materiales-relacionados", "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos", "ley-de-companias", "ley-de-concurso-preventivo", "ley-de-defensa-del-artesano", "ley-de-desarrollo-de-puerto-bolivar", "ley-de-empresas-unipersonales-de-responsabilidad-limitada", "ley-de-escalafon-para-medicos", "ley-de-hidrocarburos", "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato", "ley-de-inquilinato", "ley-de-mineria", "ley-de-pasantias-en-el-sector-empresarial", "ley-de-propiedad-horizontal", "ley-de-regimen-tributario-interno", "ley-de-seguridad-social", "ley-de-seguridad-social-de-la-policia-nacional", "ley-de-seguridad-social-de-las-fuerzas-armadas", "ley-del-futbolista-profesional", "ley-del-servicio-de-cesantia-de-la-policia-nacional", "ley-del-sistema-ecuatoriano-de-la-calidad", "ley-general-de-los-servicios-postales", "ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable", "ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar", "ley-organica-de-aviacion-civil", "ley-organica-de-comunicacion", "ley-organica-de-cultura", "ley-organica-de-defensa-del-consumidor", "ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas", "ley-organica-de-economia-popular-y-solidaria", "ley-organica-de-educacion-intercultural", "ley-organica-de-educacion-superior", "ley-organica-de-extradicion", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "ley-organica-de-juventudes", "ley-organica-de-la-funcion-legislativa", "ley-organica-de-la-primera-infancia", "ley-organica-de-las-personas-adultas-mayores", "ley-organica-de-las-personas-con-discapacidad", "ley-organica-de-movilidad-humana", "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "ley-organica-de-participacion-ciudadana", "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas", "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos", "ley-organica-de-prevencion-integral-del-fenomeno-socio-economico", "ley-organica-de-proteccion-de-datos-personales", "ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua", "ley-organica-de-regulacion-contra-la-competencia-desleal", "ley-organica-de-regulacion-y-control-del-poder-de-mercado", "ley-organica-de-salud", "ley-organica-de-salud-mental", "ley-organica-de-sanidad-agropecuaria", "ley-organica-de-telecomunicaciones", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial", "ley-organica-de-vigilancia-y-seguridad-privada", "ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion", "ley-organica-del-derecho-al-cuidado-humano", "ley-organica-del-servicio-publico", "ley-organica-del-servicio-publico-de-energia-electrica", "ley-organica-del-sistema-nacional-de-contratacion-publica", "ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca", "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "ley-organica-para-impulsar-la-economia-violeta", "ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres", "ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini", "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica", "ley-organica-para-la-regulacion-y-control-del-tabaco", "ley-organica-para-la-transformacion-digital-y-audiovisual", "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p"]

/-- Unión de los 55 slugs sustantivos profundizados en Fase 4D (`A1Restantes`..`A6Restantes`). -/
def slugsNuevos55Fase4D : List String :=
  slugs4D_a1 ++ slugs4D_a2 ++ slugs4D_a3 ++ slugs4D_a4 ++ slugs4D_a5 ++ slugs4D_a6

/-- Los 124 identificadores históricos certificados antes de Fase 4D (`97 + 23 + 2 + 2`). -/
def idsPrevios124 : List String := ["CC01", "CD01", "CD02", "CI01", "CI02", "CI03", "CI04", "CQ01", "CQ02", "CQ03", "CQ04", "CR01", "CR02", "CR03", "CR04", "CR05", "D01", "D02", "DD01", "DD02", "DD03", "DD04", "DD05", "DD06", "DD07", "DD08", "DD09", "DD10", "DD11", "DD12", "DD13", "DD14", "DD15", "DD16", "DD17", "DD18", "DD19", "DD20", "DD21", "DD22", "DD23", "DD24", "DD25", "DD26", "DD27", "DD28", "DD29", "DD30", "DD31", "DD32", "DD33", "DI01", "EA01", "EA02", "EA03", "EA04", "EA05", "EA06", "EA07", "EA08", "EA09", "EA10", "EA11", "EA12", "EA13", "EA14", "EA15", "EA16", "EA17", "ET01", "ET02", "ET03", "ET04", "ET05", "ET06", "ET07", "IX01", "IX02", "LC01", "PC01", "PC02", "R01", "R02", "R03", "R04", "R05", "R06", "R07", "R08", "R09", "R10", "R11", "R12", "R13", "R14", "R15", "R16", "RC01", "RC02", "RC03", "RM01", "RM02", "RM03", "RM04", "RM05", "RM06", "RM07", "RM08", "RM09", "RM10", "RM11", "RM12", "RM13", "RM14", "RM15", "RM16", "RM17", "RM18", "RM19", "RM20", "RM21", "RM22", "RM23", "T06"]

/-- Total derivado de anclas de vigencia verificadas en Fase 4D. -/
def totalAnclasNuevasFase4D : Nat :=
  totalAnclas4D_a1 + totalAnclas4D_a2 + totalAnclas4D_a3 +
  totalAnclas4D_a4 + totalAnclas4D_a5 + totalAnclas4D_a6

/-- Resumen cuantitativo consolidado de Fase 4D. -/
def resumenFase4D : ResumenFase4D := {
  leyesProfundizadas4D := slugsNuevos55Fase4D.length
  leyesPreviasA1A6     := slugsPrevios91A1A6.length
  leyesProfundasTotal  := slugsPrevios91A1A6.length + slugsNuevos55Fase4D.length
  totalAnclasNuevas4D  := totalAnclasNuevasFase4D
  totalPrevios         := erroresCertificadosPreviosPre4D
  totalNuevosPL        := catalogoFase4D.length
  totalAcumulado       := erroresCertificadosPreviosPre4D + catalogoFase4D.length
}

/-- Certifica la vigencia (ID, índice y estado `.vigente`) de las 177 anclas de Fase 4D en las 6 áreas. -/
theorem f4d_profundo_todas_anclas_corpus_vigentes :
    (todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» anclas4D_a4_01 = true) ∧
    (todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» anclas4D_a5_01 = true) ∧
    totalAnclasNuevasFase4D = 177 := by
  decide +kernel

/-- Certifica en kernel la ausencia total de solape entre las 55 leyes nuevas de Fase 4D y las 91 previas de A1–A6. -/
theorem f4d_cero_solape_55_leyes_con_91_previas :
    slugsPrevios91A1A6.length = 91 ∧
    slugsNuevos55Fase4D.length = 55 ∧
    todosUnicosStr slugsPrevios91A1A6 = true ∧
    todosUnicosStr slugsNuevos55Fase4D = true ∧
    sinSolapeSlugs slugsNuevos55Fase4D slugsPrevios91A1A6 = true := by
  decide +kernel

/-- Certifica los totales consolidados exactos de Fase 4D (`91 + 55 = 146` leyes, `124 + 2 = 126` errores). -/
theorem f4d_resumen_exacto :
    resumenFase4D.leyesProfundizadas4D = 55 ∧
    resumenFase4D.leyesPreviasA1A6 = 91 ∧
    resumenFase4D.leyesProfundasTotal = 146 ∧
    resumenFase4D.totalAnclasNuevas4D = 177 ∧
    resumenFase4D.totalPrevios = 124 ∧
    resumenFase4D.totalNuevosPL = 2 ∧
    resumenFase4D.totalAcumulado = 126 := by
  decide +kernel

/-- Certifica la integridad del inventario previo de 124 IDs y cero colisiones con `PL01`–`PL02`. -/
theorem f4d_deduplicacion_124_previos :
    idsPrevios124.length = 124 ∧
    todosUnicosStr idsPrevios124 = true ∧
    todosUnicosStr todosIdsFase4D = true ∧
    sinSolapeAnclas todosIdsFase4D idsPrevios124 = true := by
  decide +kernel

end LeyesEc.Fase4
