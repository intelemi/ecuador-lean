-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Integridad
open LeyesEc

/- Reformadoras:
  0 = Código Orgánico General de Procesos (2011-11-01)
  1 = Código Orgánico Integral Penal (2013-07-17)
  2 = Código Orgánico Integral Penal (2014-02-10)
  3 = Ley Orgánica de Educación Intercultural (2020-07-24)
  4 = Ley Orgánica de la Defensoría del Pueblo (2019-05-06)
  5 = codigo-organico-administrativo · Código Orgánico Administrativo
  6 = codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion · Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación
  7 = codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico · Código Orgánico de las Entidades de Seguridad Ciudadana y Orden Público
  8 = codigo-organico-de-planificacion-y-finanzas-publicas · Código Orgánico de Planificación y Finanzas Públicas
  9 = codigo-organico-del-ambiente · Código Orgánico del Ambiente
  10 = codigo-organico-general-de-procesos · Código Orgánico General de Procesos
  11 = codigo-organico-integral-penal · Código Orgánico Integral Penal
  12 = codigo-organico-monetario-y-financiero · Código Orgánico Monetario y Financiero
  13 = ley-de-regimen-de-maquila · Ley de Régimen de Maquila
  14 = ley-del-sistema-nacional-de-registro-de-datos-publicos · Ley Orgánica del Sistema Nacional de Registros Públicos
  15 = ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes · Ley Orgánica contra la Trata de Personas y el Tráfico Ilícito de Migrantes
  16 = ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero · Ley Orgánica de Acompañamiento y Reparación Transformadora e Integral a Hijas, Hijos, Madres, Padres y demás Familiares de Víctimas de Femicidio y Otras Muertes Violentas por Razones de Género
  17 = ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex · Ley Orgánica de Actuación en Casos de Personas Desaparecidas y Extraviadas
  18 = ley-organica-de-aviacion-civil · Ley Orgánica de Aviación Civil
  19 = ley-organica-de-carrera-sanitaria · Ley Orgánica de Carrera Sanitaria
  20 = ley-organica-de-competitividad-energetica · Ley Orgánica de Competitividad Energética
  21 = ley-organica-de-cultura · Ley Orgánica de Cultura
  22 = ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas · Ley Orgánica de Donación y Trasplante de Órganos, Tejidos y Células
  23 = ley-organica-de-educacion-financiera · Ley Orgánica de Educación Financiera
  24 = ley-organica-de-educacion-intercultural · Ley Orgánica de Educación Intercultural
  25 = ley-organica-de-eficiencia-economica-y-generacion-de-empleo · Ley Orgánica de Eficiencia Económica y Generación de Empleo
  26 = ley-organica-de-eficiencia-energetica · Ley Orgánica de Eficiencia Energética
  27 = ley-organica-de-emprendimiento-e-innovacion · Ley Orgánica de Emprendimiento e Innovación
  28 = ley-organica-de-empresas-publicas · Ley Orgánica de Empresas Públicas
  29 = ley-organica-de-extincion-de-dominio · Ley Orgánica de Extinción de Dominio
  30 = ley-organica-de-extincion-de-universidades-y-escuelas-politecnica · Ley Orgánica de Extinción de las Universidades y Escuelas Politécnicas Suspendidas por el Concejo de Evaluación, Acreditación y Aseguramiento de la Calidad de la Educación Superior (CEAACES) y Mecanismos para Asegurar la Eficiencia en la Distribución y Uso de Recursos Públicos en el Sistema de Educación Superior
  31 = ley-organica-de-extradicion · Ley Orgánica de Extradición
  32 = ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera · Ley Orgánica de Incentivos para Asociaciones Público-Privadas y la Inversión Extranjera
  33 = ley-organica-de-inteligencia · Ley Orgánica de Inteligencia
  34 = ley-organica-de-juventudes · Ley Orgánica de las Juventudes
  35 = ley-organica-de-la-contraloria-general-del-estado · Ley Orgánica de la Contraloría General del Estado
  36 = ley-organica-de-la-defensoria-del-pueblo · Ley Orgánica de la Defensoría del Pueblo
  37 = ley-organica-de-la-defensoria-publica · Ley Orgánica de la Defensoría Pública
  38 = ley-organica-de-los-consejos-nacionales-para-la-igualdad · Ley Orgánica de los Consejos Nacionales para la Igualdad
  39 = ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo · Ley Orgánica de Ordenamiento Territorial, Uso y Gestión de Suelo
  40 = ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos · Ley Orgánica de Prevención, Detección y Combate del Delito de Lavado de Activos y de la Financiación de Otros Delitos
  41 = ley-organica-de-prevencion-integral-del-fenomeno-socio-economico · Ley Orgánica de Prevención Integral del Fenómeno Socio Económico de las Drogas y de Regulación y Control del Uso de Sustancias Catalogadas Sujetas a Fiscalización
  42 = ley-organica-de-proteccion-de-datos-personales · Ley Orgánica de Protección de Datos Personales
  43 = ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci · Ley Orgánica de Redistribución de los Ingresos para el Gasto Social
  44 = ley-organica-de-regimen-especial-de-la-provincia-de-galapagos · Ley Orgánica de Régimen Especial de la Provincia de Galápagos
  45 = ley-organica-de-regulacion-contra-la-competencia-desleal · Ley Orgánica de Regulación contra la Competencia Desleal
  46 = ley-organica-de-regulacion-y-control-del-poder-de-mercado · Ley Orgánica de Regulación y Control del Poder de Mercado
  47 = ley-organica-de-remision-de-intereses-multas-y-recargos · Ley Orgánica de Remisión de Intereses, Multas y Recargos
  48 = ley-organica-de-salud-mental · Ley Orgánica de Salud Mental
  49 = ley-organica-de-simplificacion-y-progresividad-tributaria · Ley Orgánica de Simplificación y Progresividad Tributaria
  50 = ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2 · Ley Orgánica de Solidaridad y de Corresponsabilidad Ciudadana para la Reconstrucción y Reactivación de las Zonas Afectadas por el Terremoto de 16 de Abril de 2016
  51 = ley-organica-de-tierras-rurales-y-territorios-ancestrales · Ley Orgánica de Tierras Rurales y Territorios Ancestrales
  52 = ley-organica-de-transparencia-social · Ley Orgánica de Transparencia Social
  53 = ley-organica-de-transparencia-y-acceso-a-la-informacion-publica · Ley Orgánica de Transparencia y Acceso a la Información Pública
  54 = ley-organica-de-vivienda-de-interes-social · Ley Orgánica de Vivienda de Interés Social
  55 = ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion · Ley Orgánica del Deporte, la Educación Física y la Recreación
  56 = ley-organica-del-derecho-al-cuidado-humano · Ley Orgánica del Derecho al Cuidado Humano
  57 = ley-organica-del-servicio-publico-de-energia-electrica · Ley Orgánica del Servicio Público de Energía Eléctrica
  58 = ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra · Ley Orgánica del Sistema Nacional de Infraestructura Vial del Transporte Terrestre
  59 = ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres · Ley Orgánica Integral para Prevenir y Erradicar la Violencia contra las Mujeres
  60 = ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi · Ley Orgánica para el Ahorro y la Monetización de Recursos Económicos para el Financiamiento de la Lucha contra la Corrupción
  61 = ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador · Ley Orgánica para el Alivio Financiero y el Fortalecimiento Económico de las Generaciones en el Ecuador
  62 = ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999 · Ley Orgánica para el Cierre de la Crisis Bancaria de 1999
  63 = ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca · Ley Orgánica para el Desarrollo de la Acuicultura y Pesca
  64 = ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal · Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19
  65 = ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech · Ley Orgánica para el Desarrollo, Regulación y Control de los Servicios Financieros Tecnológicos, Ley Fintech
  66 = ley-organica-para-el-equilibrio-de-las-finanzas-publicas · Ley Orgánica para el Equilibrio de las Finanzas Públicas
  67 = ley-organica-para-el-fomento-productivo-atraccion-de-inversiones · Ley Orgánica para el Fomento Productivo, Atracción de Inversiones, Generación de Empleo, y Estabilidad y Equilibrio Fiscal
  68 = ley-organica-para-el-fortalecimiento-de-las-actividades-turistica · Ley Orgánica para el Fortalecimiento de las Actividades Turísticas y Fomento del Empleo
  69 = ley-organica-para-el-fortalecimiento-de-las-areas-protegidas · Ley Orgánica para el Fortalecimiento de las Áreas Protegidas
  70 = ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia · Ley Orgánica para el Fortalecimiento de los Sectores Estratégicos de Minería y Energía
  71 = ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi · Ley Orgánica para enfrentar el Conflicto Armado Interno, la Crisis Social y Económica
  72 = ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador · Ley Orgánica para Impulsar la Economía de las Mujeres Emprendedoras del Ecuador
  73 = ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion · Ley Orgánica para Impulsar la Iniciativa Privada en la Generación de Energías Calificada como Urgente en Materia Económica
  74 = ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada · Ley Orgánica para la Aplicación de la Consulta Popular efectuada el 19 de febrero de 2017
  75 = ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar · Ley Orgánica para la Defensa y Desarrollo de la Economía Familiar Campesina
  76 = ley-organica-para-la-gestion-del-riesgo-de-desastres · Ley Orgánica para la Gestión Integral del Riesgo de Desastres
  77 = ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj · Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar
  78 = ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini · Ley Orgánica para la Optimización y Eficiencia de Trámites Administrativos
  79 = ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica · Ley Orgánica para la Planificación y Desarrollo Integral de la Circunscripción Territorial Especial Amazónica
  80 = ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d · Ley Orgánica para la Racionalización, Reutilización y Reducción de Plásticos de un Solo Uso
  81 = ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento · Ley Orgánica para la Reactivación de la Economía, Fortalecimiento de la Dolarización y Modernización de la Gestión Financiera
  82 = ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion · Ley Orgánica para la Reactivación Económica a Través del Fortalecimiento de la Vinculación del Sector Económico Productivo con la Educación
  83 = ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p · Ley Orgánica para la Reestructuración de las Deudas de la Banca Pública, Banca Cerrada y Gestión del Sistema Financiero Nacional y Régimen de Valores
  84 = ley-organica-para-la-regulacion-y-control-del-tabaco · Ley Orgánica para la Regulación y Control del Tabaco
  85 = ley-organica-para-la-transformacion-digital-y-audiovisual · Ley Orgánica para la Transformación Digital y Audiovisual
  86 = ley-organica-que-regula-a-las-companias-que-financien-servicios-d · Ley Orgánica que Regula a las Compañías que Financien Servicios de Atención Integral de Salud Prepagada y a las de Seguros que Oferten Cobertura de Seguros de Asistencia Médica
  87 = ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional · Ley Orgánica que regula el apoyo complementario y subsidiario de las Fuerzas Armadas a la Policía Nacional de conformidad con lo previsto en el artículo 158 de la Constitución de la República del Ecuador
  88 = ley-organica-que-regula-el-uso-legitimo-de-la-fuerza · Ley Orgánica que Regula el Uso Legítimo de la Fuerza
  89 = ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p · Ley Orgánica que Regula la Interrupción Voluntaria del Embarazo para Niñas, Adolescentes y Mujeres en Caso de Violación
  90 = ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral · Ley Orgánica Reformatoria a varias leyes respecto de la Discriminación por Edad en el Sistema Laboral
Reformadas:
  0 = codigo-organico-administrativo
  1 = codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion
  2 = codigo-organico-de-la-funcion-judicial
  3 = codigo-organico-de-la-produccion-comercio-e-inversiones
  4 = codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion
  5 = codigo-organico-de-planificacion-y-finanzas-publicas
  6 = codigo-organico-general-de-procesos
  7 = codigo-organico-integral-penal
  8 = codigo-organico-monetario-y-financiero
  9 = codigo-tributario
  10 = ley-organica-de-competitividad-energetica
  11 = ley-organica-de-comunicacion
  12 = ley-organica-de-cultura
  13 = ley-organica-de-defensa-del-consumidor
  14 = ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas
  15 = ley-organica-de-economia-popular-y-solidaria
  16 = ley-organica-de-educacion-intercultural
  17 = ley-organica-de-educacion-superior
  18 = ley-organica-de-eficiencia-economica-y-generacion-de-empleo
  19 = ley-organica-de-emprendimiento-e-innovacion
  20 = ley-organica-de-empresas-publicas
  21 = ley-organica-de-extincion-de-dominio
  22 = ley-organica-de-garantias-jurisdiccionales-y-control-constitucional
  23 = ley-organica-de-gestion-de-la-identidad-y-datos-civiles
  24 = ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud
  25 = ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera
  26 = ley-organica-de-juventudes
  27 = ley-organica-de-la-contraloria-general-del-estado
  28 = ley-organica-de-la-funcion-legislativa
  29 = ley-organica-de-la-procuraduria-general-del-estado
  30 = ley-organica-de-movilidad-humana
  31 = ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo
  32 = ley-organica-de-participacion-ciudadana
  33 = ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos
  34 = ley-organica-de-regimen-especial-de-la-provincia-de-galapagos
  35 = ley-organica-de-regulacion-y-control-del-poder-de-mercado
  36 = ley-organica-de-remision-de-intereses-multas-y-recargos
  37 = ley-organica-de-salud
  38 = ley-organica-de-salud-mental
  39 = ley-organica-de-telecomunicaciones
  40 = ley-organica-de-tierras-rurales-y-territorios-ancestrales
  41 = ley-organica-de-transporte-terrestre-transito-y-seguridad-vial
  42 = ley-organica-del-consejo-de-participacion-ciudadana-y-control-social
  43 = ley-organica-del-regimen-de-la-soberania-alimentaria
  44 = ley-organica-del-servicio-exterior
  45 = ley-organica-del-servicio-publico
  46 = ley-organica-del-servicio-publico-de-energia-electrica
  47 = ley-organica-del-sistema-nacional-de-contratacion-publica
  48 = ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador
  49 = ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres
  50 = ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999
  51 = ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal
  52 = ley-organica-para-el-fomento-productivo-atraccion-de-inversiones
  53 = ley-organica-para-el-fortalecimiento-de-las-actividades-turistica
  54 = ley-organica-para-impulsar-la-economia-violeta
  55 = ley-organica-que-regula-el-uso-legitimo-de-la-fuerza
-/

noncomputable def reformasTexto_0 : List Reforma := [
  ⟨13, .ordinaria, 44, .organica, 19900803, false⟩,
  ⟨35, .organica, 44, .organica, 20020612, false⟩,
  ⟨28, .organica, 9, .organica, 20091016, false⟩,
  ⟨28, .organica, 47, .organica, 20091016, false⟩,
  ⟨14, .organica, 2, .organica, 20100331, false⟩,
  ⟨8, .organica, 8, .organica, 20101022, false⟩,
  ⟨8, .organica, 27, .organica, 20101022, false⟩,
  ⟨22, .organica, 37, .organica, 20110304, false⟩,
  ⟨84, .organica, 37, .organica, 20110722, false⟩,
  ⟨46, .organica, 13, .organica, 20111013, false⟩,
  ⟨46, .organica, 20, .organica, 20111013, false⟩,
  ⟨46, .organica, 37, .organica, 20111013, false⟩,
  ⟨43, .organica, 15, .organica, 20121210, false⟩,
  ⟨11, .organica, 2, .organica, 20140210, false⟩,
  ⟨11, .organica, 3, .organica, 20140210, false⟩,
  ⟨11, .organica, 4, .organica, 20140210, false⟩,
  ⟨11, .organica, 9, .organica, 20140210, false⟩,
  ⟨11, .organica, 13, .organica, 20140210, false⟩,
  ⟨11, .organica, 27, .organica, 20140210, false⟩,
  ⟨11, .organica, 41, .organica, 20140210, false⟩,
  ⟨62, .organica, 15, .organica, 20140220, false⟩,
  ⟨38, .organica, 4, .organica, 20140701, false⟩,
  ⟨38, .organica, 11, .organica, 20140701, false⟩,
  ⟨12, .organica, 5, .organica, 20140912, false⟩,
  ⟨12, .organica, 6, .organica, 20140912, false⟩,
  ⟨12, .organica, 7, .organica, 20140912, false⟩,
  ⟨12, .organica, 9, .organica, 20140912, false⟩,
  ⟨12, .organica, 13, .organica, 20140912, false⟩,
  ⟨12, .organica, 15, .organica, 20140912, false⟩,
  ⟨12, .organica, 20, .organica, 20140912, false⟩,
  ⟨12, .organica, 27, .organica, 20140912, false⟩,
  ⟨12, .organica, 35, .organica, 20140912, false⟩,
  ⟨12, .organica, 47, .organica, 20140912, false⟩,
  ⟨12, .organica, 50, .organica, 20140912, false⟩,
  ⟨57, .organica, 13, .organica, 20150116, false⟩,
  ⟨57, .organica, 16, .organica, 20150116, false⟩,
  ⟨77, .organica, 20, .organica, 20150420, false⟩,
  ⟨77, .organica, 45, .organica, 20150420, false⟩,
  ⟨47, .organica, 3, .organica, 20150505, false⟩,
  ⟨10, .organica, 2, .organica, 20150522, false⟩,
  ⟨10, .organica, 7, .organica, 20150522, false⟩,
  ⟨10, .organica, 8, .organica, 20150522, false⟩,
  ⟨10, .organica, 9, .organica, 20150522, false⟩,
  ⟨10, .organica, 22, .organica, 20150522, false⟩,
  ⟨44, .organica, 4, .organica, 20150611, false⟩,
  ⟨41, .organica, 7, .organica, 20151026, false⟩,
  ⟨41, .organica, 8, .organica, 20151026, false⟩,
  ⟨32, .organica, 3, .organica, 20151218, false⟩,
  ⟨32, .organica, 6, .organica, 20151218, false⟩,
  ⟨32, .organica, 20, .organica, 20151218, false⟩,
  ⟨32, .organica, 27, .organica, 20151218, false⟩,
  ⟨32, .organica, 36, .organica, 20151218, false⟩,
  ⟨32, .organica, 47, .organica, 20151218, false⟩,
  ⟨51, .organica, 4, .organica, 20160314, false⟩,
  ⟨51, .organica, 7, .organica, 20160314, false⟩,
  ⟨66, .organica, 5, .organica, 20160429, false⟩,
  ⟨66, .organica, 9, .organica, 20160429, false⟩,
  ⟨50, .organica, 7, .organica, 20160520, false⟩,
  ⟨50, .organica, 9, .organica, 20160520, false⟩,
  ⟨39, .organica, 4, .organica, 20160705, false⟩,
  ⟨39, .organica, 5, .organica, 20160705, false⟩,
  ⟨39, .organica, 23, .organica, 20160705, false⟩,
  ⟨86, .organica, 13, .organica, 20161017, false⟩,
  ⟨86, .organica, 37, .organica, 20161017, false⟩,
  ⟨6, .organica, 3, .organica, 20161209, false⟩,
  ⟨6, .organica, 4, .organica, 20161209, false⟩,
  ⟨6, .organica, 6, .organica, 20161209, false⟩,
  ⟨6, .organica, 16, .organica, 20161209, false⟩,
  ⟨6, .organica, 17, .organica, 20161209, false⟩,
  ⟨6, .organica, 34, .organica, 20161209, false⟩,
  ⟨6, .organica, 35, .organica, 20161209, false⟩,
  ⟨6, .organica, 47, .organica, 20161209, false⟩,
  ⟨21, .organica, 3, .organica, 20161230, false⟩,
  ⟨21, .organica, 8, .organica, 20161230, false⟩,
  ⟨21, .organica, 11, .organica, 20161230, false⟩,
  ⟨21, .organica, 16, .organica, 20161230, false⟩,
  ⟨30, .organica, 5, .organica, 20161230, false⟩,
  ⟨30, .organica, 17, .organica, 20161230, false⟩,
  ⟨9, .organica, 37, .organica, 20170412, false⟩,
  ⟨83, .organica, 5, .organica, 20170418, false⟩,
  ⟨83, .organica, 8, .organica, 20170418, false⟩,
  ⟨83, .organica, 50, .organica, 20170418, false⟩,
  ⟨58, .organica, 41, .organica, 20170505, false⟩,
  ⟨7, .organica, 3, .organica, 20170621, false⟩,
  ⟨7, .organica, 4, .organica, 20170621, false⟩,
  ⟨7, .organica, 41, .organica, 20170621, false⟩,
  ⟨7, .organica, 45, .organica, 20170621, false⟩,
  ⟨5, .organica, 2, .organica, 20170707, false⟩,
  ⟨5, .organica, 6, .organica, 20170707, false⟩,
  ⟨5, .organica, 8, .organica, 20170707, false⟩,
  ⟨5, .organica, 11, .organica, 20170707, false⟩,
  ⟨5, .organica, 14, .organica, 20170707, false⟩,
  ⟨5, .organica, 20, .organica, 20170707, false⟩,
  ⟨5, .organica, 27, .organica, 20170707, false⟩,
  ⟨5, .organica, 39, .organica, 20170707, false⟩,
  ⟨5, .organica, 47, .organica, 20170707, false⟩,
  ⟨74, .organica, 2, .organica, 20170908, false⟩,
  ⟨74, .organica, 22, .organica, 20170908, false⟩,
  ⟨74, .organica, 42, .organica, 20170908, false⟩,
  ⟨74, .organica, 45, .organica, 20170908, false⟩,
  ⟨74, .organica, 48, .organica, 20170908, false⟩,
  ⟨81, .organica, 3, .organica, 20171229, false⟩,
  ⟨81, .organica, 4, .organica, 20171229, false⟩,
  ⟨81, .organica, 5, .organica, 20171229, false⟩,
  ⟨81, .organica, 7, .organica, 20171229, false⟩,
  ⟨81, .organica, 8, .organica, 20171229, false⟩,
  ⟨81, .organica, 9, .organica, 20171229, false⟩,
  ⟨81, .organica, 41, .organica, 20171229, false⟩,
  ⟨81, .organica, 46, .organica, 20171229, false⟩,
  ⟨81, .organica, 47, .organica, 20171229, false⟩,
  ⟨59, .organica, 2, .organica, 20180205, false⟩,
  ⟨59, .organica, 4, .organica, 20180205, false⟩,
  ⟨59, .organica, 7, .organica, 20180205, false⟩,
  ⟨59, .organica, 45, .organica, 20180205, false⟩,
  ⟨79, .organica, 45, .organica, 20180521, false⟩,
  ⟨67, .organica, 3, .organica, 20180821, false⟩,
  ⟨67, .organica, 5, .organica, 20180821, false⟩,
  ⟨67, .organica, 6, .organica, 20180821, false⟩,
  ⟨67, .organica, 9, .organica, 20180821, false⟩,
  ⟨67, .organica, 25, .organica, 20180821, false⟩,
  ⟨67, .organica, 30, .organica, 20180821, false⟩,
  ⟨67, .organica, 31, .organica, 20180821, false⟩,
  ⟨67, .organica, 40, .organica, 20180821, false⟩,
  ⟨67, .organica, 50, .organica, 20180821, false⟩,
  ⟨78, .organica, 4, .organica, 20181023, false⟩,
  ⟨78, .organica, 9, .organica, 20181023, false⟩,
  ⟨78, .organica, 30, .organica, 20181023, false⟩,
  ⟨78, .organica, 37, .organica, 20181023, false⟩,
  ⟨78, .organica, 48, .organica, 20181023, false⟩,
  ⟨26, .organica, 8, .organica, 20190319, false⟩,
  ⟨36, .organica, 5, .organica, 20190506, false⟩,
  ⟨36, .organica, 7, .organica, 20190506, false⟩,
  ⟨36, .organica, 13, .organica, 20190506, false⟩,
  ⟨36, .organica, 30, .organica, 20190506, false⟩,
  ⟨36, .organica, 45, .organica, 20190506, false⟩,
  ⟨36, .organica, 49, .organica, 20190506, false⟩,
  ⟨49, .organica, 9, .organica, 20191231, false⟩,
  ⟨49, .organica, 24, .organica, 20191231, false⟩,
  ⟨49, .organica, 30, .organica, 20191231, false⟩,
  ⟨49, .organica, 39, .organica, 20191231, false⟩,
  ⟨17, .organica, 28, .organica, 20200128, false⟩,
  ⟨27, .organica, 8, .organica, 20200228, false⟩,
  ⟨63, .organica, 4, .organica, 20200421, false⟩,
  ⟨80, .organica, 4, .organica, 20201221, false⟩,
  ⟨29, .organica, 2, .organica, 20210514, false⟩,
  ⟨29, .organica, 6, .organica, 20210514, false⟩,
  ⟨29, .organica, 29, .organica, 20210514, false⟩,
  ⟨37, .organica, 2, .organica, 20210514, false⟩,
  ⟨37, .organica, 6, .organica, 20210514, false⟩,
  ⟨37, .organica, 7, .organica, 20210514, false⟩]

noncomputable def reformasTexto_1 : List Reforma := [
  ⟨37, .organica, 30, .organica, 20210514, false⟩,
  ⟨42, .organica, 1, .organica, 20210526, false⟩,
  ⟨42, .organica, 39, .organica, 20210526, false⟩,
  ⟨64, .decretoLey, 0, .organica, 20211129, true⟩,
  ⟨64, .decretoLey, 3, .organica, 20211129, true⟩,
  ⟨54, .organica, 31, .organica, 20220325, false⟩,
  ⟨54, .organica, 40, .organica, 20220325, false⟩,
  ⟨54, .organica, 52, .organica, 20220325, false⟩,
  ⟨89, .organica, 37, .organica, 20220429, false⟩,
  ⟨88, .organica, 7, .organica, 20220822, false⟩,
  ⟨19, .organica, 37, .organica, 20220901, false⟩,
  ⟨65, .organica, 8, .organica, 20221222, false⟩,
  ⟨65, .organica, 19, .organica, 20221222, false⟩,
  ⟨34, .organica, 16, .organica, 20230104, false⟩,
  ⟨34, .organica, 17, .organica, 20230104, false⟩,
  ⟨34, .organica, 30, .organica, 20230104, false⟩,
  ⟨34, .organica, 48, .organica, 20230104, false⟩,
  ⟨75, .organica, 7, .organica, 20230104, false⟩,
  ⟨75, .organica, 43, .organica, 20230104, false⟩,
  ⟨53, .organica, 0, .organica, 20230207, false⟩,
  ⟨53, .organica, 22, .organica, 20230207, false⟩,
  ⟨53, .organica, 27, .organica, 20230207, false⟩,
  ⟨53, .organica, 32, .organica, 20230207, false⟩,
  ⟨53, .organica, 47, .organica, 20230207, false⟩,
  ⟨85, .organica, 0, .organica, 20230207, false⟩,
  ⟨85, .organica, 6, .organica, 20230207, false⟩,
  ⟨85, .organica, 39, .organica, 20230207, false⟩,
  ⟨15, .organica, 30, .organica, 20230216, false⟩,
  ⟨56, .organica, 45, .organica, 20230512, false⟩,
  ⟨56, .organica, 54, .organica, 20230512, false⟩,
  ⟨25, .organica, 41, .organica, 20231220, false⟩,
  ⟨48, .organica, 6, .organica, 20240105, false⟩,
  ⟨48, .organica, 7, .organica, 20240105, false⟩,
  ⟨48, .organica, 16, .organica, 20240105, false⟩,
  ⟨48, .organica, 17, .organica, 20240105, false⟩,
  ⟨20, .organica, 3, .organica, 20240111, false⟩,
  ⟨20, .organica, 20, .organica, 20240111, false⟩,
  ⟨20, .organica, 41, .organica, 20240111, false⟩,
  ⟨20, .organica, 46, .organica, 20240111, false⟩,
  ⟨76, .organica, 3, .organica, 20240130, false⟩,
  ⟨76, .organica, 4, .organica, 20240130, false⟩,
  ⟨76, .organica, 5, .organica, 20240130, false⟩,
  ⟨76, .organica, 31, .organica, 20240130, false⟩,
  ⟨60, .organica, 0, .organica, 20240209, false⟩,
  ⟨60, .organica, 6, .organica, 20240209, false⟩,
  ⟨60, .organica, 7, .organica, 20240209, false⟩,
  ⟨60, .organica, 20, .organica, 20240209, false⟩,
  ⟨60, .organica, 21, .organica, 20240209, false⟩,
  ⟨60, .organica, 27, .organica, 20240209, false⟩,
  ⟨60, .organica, 29, .organica, 20240209, false⟩,
  ⟨60, .organica, 47, .organica, 20240209, false⟩,
  ⟨71, .organica, 52, .organica, 20240312, false⟩,
  ⟨68, .organica, 18, .organica, 20240325, false⟩,
  ⟨68, .organica, 51, .organica, 20240325, false⟩,
  ⟨16, .organica, 7, .organica, 20240627, false⟩,
  ⟨16, .organica, 11, .organica, 20240627, false⟩,
  ⟨16, .organica, 16, .organica, 20240627, false⟩,
  ⟨16, .organica, 17, .organica, 20240627, false⟩,
  ⟨16, .organica, 45, .organica, 20240627, false⟩,
  ⟨16, .organica, 49, .organica, 20240627, false⟩,
  ⟨40, .organica, 7, .organica, 20240729, false⟩,
  ⟨40, .organica, 8, .organica, 20240729, false⟩,
  ⟨40, .organica, 27, .organica, 20240729, false⟩,
  ⟨40, .organica, 47, .organica, 20240729, false⟩,
  ⟨73, .organica, 46, .organica, 20241028, false⟩,
  ⟨24, .organica, 1, .organica, 20241122, false⟩,
  ⟨24, .organica, 4, .organica, 20241122, false⟩,
  ⟨24, .organica, 5, .organica, 20241122, false⟩,
  ⟨24, .organica, 12, .organica, 20241122, false⟩,
  ⟨24, .organica, 26, .organica, 20241122, false⟩,
  ⟨24, .organica, 38, .organica, 20241122, false⟩,
  ⟨61, .organica, 0, .organica, 20241209, false⟩,
  ⟨61, .organica, 4, .organica, 20241209, false⟩,
  ⟨61, .organica, 8, .organica, 20241209, false⟩,
  ⟨61, .organica, 10, .organica, 20241209, false⟩,
  ⟨61, .organica, 46, .organica, 20241209, false⟩,
  ⟨72, .organica, 8, .organica, 20250310, false⟩,
  ⟨72, .organica, 19, .organica, 20250310, false⟩,
  ⟨72, .organica, 47, .organica, 20250310, false⟩,
  ⟨72, .organica, 54, .organica, 20250310, false⟩,
  ⟨90, .organica, 17, .organica, 20250514, false⟩,
  ⟨90, .organica, 45, .organica, 20250514, false⟩,
  ⟨33, .organica, 33, .organica, 20250611, false⟩,
  ⟨69, .organica, 8, .organica, 20250714, false⟩,
  ⟨69, .organica, 30, .organica, 20250714, false⟩,
  ⟨69, .organica, 45, .organica, 20250714, false⟩,
  ⟨52, .organica, 5, .organica, 20250828, false⟩,
  ⟨52, .organica, 9, .organica, 20250828, false⟩,
  ⟨52, .organica, 15, .organica, 20250828, false⟩,
  ⟨52, .organica, 32, .organica, 20250828, false⟩,
  ⟨52, .organica, 33, .organica, 20250828, false⟩,
  ⟨45, .organica, 35, .organica, 20250829, false⟩,
  ⟨55, .organica, 33, .organica, 20260211, false⟩,
  ⟨70, .organica, 46, .organica, 20260302, false⟩,
  ⟨82, .organica, 4, .organica, 20260409, false⟩,
  ⟨82, .organica, 17, .organica, 20260409, false⟩,
  ⟨82, .organica, 19, .organica, 20260409, false⟩,
  ⟨23, .organica, 8, .organica, 20260604, false⟩,
  ⟨23, .organica, 16, .organica, 20260604, false⟩,
  ⟨31, .organica, 7, .organica, 20260807, false⟩,
  ⟨87, .organica, 55, .organica, 20260901, false⟩,
  ⟨18, .organica, 53, .organica, 20261002, false⟩]

noncomputable def reformasTexto : List Reforma := reformasTexto_0 ++ reformasTexto_1

noncomputable def reformasNotas_0 : List Reforma := [
  ⟨0, .organica, 2, .organica, 20111101, false⟩,
  ⟨1, .organica, 2, .organica, 20130717, false⟩,
  ⟨2, .organica, 2, .organica, 20140210, false⟩,
  ⟨4, .organica, 5, .organica, 20190506, false⟩,
  ⟨3, .organica, 5, .organica, 20200724, false⟩]

noncomputable def reformasNotas : List Reforma := reformasNotas_0

theorem jer_texto_inferior : paresReforma rangoInferior reformasTexto = [(64, 0), (64, 3)] := by
  decide +kernel

theorem jer_texto_decreto_ley : paresReforma porDecretoLey reformasTexto = [(64, 0), (64, 3)] := by
  decide +kernel

theorem jer_notas_inferior : paresReforma rangoInferior reformasNotas = [] := by
  decide +kernel

theorem jer_notas_decreto_ley : paresReforma porDecretoLey reformasNotas = [] := by
  decide +kernel

end LeyesEc.Integridad
