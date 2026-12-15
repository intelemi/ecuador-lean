-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.Base5
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C10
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

namespace LeyesEc.Fase5
open LeyesEc LeyesEc.Corpus

/-- Catálogo certificado de los 25 hallazgos del Bloque 5A con frontera kernel vs Python+Z3 explícita. -/
def catalogoFase5A : List RegistroEvidencia5A := [
  { idHallazgo := "LD01", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-salud:art-233", nucleoVerificadoEnKernel := "Anclas .vigente, identidad ausente en 420, art ausente en sucesor y valor > maxNumArtSimple5 derivado en kernel", hechosExternosPythonZ3 := "Cita verbatim, numero extraido en vivo y modelo Z3 con mutacion de techo" },
  { idHallazgo := "LD02", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "codigo-organico-de-planificacion-y-finanzas-publicas:disposicion-general-decima-quinta", nucleoVerificadoEnKernel := "Anclas .vigente, identidad ausente en 420, art ausente en sucesor y valor > maxNumArtSimple5 derivado en kernel", hechosExternosPythonZ3 := "Cita verbatim, numero extraido en vivo y modelo Z3 con mutacion de techo" },
  { idHallazgo := "LD03", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-15", nucleoVerificadoEnKernel := "Anclas .vigente, slug derogante==sucesor, identidad ausente en 420 y libroCitado > librosSucesor", hechosExternosPythonZ3 := "Cita verbatim, numero de libro y conteo real de libros del COIP desde metadatos ruta (Z3)" },
  { idHallazgo := "LD04", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-defensa-del-consumidor:art-87", nucleoVerificadoEnKernel := "Anclas .vigente (origen, derogatoria y art homonimo en sucesor), slug derogante==sucesor e incompatibilidad booleana", hechosExternosPythonZ3 := "Cita verbatim, campo ruta real del COIP y modelo Z3 con mutacion de ruta compatible" },
  { idHallazgo := "LD05", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-educacion-superior:art-209", nucleoVerificadoEnKernel := "Anclas .vigente (origen, derogatoria y art homonimo en sucesor), slug derogante==sucesor e incompatibilidad booleana", hechosExternosPythonZ3 := "Cita verbatim, campo ruta real del COIP y modelo Z3 con mutacion de ruta compatible" },
  { idHallazgo := "LD06", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-general-segunda", nucleoVerificadoEnKernel := "Anclas .vigente (origen, derogatoria y art homonimo en sucesor), slug derogante==sucesor e incompatibilidad booleana", hechosExternosPythonZ3 := "Cita verbatim, campo ruta real del COIP y modelo Z3 con mutacion de ruta compatible" },
  { idHallazgo := "LD07", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-la-contraloria-general-del-estado:art-65", nucleoVerificadoEnKernel := "Anclas .vigente origen/derogatoria/art-257, art-296 .derogado y sin prefijo art-296- en COIP", hechosExternosPythonZ3 := "Cita verbatim, ruta ambiental de art-257 y 3 controles Z3 independientes con mutacion unitaria" },
  { idHallazgo := "LD08", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "codigo-tributario:art-104", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD09", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-economia-popular-y-solidaria:art-2", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD10", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos:art-43", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD11", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-la-contraloria-general-del-estado:art-22", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD12", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-18", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD13", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-del-servicio-publico:art-84", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD14", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-la-procuraduria-general-del-estado:art-14", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD15", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-creacion-del-servicio-de-rentas-internas:art-17", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD16", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-organica-de-salud:art-171", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD17", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "codigo-organico-de-la-funcion-judicial:art-234", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD18", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:art-462", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD19", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-mineria:art-100", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD20", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-mineria:art-116", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD21", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-regimen-tributario-interno:art-55", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD22", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "codigo-civil:art-873", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "LD23", frente := "F1_LEYES_DEROGADAS", claveNormaArt := "ley-de-organizacion-y-regimen-de-las-comunas:art-17", nucleoVerificadoEnKernel := "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos", hechosExternosPythonZ3 := "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)" },
  { idHallazgo := "SR01", frente := "F2_SUBUNIDADES_172", claveNormaArt := "ley-organica-de-educacion-superior:disposicion-general-decima-segunda-2", nucleoVerificadoEnKernel := "Anclas .vigente origen/destino/referencia y ausencia universal en activasDest con cobertura completa en activasRef", hechosExternosPythonZ3 := "Cola 172 reproducida en vivo, parseo de subunidades activas y modelo Z3 universal (con mutacion parcial 7/8 en SR02)" },
  { idHallazgo := "SR02", frente := "F2_SUBUNIDADES_172", claveNormaArt := "ley-organica-de-las-personas-con-discapacidad:art-82", nucleoVerificadoEnKernel := "Anclas .vigente origen/destino/referencia y ausencia universal en activasDest con cobertura completa en activasRef", hechosExternosPythonZ3 := "Cola 172 reproducida en vivo, parseo de subunidades activas y modelo Z3 universal (con mutacion parcial 7/8 en SR02)" }
]

/-- Las 172 claves canónicas exactas de la cola cruda de subunidades de Fase 4A (`87 INT + 85 EXT`). -/
def cola172Claves : List String := [
  "EXT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:disposicion-general-trigesima-tercera->ley-organica-de-educacion-superior:art-161[literal:y]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2035[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2035[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2035[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2035[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2035[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2045[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2045[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2045[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2045[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2045[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2046[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2046[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2046[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2046[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2046[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2047[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2047[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2047[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2047[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2047[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2048[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2048[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2048[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2048[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2048[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2050[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2050[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2050[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2050[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2050[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2052[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2052[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2052[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2052[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2052[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2054[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2054[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2054[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2054[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2054[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2064[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2064[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2064[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2064[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2064[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2066[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2066[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2066[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2066[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2066[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2072[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2072[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2072[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2072[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2072[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2073[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2073[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2073[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2073[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2073[numeral:7]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2074[numeral:1]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2074[numeral:2]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2074[numeral:5]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2074[numeral:6]",
  "EXT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-114->codigo-civil:art-2074[numeral:7]",
  "EXT:ley-de-camaras-de-comercio:art-8->codigo-de-comercio:art-3[numeral:16]",
  "EXT:ley-de-camaras-de-comercio:art-8->codigo-de-comercio:art-3[numeral:8]",
  "EXT:ley-de-companias:art-450->codigo-civil:art-2398[numeral:4]",
  "EXT:ley-de-regimen-tributario-interno:art-9-innum-2->codigo-organico-de-la-produccion-comercio-e-inversiones:art-13[literal:y]",
  "EXT:ley-de-regimen-tributario-interno:art-9-innum-3->codigo-organico-de-la-produccion-comercio-e-inversiones:art-13[literal:y]",
  "EXT:ley-de-seguridad-social:art-106->codigo-del-trabajo:art-153[numeral:19]",
  "EXT:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero:disposicion-transitoria-decima-primera->ley-organica-de-educacion-intercultural:art-6[literal:y]",
  "EXT:ley-organica-de-la-funcion-legislativa:art-75->constitucion-de-la-republica-del-ecuador:art-131[numeral:9]",
  "EXT:ley-organica-de-la-funcion-legislativa:art-75->constitucion-de-la-republica-del-ecuador:art-225[numeral:9]",
  "EXT:ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-9->codigo-organico-de-la-produccion-comercio-e-inversiones:art-13[literal:y]",
  "EXT:ley-organica-del-servicio-exterior:art-128->ley-organica-del-servicio-publico:art-30[literal:c]",
  "EXT:ley-organica-del-servicio-publico:art-3->constitucion-de-la-republica-del-ecuador:art-160[numeral:3]",
  "EXT:ley-organica-del-servicio-publico:art-3->constitucion-de-la-republica-del-ecuador:art-170[numeral:3]",
  "EXT:ley-organica-del-servicio-publico:art-3->constitucion-de-la-republica-del-ecuador:art-430[numeral:3]",
  "EXT:ley-organica-del-sistema-nacional-de-contratacion-publica:art-118->codigo-organico-general-de-procesos:art-327[literal:d]",
  "EXT:ley-organica-del-sistema-nacional-de-contratacion-publica:art-118->codigo-organico-general-de-procesos:art-327[numeral:4]",
  "EXT:ley-organica-del-sistema-nacional-de-contratacion-publica:art-63->codigo-organico-general-de-procesos:art-96[numeral:6]",
  "EXT:ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-primera->ley-de-regimen-tributario-interno:art-41[literal:b]",
  "EXT:ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-primera->ley-de-regimen-tributario-interno:art-41[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-287[numeral:1]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-287[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-287[numeral:3]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-287[numeral:4]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-297[numeral:1]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-297[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-297[numeral:3]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-297[numeral:4]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-298[numeral:1]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-298[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-298[numeral:3]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-298[numeral:4]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-299[numeral:1]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-299[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-299[numeral:3]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-299[numeral:4]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-300[numeral:1]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-300[numeral:2]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-300[numeral:3]",
  "INT:codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-358->codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-300[numeral:4]",
  "INT:codigo-organico-de-la-funcion-judicial:art-109-2->codigo-organico-de-la-funcion-judicial:art-124[numeral:3]",
  "INT:codigo-organico-de-la-funcion-judicial:art-109-2->codigo-organico-de-la-funcion-judicial:art-125[numeral:3]",
  "INT:codigo-organico-de-planificacion-y-finanzas-publicas:art-87->codigo-organico-de-planificacion-y-finanzas-publicas:art-8[numeral:3]",
  "INT:codigo-organico-monetario-y-financiero:art-255->codigo-organico-monetario-y-financiero:art-14[numeral:37]",
  "INT:codigo-organico-monetario-y-financiero:art-394->codigo-organico-monetario-y-financiero:art-14[numeral:26]",
  "INT:codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-primera->codigo-organico-monetario-y-financiero:art-177[numeral:4]",
  "INT:codigo-organico-monetario-y-financiero:libro-iii-ley-general-de-seguros-codific--art-58->codigo-organico-monetario-y-financiero:art-56[literal:f]",
  "INT:codigo-organico-monetario-y-financiero:libro-iii-ley-general-de-seguros-codific--art-58->codigo-organico-monetario-y-financiero:art-56[literal:g]",
  "INT:codigo-organico-monetario-y-financiero:libro-iii-ley-general-de-seguros-codific--art-58->codigo-organico-monetario-y-financiero:art-56[literal:y]",
  "INT:ley-de-companias:art-272-1->ley-de-companias:art-262-4[literal:h]",
  "INT:ley-de-companias:art-272-1->ley-de-companias:art-262-6[literal:h]",
  "INT:ley-de-companias:art-317-innum-50->ley-de-companias:art-262-5[literal:h]",
  "INT:ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-5->ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-1[literal:a]",
  "INT:ley-de-extension-del-seguro-social-campesino:disposicion-transitoria-primera->ley-de-extension-del-seguro-social-campesino:art-4[literal:b]",
  "INT:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-tercera->ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-8[literal:b]",
  "INT:ley-organica-de-educacion-superior:disposicion-general-decima-segunda-2->ley-organica-de-educacion-superior:art-24[numeral:1]",
  "INT:ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-6->ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-6[numeral:9]",
  "INT:ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-191->ley-organica-de-garantias-jurisdiccionales-y-control-constitucional:art-130[numeral:1]",
  "INT:ley-organica-de-las-personas-adultas-mayores:art-60->ley-organica-de-las-personas-adultas-mayores:art-60[numeral:1]",
  "INT:ley-organica-de-las-personas-con-discapacidad:art-82->ley-organica-de-las-personas-con-discapacidad:art-99[numeral:1]",
  "INT:ley-organica-de-las-personas-con-discapacidad:art-82->ley-organica-de-las-personas-con-discapacidad:art-99[numeral:8]",
  "INT:ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1->ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-78[literal:num1:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-101[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-111[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-120[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-122[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-123[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-167[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-195[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-198[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-32[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-53[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-61[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-64[literal:a]",
  "INT:ley-organica-de-salud:art-241->ley-organica-de-salud:art-74[literal:a]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-118[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-163[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-175[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-184[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-50[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-57[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-60[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-74[literal:b]",
  "INT:ley-organica-de-salud:art-243->ley-organica-de-salud:art-90[literal:b]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-110[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-12[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-173[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-22[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-29[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-48[literal:c]",
  "INT:ley-organica-de-salud:art-246->ley-organica-de-salud:art-80[literal:c]",
  "INT:ley-organica-de-salud:art-249->ley-organica-de-salud:art-162[literal:d]",
  "INT:ley-organica-de-salud:art-249->ley-organica-de-salud:art-27[literal:d]",
  "INT:ley-organica-de-salud:art-249->ley-organica-de-salud:art-75[literal:d]",
  "INT:ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-segunda->ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-18[literal:y]",
  "INT:ley-organica-de-vigilancia-y-seguridad-privada:art-86->ley-organica-de-vigilancia-y-seguridad-privada:art-86[numeral:1]",
  "INT:ley-organica-del-servicio-publico-de-energia-electrica:art-25-1->ley-organica-del-servicio-publico-de-energia-electrica:art-25[literal:y]",
  "INT:ley-organica-del-servicio-publico:art-85->ley-organica-del-servicio-publico:art-83[literal:y]",
  "INT:ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-octava->ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-15[numeral:27]",
  "INT:ley-organica-para-impulsar-la-economia-violeta:art-21->ley-organica-para-impulsar-la-economia-violeta:art-21[numeral:9]",
  "INT:ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-21->ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-19[literal:y]",
  "INT:ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-16->ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-16[literal:a]",
  "INT:ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-primera->ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-1[literal:y]",
  "INT:ley-para-la-concesion-de-la-loteria-del-futbol:art-12->ley-para-la-concesion-de-la-loteria-del-futbol:art-12[literal:y]",
  "INT:ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-quinta->ley-para-la-concesion-de-la-loteria-del-futbol:art-18[literal:b]",
  "INT:ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-14->ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-5[literal:y]",
  "INT:ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-26->ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-26[literal:b]"
]

/-- Desglose disjunto certificado de la cola completa de 172 subunidades rotas de Fase 4A. -/
def depuracionCola172 : List (String × Nat) := [
  ("artefacto_ambito_libro_comf", 3),
  ("artefacto_conjuncion_y", 13),
  ("artefacto_destino_externo_o_innumerado", 2),
  ("artefacto_distribucion_lista_multiarticulo", 131),
  ("certificados_5a_sr", 3),
  ("errata_gramatical_articulo_precedente", 1),
  ("texto_reformatorio_externo", 3),
  ("transitoria_historica_agotada", 4),
  ("ya_certificados_en_126_previos", 12)
]

/-- Derivación directa en kernel del máximo artículo simple del COGEP (`439`) sobre `LeyesEc.Corpus`. -/
theorem f5_cogep_techo_articulos_439 : maxNumArtSimple5 «codigo-organico-general-de-procesos» = 439 := by
  decide +kernel

/-- LD01 (F1 Subclase B1): `ley-organica-de-salud:art-233` cita `art-941` derogado; ausente en `codigo-organico-general-de-procesos` y supera `maxNumArtSimple5` derivado en kernel (`439`). -/
theorem f5_LD01_certificado : esCitaDerogadaArtInexistenteSucesor5 «ley-organica-de-salud» 237 "art-233" «codigo-organico-general-de-procesos» 472 "disposicion-derogatoria-primera" "codigo de procedimiento civil" «codigo-organico-general-de-procesos» "art-941" 941 = true := by
  decide +kernel

/-- LD02 (F1 Subclase B1): `codigo-organico-de-planificacion-y-finanzas-publicas:disposicion-general-decima-quinta` cita `art-466` derogado; ausente en `codigo-organico-general-de-procesos` y supera `maxNumArtSimple5` derivado en kernel (`439`). -/
theorem f5_LD02_certificado : esCitaDerogadaArtInexistenteSucesor5 «codigo-organico-de-planificacion-y-finanzas-publicas» 248 "disposicion-general-decima-quinta" «codigo-organico-general-de-procesos» 472 "disposicion-derogatoria-primera" "codigo de procedimiento civil" «codigo-organico-general-de-procesos» "art-466" 466 = true := by
  decide +kernel

/-- LD03 (F1 Subclase B2): `ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-15` cita Libro 5 del CPP; `codigo-organico-integral-penal` cuenta con 3 libros en el corpus. -/
theorem f5_LD03_certificado : esCitaDerogadaLibroInexistente5 «ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob» 14 "art-15" «codigo-organico-integral-penal» 872 "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» 5 3 = true := by
  decide +kernel

/-- LD04 (F1 Subclase B3): `ley-organica-de-defensa-del-consumidor:art-87` cita `art-391` derogado; ruta real de `codigo-organico-integral-penal:art-391` incompatible con el requisito funcional de la remisión. -/
theorem f5_LD04_certificado : esCitaDerogadaRutaIncompatible5 «ley-organica-de-defensa-del-consumidor» 95 "art-87" «codigo-organico-integral-penal» 872 "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» 431 "art-391" true true false true = true := by
  decide +kernel

/-- LD05 (F1 Subclase B3): `ley-organica-de-educacion-superior:art-209` cita `art-563` derogado; ruta real de `codigo-organico-integral-penal:art-563` incompatible con el requisito funcional de la remisión. -/
theorem f5_LD05_certificado : esCitaDerogadaRutaIncompatible5 «ley-organica-de-educacion-superior» 232 "art-209" «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" "codigo penal" «codigo-organico-integral-penal» 636 "art-563" false false true true = true := by
  decide +kernel

/-- LD06 (F1 Subclase B3): `ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-general-segunda` cita `art-583` derogado; ruta real de `codigo-organico-integral-penal:art-583` incompatible con el requisito funcional de la remisión. -/
theorem f5_LD06_certificado : esCitaDerogadaRutaIncompatible5 «ley-de-regulacion-del-costo-maximo-efectivo-del-credito» 17 "disposicion-general-segunda" «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" "codigo penal" «codigo-organico-integral-penal» 657 "art-583" false false true true = true := by
  decide +kernel

/-- LD07 (F1 Subclase B4): `ley-organica-de-la-contraloria-general-del-estado:art-65` cita art. 257 y art. innumerado tras 296; en `codigo-organico-integral-penal`, `art-296` está `.derogado`, existen 0 `art-296-*` y `art-257` es ambiental. -/
theorem f5_LD07_certificado : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» 70 "art-65" «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" "codigo penal" «codigo-organico-integral-penal» 327 "art-296" "art-296-" 285 "art-257" true true = true := by
  decide +kernel

/-- LD08 (F1 Subclase A): `codigo-tributario:art-104` remite operativamente a Ley de Modernización del Estado, Privatizaciones y Prestación de Servicios Públicos por parte de la Iniciativa Privada (identidad real `"ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada"` ausente en 420 títulos; derogatoria en `codigo-organico-administrativo:disposicion-derogatoria-segunda`). -/
theorem f5_LD08_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» 134 "art-104" «codigo-organico-administrativo» 370 "disposicion-derogatoria-segunda" "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada" false = true := by
  decide +kernel

/-- LD09 (F1 Subclase A): `ley-organica-de-economia-popular-y-solidaria:art-2` remite operativamente a Ley General de Instituciones del Sistema Financiero (identidad real `"ley general de instituciones del sistema financiero"` ausente en 420 títulos; derogatoria en `codigo-organico-monetario-y-financiero:disposicion-derogatoria-unica`). -/
theorem f5_LD09_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-de-economia-popular-y-solidaria» 1 "art-2" «codigo-organico-monetario-y-financiero» 647 "disposicion-derogatoria-unica" "ley general de instituciones del sistema financiero" false = true := by
  decide +kernel

/-- LD10 (F1 Subclase A): `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos:art-43` remite operativamente a Ley Especial de Telecomunicaciones (identidad real `"ley especial de telecomunicaciones"` ausente en 420 títulos; derogatoria en `ley-organica-de-telecomunicaciones:disposicion-derogatoria-primera`). -/
theorem f5_LD10_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» 45 "art-43" «ley-organica-de-telecomunicaciones» 167 "disposicion-derogatoria-primera" "ley especial de telecomunicaciones" false = true := by
  decide +kernel

/-- LD11 (F1 Subclase A): `ley-organica-de-la-contraloria-general-del-estado:art-22` remite operativamente a Codificación de la Ley de Gestión Ambiental (identidad real `"ley de gestion ambiental"` ausente en 420 títulos; derogatoria en `codigo-organico-del-ambiente:disposicion-derogatoria-primera`). -/
theorem f5_LD11_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-de-la-contraloria-general-del-estado» 22 "art-22" «codigo-organico-del-ambiente» 393 "disposicion-derogatoria-primera" "ley de gestion ambiental" false = true := by
  decide +kernel

/-- LD12 (F1 Subclase A): `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-18` remite operativamente a Codificación de la Ley Forestal y de Conservación de Áreas Naturales y Vida Silvestre (identidad real `"ley forestal y de conservacion de areas naturales y vida silvestre"` ausente en 420 títulos; derogatoria en `codigo-organico-del-ambiente:disposicion-derogatoria-sexta`). -/
theorem f5_LD12_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» 17 "art-18" «codigo-organico-del-ambiente» 398 "disposicion-derogatoria-sexta" "ley forestal y de conservacion de areas naturales y vida silvestre" false = true := by
  decide +kernel

/-- LD13 (F1 Subclase A): `ley-organica-del-servicio-publico:art-84` remite operativamente a Ley de Carrera Docente y Escalafón del Magisterio (identidad real `"ley de carrera docente y escalafon del magisterio"` ausente en 420 títulos; derogatoria en `ley-organica-de-educacion-intercultural:disposicion-derogatoria-segunda`). -/
theorem f5_LD13_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-del-servicio-publico» 119 "art-84" «ley-organica-de-educacion-intercultural» 355 "disposicion-derogatoria-segunda" "ley de carrera docente y escalafon del magisterio" false = true := by
  decide +kernel

/-- LD14 (F1 Subclase A): `ley-organica-de-la-procuraduria-general-del-estado:art-14` remite operativamente a Ley Orgánica de Responsabilidad, Estabilización y Transparencia Fiscal (identidad real `"ley organica de responsabilidad estabilizacion y transparencia fiscal"` ausente en 420 títulos; derogatoria en `codigo-organico-de-planificacion-y-finanzas-publicas:disposicion-derogatoria-unica`). -/
theorem f5_LD14_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-de-la-procuraduria-general-del-estado» 13 "art-14" «codigo-organico-de-planificacion-y-finanzas-publicas» 299 "disposicion-derogatoria-unica" "ley organica de responsabilidad estabilizacion y transparencia fiscal" false = true := by
  decide +kernel

/-- LD15 (F1 Subclase A): `ley-de-creacion-del-servicio-de-rentas-internas:art-17` remite operativamente a Ley Orgánica de Administración Financiera y Control (identidad real `"ley organica de administracion financiera y control"` ausente en 420 títulos; derogatoria en `codigo-organico-de-planificacion-y-finanzas-publicas:disposicion-derogatoria-unica`). -/
theorem f5_LD15_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-creacion-del-servicio-de-rentas-internas» 16 "art-17" «codigo-organico-de-planificacion-y-finanzas-publicas» 299 "disposicion-derogatoria-unica" "ley organica de administracion financiera y control" false = true := by
  decide +kernel

/-- LD16 (F1 Subclase A): `ley-organica-de-salud:art-171` remite operativamente a Codificación de la Ley de Sustancias Estupefacientes y Psicotrópicas (identidad real `"ley de sustancias estupefacientes y psicotropicas"` ausente en 420 títulos; derogatoria en `ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-derogatoria-primera`). -/
theorem f5_LD16_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-organica-de-salud» 175 "art-171" «ley-organica-de-prevencion-integral-del-fenomeno-socio-economico» 78 "disposicion-derogatoria-primera" "ley de sustancias estupefacientes y psicotropicas" false = true := by
  decide +kernel

/-- LD17 (F1 Subclase A): `codigo-organico-de-la-funcion-judicial:art-234` remite operativamente a Ley Contra la Violencia a la Mujer y la Familia (identidad real `"ley contra la violencia a la mujer y la familia"` ausente en 420 títulos; derogatoria en `ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-derogatoria-primera`). -/
theorem f5_LD17_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-organico-de-la-funcion-judicial» 253 "art-234" «ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres» 96 "disposicion-derogatoria-primera" "ley contra la violencia a la mujer y la familia" false = true := by
  decide +kernel

/-- LD18 (F1 Subclase A): `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:art-462` remite operativamente a Ley de Cooperativas (identidad real `"ley de cooperativas"` ausente en 420 títulos; derogatoria en `ley-organica-de-economia-popular-y-solidaria:disposicion-derogatoria-primera`). -/
theorem f5_LD18_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» 437 "art-462" «ley-organica-de-economia-popular-y-solidaria» 229 "disposicion-derogatoria-primera" "ley de cooperativas" false = true := by
  decide +kernel

/-- LD19 (F1 Subclase A): `ley-de-mineria:art-100` remite operativamente a Ley de Régimen del Sector Eléctrico (identidad real `"ley de regimen del sector electrico"` ausente en 420 títulos; derogatoria en `ley-organica-del-servicio-publico-de-energia-electrica:disposicion-derogatoria-unica`). -/
theorem f5_LD19_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-mineria» 104 "art-100" «ley-organica-del-servicio-publico-de-energia-electrica» 126 "disposicion-derogatoria-unica" "ley de regimen del sector electrico" false = true := by
  decide +kernel

/-- LD20 (F1 Subclase A): `ley-de-mineria:art-116` remite operativamente a Codificación de la Ley de Patrimonio Cultural (identidad real `"ley de patrimonio cultural"` ausente en 420 títulos; derogatoria en `ley-organica-de-cultura:disposicion-derogatoria-unica`). -/
theorem f5_LD20_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-mineria» 120 "art-116" «ley-organica-de-cultura» 215 "disposicion-derogatoria-unica" "ley de patrimonio cultural" false = true := by
  decide +kernel

/-- LD21 (F1 Subclase A): `ley-de-regimen-tributario-interno:art-55` remite operativamente a Ley Orgánica de Aduanas (identidad real `"ley organica de aduanas"` ausente en 420 títulos; derogatoria en `codigo-organico-de-la-produccion-comercio-e-inversiones:disposicion-derogatoria-unica`). -/
theorem f5_LD21_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-regimen-tributario-interno» 115 "art-55" «codigo-organico-de-la-produccion-comercio-e-inversiones» 354 "disposicion-derogatoria-unica" "ley organica de aduanas" false = true := by
  decide +kernel

/-- LD22 (F1 Subclase A): `codigo-civil:art-873` remite operativamente a Codificación de la Ley de Aguas (identidad real `"ley de aguas"` ausente en 420 títulos; derogatoria en `ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua:disposicion-derogatoria-novena`). -/
theorem f5_LD22_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-civil» 876 "art-873" «ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua» 185 "disposicion-derogatoria-novena" "ley de aguas" false = true := by
  decide +kernel

/-- LD23 (F1 Subclase A): `ley-de-organizacion-y-regimen-de-las-comunas:art-17` remite operativamente a Ley de Desarrollo Agrario (identidad real `"ley de desarrollo agrario"` ausente en 420 títulos; derogatoria en `ley-organica-de-tierras-rurales-y-territorios-ancestrales:disposicion-derogatoria-primera`). -/
theorem f5_LD23_certificado : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «ley-de-organizacion-y-regimen-de-las-comunas» 16 "art-17" «ley-organica-de-tierras-rurales-y-territorios-ancestrales» 174 "disposicion-derogatoria-primera" "ley de desarrollo agrario" false = true := by
  decide +kernel

/-- SR01 (F2 Subunidades 172): `ley-organica-de-educacion-superior:disposicion-general-decima-segunda-2` cita subunidades [1] ausentes en `ley-organica-de-educacion-superior:art-24` (activas en `art-30`). -/
theorem f5_SR01_certificado : esSubunidadRota5A «ley-organica-de-educacion-superior» 247 "disposicion-general-decima-segunda-2" «ley-organica-de-educacion-superior» 25 "art-24" «ley-organica-de-educacion-superior» 31 "art-30" [1] [] [1, 2, 3, 4, 5, 6] = true := by
  decide +kernel

/-- SR02 (F2 Subunidades 172): `ley-organica-de-las-personas-con-discapacidad:art-82` cita subunidades [1, 2, 3, 4, 5, 6, 7, 8] ausentes en `ley-organica-de-las-personas-con-discapacidad:art-99` (activas en `art-96`). -/
theorem f5_SR02_certificado : esSubunidadRota5A «ley-organica-de-las-personas-con-discapacidad» 81 "art-82" «ley-organica-de-las-personas-con-discapacidad» 98 "art-99" «ley-organica-de-las-personas-con-discapacidad» 95 "art-96" [1, 2, 3, 4, 5, 6, 7, 8] [] [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] = true := by
  decide +kernel

theorem f5_catalogo_longitud : catalogoFase5A.length = 25 := by
  decide

theorem f5_catalogo_ids_unicos : todosUnicosStr5 (catalogoFase5A.map (fun r => r.idHallazgo)) = true := by
  decide

theorem f5_catalogo_claves_unicas : todosUnicosStr5 (catalogoFase5A.map (fun r => r.claveNormaArt)) = true := by
  decide

theorem f5_sin_solape_ids_126 : sinSolapeStr5 (catalogoFase5A.map (fun r => r.idHallazgo)) idsHistoricos126 = true := by
  decide

theorem f5_desglose_frentes_suma_25 : (catalogoFase5A.filter (fun r => r.frente == "F1_LEYES_DEROGADAS")).length + (catalogoFase5A.filter (fun r => r.frente == "F2_SUBUNIDADES_172")).length + (catalogoFase5A.filter (fun r => r.frente == "F3_LP_IP_MO")).length = 25 := by
  decide

theorem f5_desglose_ld_23_sr_2_f3_0 : (catalogoFase5A.filter (fun r => r.frente == "F1_LEYES_DEROGADAS")).length = 23 ∧ (catalogoFase5A.filter (fun r => r.frente == "F2_SUBUNIDADES_172")).length = 2 ∧ (catalogoFase5A.filter (fun r => r.frente == "F3_LP_IP_MO")).length = 0 := by
  decide

theorem f5_total_acumulado_151 : totalErroresPrevios126 + catalogoFase5A.length = 151 := by
  decide

theorem f5_cola_172_claves_longitud : cola172Claves.length = 172 := by
  decide +kernel

theorem f5_cola_172_claves_unicas : estrictamenteOrdenadaStr5 cola172Claves = true := by
  decide +kernel

theorem f5_cola_172_depurada_completa : (depuracionCola172.map (fun p => p.2)).foldl (· + ·) 0 = cola172Claves.length := by
  decide

end LeyesEc.Fase5
