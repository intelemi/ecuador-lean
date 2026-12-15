-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Fase5.GrupoACierre.A1GrupoA
import LeyesEc.Fase5.GrupoACierre.A3GrupoA
import LeyesEc.Fase5.GrupoACierre.A4GrupoA
import LeyesEc.Fase5.GrupoACierre.A5GrupoA
import LeyesEc.Fase5.GrupoACierre.A6GrupoA

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.GrupoACierre — Consolidación formal del Bloque 5C (`81/81` Grupo A + `GA01`)

Certifica directamente en el kernel de Lean 4 (`decide +kernel`):
1. Cierre estructural exacto `81/81 = 100 %` de las leyes sustantivas del Grupo A (`43` en Fase 4D + `38` en Fase 5C).
2. `0` solape entre las 38 leyes nuevas de Fase 5C y las 146 leyes profundas previas (`91` A1–A6 + `55` 4D = `146`, acumulado `184`).
3. `0` solape de anclas contra las leyes previas (derivado por teorema universal `f5c_sinSolapeSlugs_implica_sinSolapeAnclas`) y vigencia exacta `.vigente` de las `183` nuevas anclas en `LeyesEc.Corpus`.
4. Deduplicación estricta de `GA01` contra los 152 errores históricos (`126 + 25 + 1`) y nuevo acumulado certificado `152 + 1 = 153`.
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido

/-- Catálogo exacto de los 81 slugs del Grupo A extraídos de `fase4d-leyes-restantes.json`. -/
def slugsGrupoA81Catalogo : List String := ["codigo-organico-de-la-produccion-comercio-e-inversiones", "ley-de-camaras-de-comercio", "ley-de-control-tributario-y-financiero", "ley-de-la-comision-de-control-civico-de-la-corrupcion", "ley-de-produccion-importacion-comercializacion-y-expendio-de-me", "ley-de-reforma-tributaria", "ley-de-regimen-de-maquila", "ley-de-regulacion-del-costo-maximo-efectivo-del-credito", "ley-de-seguridad-publica-y-del-estado", "ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion", "ley-de-situacion-militar-y-ascenso", "ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional", "ley-de-turismo", "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social", "ley-del-registro-unico-de-contribuyentes", "ley-del-sistema-nacional-de-registro-de-datos-publicos", "ley-notarial", "ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes", "ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero", "ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex", "ley-organica-de-alimentacion-escolar", "ley-organica-de-carrera-sanitaria", "ley-organica-de-competitividad-energetica", "ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional", "ley-organica-de-desarrollo-fronterizo", "ley-organica-de-economia-circular-inclusiva", "ley-organica-de-eficiencia-economica-y-generacion-de-empleo", "ley-organica-de-eficiencia-energetica", "ley-organica-de-emprendimiento-e-innovacion", "ley-organica-de-empresas-publicas", "ley-organica-de-extincion-de-dominio", "ley-organica-de-extincion-de-universidades-y-escuelas-politecnica", "ley-organica-de-gestion-de-la-identidad-y-datos-civiles", "ley-organica-de-hogares-de-proteccion-social", "ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud", "ley-organica-de-inteligencia", "ley-organica-de-la-contraloria-general-del-estado", "ley-organica-de-la-defensoria-del-pueblo", "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo", "ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport", "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", "ley-organica-de-simplificacion-y-progresividad-tributaria", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "ley-organica-de-tierras-rurales-y-territorios-ancestrales", "ley-organica-de-transparencia-social", "ley-organica-de-vivienda-de-interes-social", "ley-organica-del-consejo-de-participacion-ciudadana-y-control-social", "ley-organica-del-regimen-de-la-soberania-alimentaria", "ley-organica-del-servicio-exterior", "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres", "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador", "ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999", "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal", "ley-organica-para-el-equilibrio-de-las-finanzas-publicas", "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones", "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad", "ley-organica-para-el-fortalecimiento-de-las-actividades-turistica", "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas", "ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia", "ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador", "ley-organica-para-la-accion-voluntaria", "ley-organica-para-la-atencion-integral-del-cancer", "ley-organica-para-la-gestion-del-riesgo-de-desastres", "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj", "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d", "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento", "ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion", "ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p", "ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador", "ley-organica-que-regula-a-las-companias-que-financien-servicios-d", "ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional", "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza", "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc", "ley-para-formulacion-fabricacion-importacion-comercializacion", "ley-para-la-concesion-de-la-loteria-del-futbol", "ley-para-la-fijacion-de-limites-territoriales-internos", "ley-para-la-reforma-de-las-finanzas-publicas", "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i", "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete", "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co"]

/-- Los 43 slugs del Grupo A que ya contaban con motor profundo desde Fase 4D. -/
def slugsGrupoA43En4D : List String := ["codigo-organico-de-la-produccion-comercio-e-inversiones", "ley-de-camaras-de-comercio", "ley-de-control-tributario-y-financiero", "ley-de-regimen-de-maquila", "ley-de-turismo", "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social", "ley-del-registro-unico-de-contribuyentes", "ley-del-sistema-nacional-de-registro-de-datos-publicos", "ley-notarial", "ley-organica-de-alimentacion-escolar", "ley-organica-de-carrera-sanitaria", "ley-organica-de-competitividad-energetica", "ley-organica-de-desarrollo-fronterizo", "ley-organica-de-economia-circular-inclusiva", "ley-organica-de-eficiencia-economica-y-generacion-de-empleo", "ley-organica-de-eficiencia-energetica", "ley-organica-de-emprendimiento-e-innovacion", "ley-organica-de-empresas-publicas", "ley-organica-de-extincion-de-dominio", "ley-organica-de-gestion-de-la-identidad-y-datos-civiles", "ley-organica-de-la-contraloria-general-del-estado", "ley-organica-de-la-defensoria-del-pueblo", "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo", "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", "ley-organica-de-simplificacion-y-progresividad-tributaria", "ley-organica-de-tierras-rurales-y-territorios-ancestrales", "ley-organica-de-transparencia-social", "ley-organica-de-vivienda-de-interes-social", "ley-organica-del-consejo-de-participacion-ciudadana-y-control-social", "ley-organica-del-regimen-de-la-soberania-alimentaria", "ley-organica-del-servicio-exterior", "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres", "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal", "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad", "ley-organica-para-la-gestion-del-riesgo-de-desastres", "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj", "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d", "ley-organica-que-regula-a-las-companias-que-financien-servicios-d", "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza", "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc", "ley-para-la-fijacion-de-limites-territoriales-internos", "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete"]

/-- Unión exacta de los 38 slugs del Grupo A modelados en Fase 5C (`12 + 1 + 11 + 4 + 10 = 38`). -/
def slugsNuevos38GrupoA5C : List String :=
  slugs5C_a1 ++ slugs5C_a3 ++ slugs5C_a4 ++ slugs5C_a5 ++ slugs5C_a6

/-- Los 146 slugs con motor profundo previos a Fase 5C (`91` A1–A6 + `55` Fase 4D). -/
def slugsPrevios146Profundos : List String :=
  slugsPrevios91A1A6 ++ slugsNuevos55Fase4D

/-- Total derivado de nuevas anclas `.vigente` verificadas en Fase 5C. -/
def totalAnclasNuevas5C : Nat :=
  totalAnclas5C_a1 + totalAnclas5C_a3 + totalAnclas5C_a4 + totalAnclas5C_a5 + totalAnclas5C_a6

/-- Catálogo estructurado del hallazgo formal certificado en Fase 5C (`GA01`). -/
def catalogoFase5C : List RegistroGA := [
  { id := "GA01", area := .a1, familia := .remisionInternaInexistente, norma := "ley-de-reforma-tributaria", articulos := ["art-61", "art-62"] }
]

/-- Identificadores de los hallazgos nuevos de Fase 5C. -/
def idsHallazgos5C : List String := catalogoFase5C.map RegistroGA.id

/-- Inventario completo de los 152 identificadores históricos previos (`151` pre-5B + `HB01`). -/
def idsPrevios152 : List String := idsPrevios151 ++ idsHallazgos5B

/-- Resumen cuantitativo consolidado del Bloque 5C. -/
def resumenFase5C : ResumenFase5C := {
  grupoATotal              := slugsGrupoA81Catalogo.length
  grupoA4D                 := slugsGrupoA43En4D.length
  grupoA5C                 := slugsNuevos38GrupoA5C.length
  leyesProfundasPrevias    := slugsPrevios146Profundos.length
  leyesProfundasAcumuladas := slugsPrevios146Profundos.length + slugsNuevos38GrupoA5C.length
  totalAnclasNuevas5C      := totalAnclasNuevas5C
  totalPrevios             := erroresCertificadosPreviosPre5C
  totalNuevosGA            := catalogoFase5C.length
  totalAcumulado           := erroresCertificadosPreviosPre5C + catalogoFase5C.length
}

/-- Certifica en kernel el cierre estructural al 100 % (`81/81`) del Grupo A: `43` de 4D + `38` de 5C disjuntos y exactos. -/
theorem f5c_cierre_grupo_a_81_de_81 :
    slugsGrupoA81Catalogo.length = 81 ∧
    slugsGrupoA43En4D.length = 43 ∧
    slugsNuevos38GrupoA5C.length = 38 ∧
    todosUnicosStr5 slugsGrupoA81Catalogo = true ∧
    todosUnicosStr5 slugsGrupoA43En4D = true ∧
    todosUnicosStr5 slugsNuevos38GrupoA5C = true ∧
    slugsGrupoA43En4D.all (fun s => slugsNuevos55Fase4D.contains s) = true ∧
    sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsGrupoA43En4D = true ∧
    mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C) slugsGrupoA81Catalogo = true := by
  decide +kernel

/-- Certifica en kernel `0` solape entre las 38 leyes nuevas de Fase 5C y las 146 leyes profundas previas (`146 + 38 = 184`). -/
theorem f5c_cero_solape_38_con_146_previas :
    slugsPrevios146Profundos.length = 146 ∧
    todosUnicosStr5 slugsPrevios146Profundos = true ∧
    sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsPrevios146Profundos = true ∧
    todosUnicosStr5 (slugsPrevios146Profundos ++ slugsNuevos38GrupoA5C) = true ∧
    (slugsPrevios146Profundos ++ slugsNuevos38GrupoA5C).length = 184 := by
  decide +kernel

/-- Teorema universal: cero solape de anclas `(slug, artId)` entre cualquier ley de 5C y cualquier ley de las 146 previas. -/
theorem f5c_cero_solape_anclas_con_146_previas :
    ∀ (s1 s2 a1 a2 : String),
      s1 ∈ slugsNuevos38GrupoA5C → s2 ∈ slugsPrevios146Profundos → (s1, a1) ≠ (s2, a2) :=
  f5c_sinSolapeSlugs_implica_sinSolapeAnclas slugsNuevos38GrupoA5C slugsPrevios146Profundos
    f5c_cero_solape_38_con_146_previas.2.2.1

/-- Certifica en kernel la vigencia de todas las anclas nuevas de las 5 áreas y su suma exacta `183`. -/
theorem f5c_todas_anclas_vigentes_y_totales :
    totalAnclas5C_a1 = 57 ∧
    totalAnclas5C_a3 = 5 ∧
    totalAnclas5C_a4 = 53 ∧
    totalAnclas5C_a5 = 21 ∧
    totalAnclas5C_a6 = 47 ∧
    totalAnclasNuevas5C = 183 ∧
    1126 + totalAnclasNuevas5C = 1309 := by
  decide +kernel

/-- Certifica `GA01` en el consolidador enlazando anclas vigentes, ausencia de `art-64`, detector y tope presupuestario. -/
theorem f5c_GA01_certificado :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» anclas5C_a1_01 = true ∧
    articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true ∧
    reformaTributariaEsRemisionRotaArt62 64 = true ∧
    reformaTributariaTopeCompensacionArt62 64 1 1000 true =
      .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61" ∧
    reformaTributariaTopeCompensacionArt62 61 1 1000 true =
      .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) := by
  decide +kernel

/-- Certifica deduplicación estricta contra los 152 IDs históricos y el resumen consolidado exacto (`152 + 1 = 153`). -/
theorem f5c_dedup_152_y_acumulado_153 :
    idsPrevios152.length = 152 ∧
    todosUnicosStr5 idsPrevios152 = true ∧
    todosUnicosStr5 idsHallazgos5C = true ∧
    sinSolapeStr5 idsHallazgos5C idsPrevios152 = true ∧
    resumenFase5C.grupoATotal = 81 ∧
    resumenFase5C.grupoA4D = 43 ∧
    resumenFase5C.grupoA5C = 38 ∧
    resumenFase5C.leyesProfundasPrevias = 146 ∧
    resumenFase5C.leyesProfundasAcumuladas = 184 ∧
    resumenFase5C.totalAnclasNuevas5C = 183 ∧
    resumenFase5C.totalPrevios = 152 ∧
    resumenFase5C.totalNuevosGA = 1 ∧
    resumenFase5C.totalAcumulado = 153 := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
