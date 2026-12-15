-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.Base5 — Predicados formales, registro 126/126 y frontera de confianza (Fase 5A)

## Frontera de confianza explícita Python + Z3 ↔ Kernel de Lean 4

1. **Verificado directamente en el kernel de Lean 4 (`decide +kernel`, sin pruebas incompletas ni axiomas adicionales):**
   - Desglose auditable y suma exacta de los `126` errores históricos previos (`erroresPreviosDesglose126`),
     longitud (`126`) y unicidad estricta de `idsHistoricos126`.
   - Inventario real de las `420` identidades normativas normalizadas (`titulosNormalizados420`),
     derivadas directamente de `titulo` en `corpus/normas.jsonl` (longitud `420`, estrictamente ordenadas
     y únicas), y ausencia en ese inventario real de las `19` identidades de leyes derogadas.
   - Existencia exacta y estado `.vigente` de cada unidad citante, unidad derogatoria, unidad sucesora
     y unidad destino/referencia de subunidades rotas directamente sobre `LeyesEc.Corpus.<shard>`.
   - Derivación en el propio kernel del techo numérico real `maxNumArtSimple5` de `LeyesEc.Corpus`
     (`maxNumArtSimple5 «codigo-organico-general-de-procesos» = 439`), más ausencia total de `"art-941"`
     (`LD01`) y `"art-466"` (`LD02`) sobre `«codigo-organico-general-de-procesos»`.
   - En `LD07`, verificación simultánea en kernel sobre `«codigo-organico-integral-penal»` de:
     (a) `art-296` en estado `.derogado`, (b) ausencia de prefijo `"art-296-"` en todas las unidades,
     y (c) `art-257` en estado `.vigente`.
   - En `SR01`–`SR02`, ausencia universal de los numerales solicitados en `activasDest` y presencia
     completa en `activasRef` (`esSubunidadRota5A` + `esSubunidadRota5A_sound`).
   - Materialización en kernel de las `172` claves canónicas exactas (`cola172Claves`) de la cola
     cruda de Fase 4A (longitud `172`, estrictamente únicas) y correspondencia exacta con la suma
     disjunta `depuracionCola172`.
   - Unicidad de identificadores y claves de Fase 5A, no-solape contra `idsHistoricos126`, suma
     `23 + 2 + 0 = 25`, y acumulado `126 + 25 = 151`.

2. **Validado determinísticamente en Python + Z3 5.5.0 sobre `corpus/articulos/*.jsonl` (externo al kernel):**
   - Extracción en vivo y verificación verbatim de citas operativas y de las 19 disposiciones derogatorias
     intra-corpus.
   - Escaneo de las 420/420 leyes buscando cláusulas generales de sustitución nominal (confirmando `0`
     cláusulas generales aplicables para las 16 citas de Subclase A).
   - Extracción en vivo de números citados desde el texto, conteo real de libros de `codigo-organico-integral-penal`
     (`3`) y lectura directa del campo `ruta` de `art-391`, `art-563`, `art-583` y `art-257` en el COIP.
   - Repetición en vivo del inventario crudo de Fase 4A (`87 INT_SUBUNIDAD + 85 EXT_SUBUNIDAD = 172`),
     parseo de `activasDest`/`activasRef` y resolución Z3 5.5.0 con cuantificación universal y mutaciones
     unitarias (incluyendo cobertura parcial `7/8` en `SR02`).
   - Deduplicación a nivel de clave `(norma, articulo_id)` contra los 126 hallazgos previos y cobertura
     efectiva `177/177` (0 entradas sin clave) de los descartes históricos.
-/

namespace LeyesEc.Fase5
open LeyesEc

/-- Registro estructurado de frontera de confianza para cada hallazgo certificado de Fase 5A. -/
structure RegistroEvidencia5A where
  idHallazgo : String
  frente : String
  claveNormaArt : String
  nucleoVerificadoEnKernel : String
  hechosExternosPythonZ3 : String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 126 errores certificados acumulados en Bloques 1–4D (`main` base `ef061fe9`). -/
def erroresPreviosDesglose126 : List (String × Nat) := [
  ("R01-R16", 16),
  ("D01-D02", 2),
  ("T06", 1),
  ("ET01-ET07", 7),
  ("LC01", 1),
  ("RC01-RC03", 3),
  ("CR01-CR05", 5),
  ("CI01-CI04", 4),
  ("DI01", 1),
  ("DD01-DD33", 33),
  ("CQ01-CQ04", 4),
  ("CD01-CD02", 2),
  ("CC01", 1),
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2)
]

/-- Suma derivada en kernel de los 126 errores previos certificados hasta Fase 4D. -/
def totalErroresPrevios126 : Nat :=
  (erroresPreviosDesglose126.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo de los 126 identificadores históricos certificados previos a Fase 5A. -/
def idsHistoricos126 : List String := [
  "CC01",
  "CD01",
  "CD02",
  "CI01",
  "CI02",
  "CI03",
  "CI04",
  "CQ01",
  "CQ02",
  "CQ03",
  "CQ04",
  "CR01",
  "CR02",
  "CR03",
  "CR04",
  "CR05",
  "D01",
  "D02",
  "DD01",
  "DD02",
  "DD03",
  "DD04",
  "DD05",
  "DD06",
  "DD07",
  "DD08",
  "DD09",
  "DD10",
  "DD11",
  "DD12",
  "DD13",
  "DD14",
  "DD15",
  "DD16",
  "DD17",
  "DD18",
  "DD19",
  "DD20",
  "DD21",
  "DD22",
  "DD23",
  "DD24",
  "DD25",
  "DD26",
  "DD27",
  "DD28",
  "DD29",
  "DD30",
  "DD31",
  "DD32",
  "DD33",
  "DI01",
  "EA01",
  "EA02",
  "EA03",
  "EA04",
  "EA05",
  "EA06",
  "EA07",
  "EA08",
  "EA09",
  "EA10",
  "EA11",
  "EA12",
  "EA13",
  "EA14",
  "EA15",
  "EA16",
  "EA17",
  "ET01",
  "ET02",
  "ET03",
  "ET04",
  "ET05",
  "ET06",
  "ET07",
  "IX01",
  "IX02",
  "LC01",
  "PC01",
  "PC02",
  "PL01",
  "PL02",
  "R01",
  "R02",
  "R03",
  "R04",
  "R05",
  "R06",
  "R07",
  "R08",
  "R09",
  "R10",
  "R11",
  "R12",
  "R13",
  "R14",
  "R15",
  "R16",
  "RC01",
  "RC02",
  "RC03",
  "RM01",
  "RM02",
  "RM03",
  "RM04",
  "RM05",
  "RM06",
  "RM07",
  "RM08",
  "RM09",
  "RM10",
  "RM11",
  "RM12",
  "RM13",
  "RM14",
  "RM15",
  "RM16",
  "RM17",
  "RM18",
  "RM19",
  "RM20",
  "RM21",
  "RM22",
  "RM23",
  "T06"
]

/-- Inventario completo y ordenado de los 420 títulos normalizados reales de `corpus/normas.jsonl`. -/
def titulosNormalizados420 : List String := [
  "codigo civil",
  "codigo de comercio",
  "codigo de la ninez y adolescencia",
  "codigo del trabajo",
  "codigo organico administrativo",
  "codigo organico de la economia social de los conocimientos creatividad e innovacion",
  "codigo organico de la funcion judicial",
  "codigo organico de la produccion comercio e inversiones",
  "codigo organico de las entidades de seguridad ciudadana y orden publico",
  "codigo organico de organizacion territorial autonomia y descentralizacion",
  "codigo organico de planificacion y finanzas publicas",
  "codigo organico del ambiente",
  "codigo organico general de procesos",
  "codigo organico integral penal",
  "codigo organico monetario y financiero",
  "codigo organico tributario",
  "constitucion de la republica del ecuador",
  "creacion del canton archidona",
  "creacion del canton atahualpa",
  "creacion del canton catamayo",
  "creacion del canton echeandia",
  "creacion del canton el triunfo",
  "creacion del canton huaquillas",
  "creacion del canton la troncal",
  "creacion del canton mira",
  "creacion del canton montalvo",
  "creacion del canton pedro carbo",
  "creacion del canton tosagua",
  "creacion del canton yantzaza",
  "declarase obligatoria para todo el pais la yodizacion de la sal p",
  "decreto ley de urgencia economica de creacion del impuesto redimible a las botellas plasticas no retornables",
  "ley constitutiva de la direccion de industria aeronautica de la f",
  "ley constitutiva del instituto nacional de investigaciones agropecuarias",
  "ley de amparo laboral de la mujer",
  "ley de aprovisionamiento y utilizacion de sangre y sus derivados",
  "ley de arbitraje y mediacion",
  "ley de armas municiones explosivos y materiales relacionados",
  "ley de camaras de comercio",
  "ley de camaras de mineria del ecuador",
  "ley de camaras provinciales de turismo y de su federacion nacional",
  "ley de centros agricolas camaras de agricultura y asociaciones de productores",
  "ley de comercio electronico firmas electronicas y mensajes de datos",
  "ley de companias",
  "ley de concurso preventivo",
  "ley de condonacion de tributos intereses de mora y multas por ob",
  "ley de condonacion del pago de los intereses normales y de mora d",
  "ley de control tributario y financiero",
  "ley de creacion de fondos de desarrollo gremial agropecuario",
  "ley de creacion de fondos para el desarrollo de la infancia",
  "ley de creacion de la casa de montalvo",
  "ley de creacion de la provincia de orellana",
  "ley de creacion de la provincia de santa elena",
  "ley de creacion de la provincia de santo domingo de los tsachilas",
  "ley de creacion de la provincia de sucumbios",
  "ley de creacion de la universidad bolivariana del ecuador",
  "ley de creacion de la universidad de investigacion de tecnologia",
  "ley de creacion de la universidad de las artes",
  "ley de creacion de la universidad de seguridad ciudadana y cienci",
  "ley de creacion de la universidad del rio udr",
  "ley de creacion de la universidad estatal amazonica",
  "ley de creacion de la universidad intercultural de las nacionalid",
  "ley de creacion de la universidad nacional de educacion unae",
  "ley de creacion de la universidad publica de santo domingo de los tsachilas",
  "ley de creacion de la universidad regional amazonica ikiam",
  "ley de creacion del canton alfredo baquerizo moreno",
  "ley de creacion del canton arajuno",
  "ley de creacion del canton atacames",
  "ley de creacion del canton balao",
  "ley de creacion del canton balsas",
  "ley de creacion del canton bolivar",
  "ley de creacion del canton buena fe",
  "ley de creacion del canton camilo ponce enriquez",
  "ley de creacion del canton carlos julio arosemena tola",
  "ley de creacion del canton centinela del condor",
  "ley de creacion del canton cevallos",
  "ley de creacion del canton chaguarpamba",
  "ley de creacion del canton chambo",
  "ley de creacion del canton chilla",
  "ley de creacion del canton chordeleg",
  "ley de creacion del canton colimes",
  "ley de creacion del canton cuyabeno",
  "ley de creacion del canton deleg",
  "ley de creacion del canton duran",
  "ley de creacion del canton el chaco",
  "ley de creacion del canton el pan en la provincia del azuay",
  "ley de creacion del canton el pangui",
  "ley de creacion del canton el tambo",
  "ley de creacion del canton flavio alfaro",
  "ley de creacion del canton general antonio elizalde",
  "ley de creacion del canton gonzalo pizarro",
  "ley de creacion del canton guachapala",
  "ley de creacion del canton huamboya",
  "ley de creacion del canton isidro ayora",
  "ley de creacion del canton jama",
  "ley de creacion del canton la concordia",
  "ley de creacion del canton la joya de los sachas",
  "ley de creacion del canton la mana",
  "ley de creacion del canton las naves",
  "ley de creacion del canton logrono",
  "ley de creacion del canton lomas de sargentillo",
  "ley de creacion del canton loreto",
  "ley de creacion del canton marcabeli",
  "ley de creacion del canton mocache",
  "ley de creacion del canton mocha",
  "ley de creacion del canton nabon",
  "ley de creacion del canton nangaritza",
  "ley de creacion del canton nobol",
  "ley de creacion del canton olmedo",
  "ley de creacion del canton olmedo provincia de loja",
  "ley de creacion del canton ona",
  "ley de creacion del canton pablo sexto",
  "ley de creacion del canton palanda",
  "ley de creacion del canton palestina",
  "ley de creacion del canton pallatanga",
  "ley de creacion del canton pedernales",
  "ley de creacion del canton pedro vicente maldonado",
  "ley de creacion del canton pichincha",
  "ley de creacion del canton pindal",
  "ley de creacion del canton playas",
  "ley de creacion del canton pucara",
  "ley de creacion del canton puerto lopez",
  "ley de creacion del canton puerto quito",
  "ley de creacion del canton quinsaloma",
  "ley de creacion del canton rioverde",
  "ley de creacion del canton san fernando",
  "ley de creacion del canton san juan bosco",
  "ley de creacion del canton san miguel de los bancos",
  "ley de creacion del canton san pedro de huaca",
  "ley de creacion del canton san vicente",
  "ley de creacion del canton santa clara",
  "ley de creacion del canton santa lucia",
  "ley de creacion del canton sevilla de oro",
  "ley de creacion del canton shushufindi central",
  "ley de creacion del canton sigchos",
  "ley de creacion del canton simon bolivar",
  "ley de creacion del canton suscal",
  "ley de creacion del canton taisha",
  "ley de creacion del canton tisaleo",
  "ley de creacion del canton tiwintza",
  "ley de creacion del canton valencia",
  "ley de creacion del comite de desarrollo integral de la provincia de bolivar",
  "ley de creacion del comite interinstitucional de lucha antituberculosa",
  "ley de creacion del fondo nacional de modernizacion y ampliacion de los ferrocarriles ecuatorianos",
  "ley de creacion del fondo nacional para la nutricion y proteccion de la poblacion infantil ecuatoriana",
  "ley de creacion del impuesto para la vivienda rural de interes social",
  "ley de creacion del instituto ecuatoriano forestal y de areas naturales y de vida silvestre inefan",
  "ley de creacion del servicio de rentas internas",
  "ley de cuentas de menores beneficiarios del iess",
  "ley de defensa contra incendios",
  "ley de defensa de los profesionales en nutricion y dietetica",
  "ley de defensa del artesano",
  "ley de defensa profesional de graduados en pedagogia",
  "ley de defensa profesional de medicos veterinarios",
  "ley de defensa profesional de odontologos y mecanicos dentales",
  "ley de defensa y desarrollo del trabajador autonomo y del comerciante minorista",
  "ley de derechos consulares",
  "ley de derechos y amparo al paciente",
  "ley de desarrollo de puerto bolivar",
  "ley de desarrollo del puerto de manta",
  "ley de division territorial de la republica",
  "ley de donantes voluntarios de sangre",
  "ley de ejercicio profesional de la ingenieria civil",
  "ley de ejercicio profesional de las enfermeras y enfermeros del ecuador",
  "ley de ejercicio profesional de los artistas plasticos del ecuador",
  "ley de ejercicio profesional de los choferes profesionales",
  "ley de ejercicio profesional de los doctores y profesionales en quimica y farmacia bioquimica y farmacia quimico en alimentos bioquimico clinico y quimico del ecuador",
  "ley de ejercicio profesional de los medicos anestesiologos",
  "ley de ejercicio profesional de los tecnologos medicos",
  "ley de empresas unipersonales de responsabilidad limitada",
  "ley de escalafon para medicos",
  "ley de escalafon y sueldos de los administradores profesionales del ecuador",
  "ley de escalafon y sueldos de los arquitectos del ecuador",
  "ley de escalafon y sueldos de los economistas y doctores en ciencias economicas del ecuador",
  "ley de escalafon y sueldos de los ingenieros civiles del ecuador",
  "ley de escalafon y sueldos de los ingenieros en geologia minas y petroleos",
  "ley de escalafon y sueldos de los ingenieros quimicos del ecuador",
  "ley de escalafon y sueldos del periodista profesional",
  "ley de extension del seguro social campesino",
  "ley de facilitacion de las exportaciones y del transporte acuatico",
  "ley de financiamiento de las centrales sindicales",
  "ley de fomento apoyo y proteccion a la lactancia materna",
  "ley de fomento de energias no convencionales",
  "ley de fomento del libro",
  "ley de forestacion y reforestacion de la provincia de loja",
  "ley de fortalecimiento y desarrollo del transporte acuatico y actividades conexas",
  "ley de fortalecimiento y sostenibilidad crediticia",
  "ley de gracia",
  "ley de hidrocarburos",
  "ley de incentivos tributarios por la conservacion de las areas historicas de quito",
  "ley de incremento de las pensiones jubilares del instituto ecuatoriano de seguridad social iess",
  "ley de incremento de rentas para la junta de recursos hidraulicos de los cantones jipijapa pajan y puerto lopez",
  "ley de inquilinato",
  "ley de jubilacion especial de los trabajadores de la industria del cemento",
  "ley de la biblioteca ecuatoriana aurelio espinosa polit",
  "ley de la bienal internacional de pintura",
  "ley de la camara nacional de acuacultura",
  "ley de la camara nacional de pesqueria",
  "ley de la cartografia nacional",
  "ley de la comision de control civico de la corrupcion",
  "ley de las camaras de la construccion",
  "ley de legalizacion de la tenencia de tierras a favor de los moradores y posesionarios de predios que se encuentran dentro de la circunscripcion territorial de los cantones guayaquil samborondon y el triunfo",
  "ley de legalizacion de terrenos a favor de los moradores y posesionarios de los predios que se encuentran ubicados dentro de la jurisdiccion del canton huaquillas",
  "ley de los administradores profesionales del ecuador",
  "ley de los corredores de bienes raices",
  "ley de maternidad gratuita y atencion a la infancia",
  "ley de mineria",
  "ley de organizacion y regimen de las comunas",
  "ley de pasantias en el sector empresarial",
  "ley de prevencion proteccion y atencion integral de las personas que padecen diabetes",
  "ley de produccion importacion comercializacion y expendio de medicamentos genericos de uso humano",
  "ley de promocion y auspicio de los encuentros sobre literatura ecuatoriana",
  "ley de propiedad horizontal",
  "ley de proteccion e inmunidad de la comision de la verdad",
  "ley de proteccion y conservacion del camino del inca",
  "ley de reconocimiento a los heroes y heroinas nacionales",
  "ley de reconocimiento publico del estado en las areas cultural cientifica y deportiva",
  "ley de reduccion de penas a favor de los encarcelados por motivo del ano jubilar 2000",
  "ley de reforma tributaria",
  "ley de regimen de maquila",
  "ley de regimen para el distrito metropolitano de quito",
  "ley de regimen tributario interno",
  "ley de registro",
  "ley de regulacion de la produccion y comercializacion de combustibles en el ecuador",
  "ley de regulacion del costo maximo efectivo del credito",
  "ley de seguridad publica y del estado",
  "ley de seguridad social",
  "ley de seguridad social de la policia nacional",
  "ley de seguridad social de las fuerzas armadas",
  "ley de servicio militar obligatorio en las fuerzas armadas nacionales",
  "ley de situacion militar y ascenso",
  "ley de situacion policial y ascensos de la policia civil nacional",
  "ley de turismo",
  "ley de ventas por sorteo",
  "ley del banco del instituto ecuatoriano de seguridad social",
  "ley del futbolista profesional",
  "ley del impuesto adicional del uno por mil sobre los predios urbanos para el fondo nacional de medicina rural y para construccion y equipamiento de hospitales ley no 69 17",
  "ley del instituto nacional de meteorologia e hidrologia",
  "ley del instituto oceanografico de la armada",
  "ley del libro",
  "ley del registro unico de contribuyentes",
  "ley del servicio de cesantia de la policia nacional",
  "ley del sistema ecuatoriano de la calidad",
  "ley del sistema nacional de archivos",
  "ley en beneficio de las instituciones educativas fiscales del pais",
  "ley especial de electrificacion rural y urbano marginal",
  "ley especial de gratitud y reconocimiento nacional a los combatientes del conflicto belico de 1995",
  "ley especial de reestructuracion del programa de vivienda de interes social un solo toque",
  "ley especial en favor de los damnificados por el fenomeno del nino",
  "ley especial mediante la cual el estado ecuatoriano asume las deudas internas y externas de la empresa cantonal de agua potable y alcantarillado de guayaquil ecapag y que regula las indemnizaciones que recibiran los trabajadores que no continuen sus relaciones laborales con la empresa",
  "ley especial para la construccion del museo del banco central del ecuador en la ciudad de guayaquil",
  "ley especial que asigna recursos adicionales al fondo de desarrollo para la infancia",
  "ley especial que reincorpora al personal de la ex policia militar aduanera al servicio de vigilancia aduanera",
  "ley general de los servicios postales",
  "ley no 105 remuneracion de los maestros a efectos del pago de decimotercero y cuarto sueldos y derecho a estos de los servidores publicos",
  "ley notarial",
  "ley organica contra la trata de personas y el trafico ilicito de migrantes",
  "ley organica de acompanamiento y reparacion transformadora e integral a hijas hijos madres padres y demas familiares de victimas de femicidio y otras muertes violentas por razones de genero",
  "ley organica de actuacion en casos de personas desaparecidas y extraviadas",
  "ley organica de agrobiodiversidad semillas y fomento de la agricultura sustentable",
  "ley organica de alimentacion escolar",
  "ley organica de apoyo humanitario para combatir la crisis sanitaria derivada del covid 19",
  "ley organica de aviacion civil",
  "ley organica de carrera sanitaria",
  "ley organica de competitividad energetica",
  "ley organica de comunicacion",
  "ley organica de cooperacion entre el estado ecuatoriano y la corte penal internacional",
  "ley organica de cuidados paliativos",
  "ley organica de cultura",
  "ley organica de defensa del consumidor",
  "ley organica de desarrollo fronterizo",
  "ley organica de donacion y trasplante de organos tejidos y celulas",
  "ley organica de economia circular inclusiva",
  "ley organica de educacion financiera",
  "ley organica de educacion intercultural",
  "ley organica de educacion superior",
  "ley organica de eficiencia economica y generacion de empleo",
  "ley organica de eficiencia energetica",
  "ley organica de emprendimiento e innovacion",
  "ley organica de empresas publicas",
  "ley organica de extincion de dominio",
  "ley organica de extincion de las universidades y escuelas politecnicas suspendidas por el concejo de evaluacion acreditacion y aseguramiento de la calidad de la educacion superior ceaaces y mecanismos para asegurar la eficiencia en la distribucion y uso de recursos publicos en el sistema de educacion superior",
  "ley organica de extradicion",
  "ley organica de garantias jurisdiccionales y control constitucional",
  "ley organica de gestion de la identidad y datos civiles",
  "ley organica de gobernanza del espacio marino costero",
  "ley organica de hogares de proteccion social",
  "ley organica de incentivos a la produccion y prevencion del fraude fiscal",
  "ley organica de incentivos para asociaciones publico privadas y la inversion extranjera",
  "ley organica de inteligencia",
  "ley organica de la contraloria general del estado",
  "ley organica de la defensa nacional",
  "ley organica de la defensoria del pueblo",
  "ley organica de la defensoria publica",
  "ley organica de la economia popular y solidaria y del sector financiero popular y solidario",
  "ley organica de la funcion de transparencia y control social",
  "ley organica de la funcion legislativa",
  "ley organica de la primera infancia",
  "ley organica de la procuraduria general del estado",
  "ley organica de las juventudes",
  "ley organica de las personas adultas mayores",
  "ley organica de las personas con discapacidad",
  "ley organica de los consejos nacionales para la igualdad",
  "ley organica de movilidad humana",
  "ley organica de navegacion gestion de la seguridad y proteccion maritima y fluvial en los espacios acuaticos",
  "ley organica de ordenamiento territorial uso y gestion de suelo",
  "ley organica de pagos en plazos justos primero las mypes",
  "ley organica de participacion ciudadana",
  "ley organica de personal y disciplina de las fuerzas armadas",
  "ley organica de prevencion deteccion y combate del delito de lavado de activos y de la financiacion de otros delitos",
  "ley organica de prevencion integral del fenomeno socio economico de las drogas y de regulacion y control del uso de sustancias catalogadas sujetas a fiscalizacion",
  "ley organica de prevencion y sancion de la violencia en el deporte",
  "ley organica de promocion prevencion y atencion psicosocial para ninas ninos y adolescentes",
  "ley organica de proteccion de datos personales",
  "ley organica de recursos hidricos usos y aprovechamiento del agua",
  "ley organica de redistribucion de los ingresos para el gasto social",
  "ley organica de regimen especial de la provincia de galapagos",
  "ley organica de regulacion contra la competencia desleal",
  "ley organica de regulacion y control del poder de mercado",
  "ley organica de remision de intereses multas y recargos",
  "ley organica de salud",
  "ley organica de salud mental",
  "ley organica de sanidad agropecuaria",
  "ley organica de simplificacion y progresividad tributaria",
  "ley organica de solidaridad y de corresponsabilidad ciudadana para la reconstruccion y reactivacion de las zonas afectadas por el terremoto de 16 de abril de 2016",
  "ley organica de telecomunicaciones",
  "ley organica de tierras rurales y territorios ancestrales",
  "ley organica de transparencia social",
  "ley organica de transparencia y acceso a la informacion publica",
  "ley organica de transporte terrestre transito y seguridad vial",
  "ley organica de vigilancia y seguridad privada",
  "ley organica de vivienda de interes social",
  "ley organica del consejo de participacion ciudadana y control social",
  "ley organica del deporte la educacion fisica y la recreacion",
  "ley organica del derecho al cuidado humano",
  "ley organica del regimen de la soberania alimentaria",
  "ley organica del servicio exterior",
  "ley organica del servicio publico",
  "ley organica del servicio publico de energia electrica",
  "ley organica del sistema nacional de contratacion publica",
  "ley organica del sistema nacional de infraestructura vial del transporte terrestre",
  "ley organica del sistema nacional de registros publicos",
  "ley organica del sistema nacional de salud",
  "ley organica electoral y de organizaciones politicas de la republica del ecuador",
  "ley organica integral para prevenir y erradicar la violencia contra las mujeres",
  "ley organica para control del espacio aereo nacional",
  "ley organica para el ahorro y la monetizacion de recursos economicos para el financiamiento de la lucha contra la corrupcion",
  "ley organica para el alivio financiero y el fortalecimiento economico de las generaciones en el ecuador",
  "ley organica para el cierre de la crisis bancaria de 1999",
  "ley organica para el desarrollo de la acuicultura y pesca",
  "ley organica para el desarrollo economico y sostenibilidad fiscal tras la pandemia covid 19",
  "ley organica para el desarrollo regulacion y control de los servicios financieros tecnologicos ley fintech",
  "ley organica para el equilibrio de las finanzas publicas",
  "ley organica para el fomento productivo atraccion de inversiones generacion de empleo y estabilidad y equilibrio fiscal",
  "ley organica para el fortalecimiento de la ciberseguridad",
  "ley organica para el fortalecimiento de las actividades turisticas y fomento del empleo",
  "ley organica para el fortalecimiento de las areas protegidas",
  "ley organica para el fortalecimiento de los sectores estrategicos de mineria y energia",
  "ley organica para enfrentar el conflicto armado interno la crisis social y economica",
  "ley organica para fomentar la produccion comercializacion industrializacion consumo y fijacion del precio de la leche y sus derivados",
  "ley organica para impulsar la economia de las mujeres emprendedoras del ecuador",
  "ley organica para impulsar la economia violeta",
  "ley organica para impulsar la iniciativa privada en la generacion de energias calificada como urgente en materia economica",
  "ley organica para la accion voluntaria",
  "ley organica para la aplicacion de la consulta popular efectuada el 19 de febrero de 2017",
  "ley organica para la atencion integral del cancer",
  "ley organica para la defensa y desarrollo de la economia familiar campesina",
  "ley organica para la gestion integral del riesgo de desastres",
  "ley organica para la igualdad salarial entre mujeres y hombres",
  "ley organica para la institucionalizacion del festival internacional de artes vivas de loja como espacio de encuentro y fomento de las expresiones culturales e identidad del ecuador",
  "ley organica para la justicia laboral y reconocimiento del trabajo en el hogar",
  "ley organica para la optimizacion y eficiencia de tramites administrativos",
  "ley organica para la planificacion y desarrollo integral de la circunscripcion territorial especial amazonica",
  "ley organica para la racionalizacion reutilizacion y reduccion de plasticos de un solo uso",
  "ley organica para la reactivacion de la economia fortalecimiento de la dolarizacion y modernizacion de la gestion financiera",
  "ley organica para la reactivacion economica a traves del fortalecimiento de la vinculacion del sector economico productivo con la educacion",
  "ley organica para la reactivacion economica de las provincias de esmeraldas y manabi",
  "ley organica para la reestructuracion de las deudas de la banca publica banca cerrada y gestion del sistema financiero nacional y regimen de valores",
  "ley organica para la regulacion de los creditos para vivienda y vehiculos",
  "ley organica para la regulacion y control del tabaco",
  "ley organica para la transformacion digital y audiovisual",
  "ley organica para prevenir y erradicar la malnutricion en el ecuador",
  "ley organica que regula a las companias que financien servicios de atencion integral de salud prepagada y a las de seguros que oferten cobertura de seguros de asistencia medica",
  "ley organica que regula el apoyo complementario y subsidiario de las fuerzas armadas a la policia nacional de conformidad con lo previsto en el articulo 158 de la constitucion de la republica del ecuador",
  "ley organica que regula el uso legitimo de la fuerza",
  "ley organica que regula la interrupcion voluntaria del embarazo para ninas adolescentes y mujeres en caso de violacion",
  "ley organica reformatoria a varias leyes respecto de la discriminacion por edad en el sistema laboral",
  "ley para el fortalecimiento de las fuerzas armadas y policia nacional",
  "ley para el fortalecimiento y desarrollo de la produccion comercializacion extraccion exportacion e industrializacion de la palma aceitera y sus derivados",
  "ley para el manejo integrado del sistema poza honda y de la cuenca del rio portoviejo",
  "ley para el pago mensual del fondo de reserva y regimen solidario de cesantia por parte del estado",
  "ley para estimular y controlar la produccion y comercializacion del banano platano barraganete y otras musaceas afines destinadas a la exportacion",
  "ley para formulacion fabricacion importacion comercializacion y empleo de plaguicidas y productos afines de uso agricola",
  "ley para la concesion de la loteria del futbol",
  "ley para la constitucion de gravamenes y derechos tendientes a obras de electrificacion",
  "ley para la construccion y mantenimiento de obras publicas como autopistas puentes tuneles estacionamientos similares y la de transporte colectivo urbano mediante contrato de concesion de obra publica",
  "ley para la creacion del canton borbon en la provincia de esmeraldas",
  "ley para la creacion del canton sevilla don bosco en la provincia de morona santiago",
  "ley para la fijacion de limites territoriales internos",
  "ley para la presentacion y control de las declaraciones patrimoniales juradas",
  "ley para la prevencion y asistencia integral del vih sida",
  "ley para la reforma de las finanzas publicas",
  "ley para la reparacion de las victimas y la judicializacion de graves violaciones de derechos humanos y delitos de lesa humanidad ocurridos en el ecuador entre el 4 de octubre de 1983 y el 31 de diciembre de 2008",
  "ley para la transformacion economica del ecuador trole i",
  "ley para prevenir y reducir la perdida y el desperdicio de alimentos y mitigar el hambre de las personas en situacion de vulnerabilidad alimentaria",
  "ley que crea el fondo de ayuda emergente para la rehabilitacion socio economica y reconstruccion de la provincia de cotopaxi",
  "ley que crea el fondo de desarrollo de las provincias de la region amazonica",
  "ley que crea el fondo permanente de desarrollo universitario y politecnico fopedeupo",
  "ley que crea el instituto de criminologia",
  "ley que crea una compensacion para los educadores nocturnos que se separen voluntariamente de sus puestos",
  "ley que favorece a la poblacion y sectores turistico artesanal comercial agricola avicola pecuario y ganadero de las zonas de influencia del volcan tungurahua",
  "ley que fija bonificacion para los educadores comunitarios",
  "ley que fija el limite territorial entre las provincias del guayas y manabi en la zona denominada manga del cura",
  "ley que fija el limite territorial entre las provincias esmeraldas e imbabura en la zona denominada las golondrinas",
  "ley que garantiza el abastecimiento permanente de vacunas e insumos para el programa ampliado de inmunizacion pai",
  "ley reformatoria para la equidad tributaria en el ecuador",
  "ley sobre el uso y proteccion del emblema de la cruz roja y de la media luna roja",
  "ley sobre inmunidades privilegios y franquicias diplomaticas consulares y de los organismos internacionales",
  "ley sustitutiva a la ley de creacion del fondo de vialidad para la provincia de loja fondvial",
  "ley sustitutiva a la ley de ejercicio profesional de los economistas y doctores en ciencias economicas",
  "ley sustitutiva del centro de reconversion economica del azuay canar y morona santiago crea"
]

/-- Verifica unicidad estricta de cadenas en una lista. -/
def todosUnicosStr5 : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && todosUnicosStr5 xs

/-- Verifica que una lista de cadenas es estrictamente creciente en bytes UTF-8 (implica unicidad en `O(n)`). -/
def estrictamenteOrdenadaStr5 (xs : List String) : Bool :=
  LeyesEc.estrictamenteOrdenadaStr xs

/-- Verifica que dos listas de cadenas sean completamente disjuntas (0 solape). -/
def sinSolapeStr5 (xs ys : List String) : Bool :=
  xs.all (fun x => !(ys.contains x))

/-- Parsea una lista no vacía de dígitos ASCII decimales a `Nat`. -/
def parseDigitosNat5 : List Char → Nat → Option Nat
  | [], acc      => some acc
  | c :: rs, acc =>
      if '0' ≤ c && c ≤ '9' then
        parseDigitosNat5 rs (acc * 10 + (c.toNat - '0'.toNat))
      else
        none

/-- Extrae el número `k` de un identificador de artículo simple `"art-<k>"` (solo dígitos). -/
def numArtSimple5 (id : String) : Option Nat :=
  match id.toList with
  | 'a' :: 'r' :: 't' :: '-' :: d :: rs => parseDigitosNat5 (d :: rs) 0
  | _                                   => none

/-- Deriva directamente en el kernel el máximo número de artículo simple `"art-<k>"` en `n`. -/
def maxNumArtSimple5 (n : Norma) : Nat :=
  n.unidades.foldl (fun mx u =>
    match numArtSimple5 u.id with
    | some k => if k > mx then k else mx
    | none   => mx) 0

/-- Mutador local fiel: altera exclusivamente el `estado` de la unidad `idObj` en `n`. -/
def mutarEstadoUnidad5 (n : Norma) (idObj : String) (nuevoEst : EstadoUnidad) : Norma :=
  { n with unidades := n.unidades.map (fun u => if u.id == idObj then { u with estado := nuevoEst } else u) }

/-- Mutador local fiel: añade una unidad adicional a `n` preservando todas las demás. -/
def agregarUnidad5 (n : Norma) (idNueva : String) (est : EstadoUnidad) : Norma :=
  { n with unidades := n.unidades ++ [{ id := idNueva, estado := est }] }

/-- Mutador local fiel: reincorpora una identidad normativa al inventario real de 420 títulos. -/
def reincorporarIdentidad420 (identidadNorm : String) : List String :=
  identidadNorm :: titulosNormalizados420

/-- Verifica que la unidad en posición `idx` de `n` tiene exactamente `idEsperado` y estado `.vigente`. -/
def unidadVigenteEn5 (n : Norma) (idx : Nat) (idEsperado : String) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == idEsperado) && (u.estado == .vigente)
  | none   => false

/-- Verifica que la unidad en posición `idx` de `n` tiene `idEsperado` y estado inactivo `est`. -/
def unidadInactivaEn5 (n : Norma) (idx : Nat) (idEsperado : String) (est : EstadoUnidad) : Bool :=
  match n.unidades[idx]? with
  | some u =>
      (u.id == idEsperado) && (u.estado == est) &&
      ((est == .derogado) || (est == .inconstitucional))
  | none   => false

/-- Verdadero si ninguna unidad del corpus de `n` posee el identificador `idBuscado`. -/
def unidadAusenteEn5 (n : Norma) (idBuscado : String) : Bool :=
  n.unidades.all (fun u => !(u.id == idBuscado))

/-- Verdadero si `pref` es prefijo de `xs` (recursión estructural pura, reducible en `decide` y kernel). -/
def esPrefijoChars5 : List Char → List Char → Bool
  | [], _             => true
  | _ :: _, []        => false
  | a :: as, b :: bs  => (a == b) && esPrefijoChars5 as bs

/-- Verdadero si ninguna unidad del corpus de `n` comienza con el prefijo `prefijo`. -/
def sinPrefijoUnidad5 (n : Norma) (prefijo : String) : Bool :=
  let prefChars := prefijo.toList
  n.unidades.all (fun u => !(esPrefijoChars5 prefChars u.id.toList))

/-- Verifica que una identidad normativa real normalizada no figura en `inventarioTitulos`. -/
def leyDerogadaAusenteDeLista5 (inventarioTitulos : List String) (identidadNorm : String) : Bool :=
  !(inventarioTitulos.contains identidadNorm)

/-- Verifica que una identidad normativa real normalizada no figura en los 420 títulos vigentes. -/
def leyDerogadaAusenteDe420 (identidadNorm : String) : Bool :=
  leyDerogadaAusenteDeLista5 titulosNormalizados420 identidadNorm

/-- Predicado de Frente 1 (Subclase A): cita vigente operativa a ley derogada íntegramente
    con derogatoria `.vigente` en el corpus, identidad real normalizada ausente en `inventarioTitulos`
    y 0 cláusulas generales de sustitución nominal en las 420 leyes. -/
def esCitaLeyDerogadaSinSust5
    (inventarioTitulos : List String)
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String) (tieneSustGeneral420 : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  leyDerogadaAusenteDeLista5 inventarioTitulos identidadNorm &&
  (!tieneSustGeneral420)

/-- Predicado de Frente 1 (Subclase B1 — artículo inexistente en sucesor): deriva `maxNumArtSimple5 nSucesor`
    directamente en el kernel sobre `LeyesEc.Corpus`, comprueba identidad `nDerog.slug == nSucesor.slug`,
    ausencia exacta de `idArtSucesor` y desborde `valorCitado > maxNumArtSimple5 nSucesor`. -/
def esCitaDerogadaArtInexistenteSucesor5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma) (idArtSucesor : String)
    (valorCitado : Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadAusenteEn5 nSucesor idArtSucesor &&
  (valorCitado > maxNumArtSimple5 nSucesor)

/-- Predicado de Frente 1 (Subclase B2 — libro inexistente en sucesor): ancla `nSucesor` en el kernel
    (`nDerog.slug == nSucesor.slug`) y verifica `libroCitado > librosSucesor` (conteo extraído de `ruta`). -/
def esCitaDerogadaLibroInexistente5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma)
    (libroCitado librosSucesor : Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  (libroCitado > librosSucesor)

/-- Predicado de Frente 1 (Subclase B3 — ruta incompatible en sucesor): el artículo homónimo existe
    y está `.vigente` en `nSucesor`, pero sus atributos de ruta (`sucesorEsLibroPrimero`, `sucesorEsTransito`)
    violan los requisitos funcionales de la cita (`requiereLibroPrimero`, `excluyeTransito`). -/
def esCitaDerogadaRutaIncompatible5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma) (idxSuc : Nat) (idSuc : String)
    (sucesorEsLibroPrimero sucesorEsTransito requiereLibroPrimero excluyeTransito : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadVigenteEn5 nSucesor idxSuc idSuc &&
  !(((!requiereLibroPrimero) || sucesorEsLibroPrimero) && ((!excluyeTransito) || (!sucesorEsTransito)))

/-- Predicado de Frente 1 (Subclase B4 — controles separados COIP 296 y 257, caso `LD07`):
    verifica en kernel sobre `nSucesor` que `art-296` está `.derogado`, no existen unidades `"art-296-"`,
    `art-257` está `.vigente` y su materia real (ambiental) contradice el requerimiento no ambiental. -/
def esCitaDerogadaCoip296y257_5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma)
    (idx296 : Nat) (id296 prefijoInnum : String)
    (idx257 : Nat) (id257 : String)
    (art257EsAmbiental requiereNoAmbiental : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadInactivaEn5 nSucesor idx296 id296 .derogado &&
  sinPrefijoUnidad5 nSucesor prefijoInnum &&
  unidadVigenteEn5 nSucesor idx257 id257 &&
  (art257EsAmbiental && requiereNoAmbiental)

/-- Predicado de Frente 2 (`SR01`–`SR02`): remisión vigente a subunidad(es) ausentes en destino vigente,
    con cobertura universal verificada sobre el artículo de referencia sano `nRef`. -/
def esSubunidadRota5A
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (solicitados activasDest activasRef : List Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDest idxDest idDest &&
  unidadVigenteEn5 nRef idxRef idRef &&
  !(solicitados.isEmpty) &&
  solicitados.all (fun k => !(activasDest.contains k)) &&
  solicitados.all (fun k => activasRef.contains k)

theorem f5_previos_126_suma : totalErroresPrevios126 = 126 := by
  decide

theorem f5_ids_126_longitud : idsHistoricos126.length = 126 := by
  decide

theorem f5_ids_126_unicos : estrictamenteOrdenadaStr5 idsHistoricos126 = true := by
  decide +kernel

theorem f5_titulos_420_longitud : titulosNormalizados420.length = 420 := by
  decide +kernel

theorem f5_titulos_420_unicos : estrictamenteOrdenadaStr5 titulosNormalizados420 = true := by
  decide +kernel

theorem mutarEstadoUnidad5_preserva_slug (n : Norma) (idObj : String) (e : EstadoUnidad) :
    (mutarEstadoUnidad5 n idObj e).slug = n.slug := rfl

theorem agregarUnidad5_preserva_slug (n : Norma) (idNueva : String) (e : EstadoUnidad) :
    (agregarUnidad5 n idNueva e).slug = n.slug := rfl

theorem leyDerogadaAusenteDeLista5_reincorporar_false (identidadNorm : String) :
    leyDerogadaAusenteDeLista5 (reincorporarIdentidad420 identidadNorm) identidadNorm = false := by
  simp [leyDerogadaAusenteDeLista5, reincorporarIdentidad420]

/-- Corrección proposicional de `esSubunidadRota5A`: si el predicado es verdadero, ningún
    elemento solicitado pertenece a `activasDest` y todos pertenecen a `activasRef`. -/
theorem esSubunidadRota5A_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (solicitados activasDest activasRef : List Nat)
    (h : esSubunidadRota5A nOrig idxOrig idOrig nDest idxDest idDest nRef idxRef idRef solicitados activasDest activasRef = true) :
    (∀ k ∈ solicitados, activasDest.contains k = false) ∧
    (∀ k ∈ solicitados, activasRef.contains k = true) := by
  unfold esSubunidadRota5A at h
  simp only [Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true] at h
  constructor
  · intro k hk
    exact h.1.2 k hk
  · intro k hk
    exact h.2 k hk

end LeyesEc.Fase5
