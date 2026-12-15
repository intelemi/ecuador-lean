import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque02

Formalización granular integral de las 109 unidades del Bloque02 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Libro III, Título I: Participación estatal en biodiversidad y equitativa en conocimientos
  tradicionales, irrenunciabilidad de limitaciones/excepciones, trato nacional y apátridas,
  apoderado de no domiciliados e inscripción de licencias/transferencias (Arts. 93–99)
- Libro III, Título II, Caps. I–III: Derecho de autor sin formalidades, dicotomía idea/expresión,
  exclusiones oficiales, titularidad natural vs jurídica, obras en IES (regla 40 %/70 %/100 %),
  sector público, derechos morales y patrimoniales, agotamiento internacional sin arrendamiento,
  medidas tecnológicas y neutralización (Arts. 100–130)
- Disposiciones especiales: software, bases de datos y prelación pública de código abierto
  (30/180 días y 5 años, datos reservados/confidenciales en Ecuador), audiovisuales,
  arquitectura, droit de suite (5 %, 2 años, notificación 3 meses), retrato fotográfico (Arts. 131–161)
- Transmisión mortis causa (+20 % heredero explotador), contratos de explotación (10 años,
  obras futuras <= 5 años), edición (costo + 10 % en 30 días, liquidación semestral),
  inclusión fonográfica, representación (10 %/20 %, 6 meses, 1 año, 3 funciones),
  radiodifusión y audiovisual (Arts. 162–199)
- Duración de protección (70 años y regla 50 años audiovisual), paso al dominio público,
  prueba de los tres pasos (Art. 211) y catálogo de 30 limitaciones y excepciones (Arts. 202–216).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108"
  , "art-109", "art-110", "art-111", "art-112", "art-114", "art-116", "art-117", "art-118"
  , "art-119", "art-120", "art-121", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137"
  , "art-138", "art-139", "art-140", "art-143", "art-144", "art-145", "art-146", "art-147"
  , "art-148", "art-149", "art-150", "art-151", "art-152", "art-154", "art-156", "art-157"
  , "art-158", "art-159", "art-161", "art-162", "art-163", "art-164", "art-165", "art-167"
  , "art-168", "art-169", "art-170", "art-171", "art-173", "art-174", "art-175", "art-176"
  , "art-177", "art-178", "art-179", "art-180", "art-181", "art-182", "art-183", "art-184"
  , "art-185", "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-192"
  , "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-202"
  , "art-203", "art-204", "art-205", "art-206", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-213", "art-215", "art-216"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 104 COESC: categorías enunciativas de obras literarias, artísticas y científicas. -/
inductive CategoriaObraProtegidaArt104 where
  | libroOFolletoOEscrito
  | coleccionOCompilacionOBaseDatos
  | obraDramaticaOMusicalTeatral
  | composicionMusical
  | obraAudiovisualOCinematografica
  | esculturaPinturaDibujoOComic
  | proyectoPlanoArquitecturaOIngenieria
  | ilustracionMapaOCroquisCientifico
  | obraFotograficaOAnaloga
  | obraArteAplicadoDisociable
  | obraRemezcladaOriginal
  | software
  deriving DecidableEq, Repr, BEq

/-- Art. 107 COESC: textos y discursos excluidos de protección por derecho de autor. -/
inductive TipoTextoOficialArt107 where
  | disposicionLegalOReglamentaria
  | proyectoLeyOResolucionJudicial
  | actoDecretoDictamenOficial
  | traduccionOficial
  | discursoPoliticoODisertacionJudicialIndividual
  | coleccionAutorizadaDiscursosPoliticos
  deriving DecidableEq, Repr, BEq

/-- Art. 118 COESC: cuatro derechos morales irrenunciables, inalienables e inembargables. -/
inductive DerechoMoralAutorArt118 where
  | ineditaODivulgacion
  | reivindicarPaternidad
  | oponerseAMutilacionODeformacion
  | accederAEjemplarUnicoORaro
  deriving DecidableEq, Repr, BEq

/-- Art. 120 COESC: seis derechos patrimoniales exclusivos del autor o derechohabiente. -/
inductive DerechoPatrimonialExclusivoArt120 where
  | reproduccion
  | comunicacionPublica
  | distribucion
  | importacionCopiasNoAutorizadas
  | transformacion
  | puestaADisposicion
  deriving DecidableEq, Repr, BEq

/-- Art. 134 COESC: cinco actividades permitidas sobre software de lícita circulación. -/
inductive ActividadLicitaSoftwareArt134 where
  | copiaOAdaptacionNecesariaUso
  | copiaSeguridadYArchivo
  | ingenieriaInversaCompatibilidadOEstudio
  | pruebasFuncionamientoOSeguridad
  | demostracionLocalComercial
  deriving DecidableEq, Repr, BEq

/-- Art. 145 COESC: cuatro criterios obligatorios para evaluar criticidad y factibilidad de migración. -/
inductive CriterioCriticidadSoftwareArt145 where
  | sostenibilidadSolucion
  | costoOportunidad
  | estandaresSeguridad
  | capacidadTecnicaSoporte
  deriving DecidableEq, Repr, BEq

/-- Art. 146 COESC: clasificación de criticidad de datos en contratación tecnológica pública. -/
inductive ClasificacionDatoPublicoArt146 where
  | reservadoSeguridadNacional
  | confidencialSeguridadNacional
  | confidencialOtroMotivo
  | abierto
  deriving DecidableEq, Repr, BEq

/-- Art. 148 COESC: orden de prelación en contratación pública de software (1 a 5). -/
inductive NivelPrelacionSoftwareArt148 where
  | codigoAbiertoConServiciosVAE
  | otraModalidadConServiciosVAE
  | codigoAbiertoSinMayorVAE
  | internacionalProveedorNacional
  | internacionalProveedorExtranjero
  deriving DecidableEq, Repr, BEq

/-- Art. 152 COESC: presunción legal de coautores de la obra audiovisual. -/
inductive RolCoautorAudiovisualArt152 where
  | directorORealizador
  | autorArgumentoAdaptacionGuionDialogos
  | autorMusicaEspecial
  | dibujanteDisenosAnimados
  deriving DecidableEq, Repr, BEq

/-- Art. 181 COESC: ocho menciones obligatorias en ejemplares editados en el país. -/
inductive MencionObligatoriaEdicionArt181 where
  | tituloYAutorOAnonimo
  | compiladorAdaptadorOVersion
  | reservaDerechosOLicencia
  | anioYRegistroDA
  | nombreDomicilioEditorEImpresor
  | lugarYFechaImpresion
  | numeroEdicion
  | codigoBarrasISBN
  deriving DecidableEq, Repr, BEq

/-- Art. 190 COESC: cinco menciones obligatorias en el soporte material de fonogramas. -/
inductive MencionObligatoriaFonogramaArt190 where
  | tituloYAutorOVersion
  | nombresInterpretesODirector
  | simboloPYAnioPrimeraPublicacion
  | razonSocialOMarcaProductor
  | numeroOrdenTiraje
  deriving DecidableEq, Repr, BEq

/-- Art. 209 COESC: punto de inicio del cómputo del plazo de protección patrimonial. -/
inductive InicioComputoProteccionArt209 where
  | fechaExactaHechoDeterminante
  | primeroEneroAnioSiguiente
  deriving DecidableEq, Repr, BEq

/-- Art. 212 COESC: modalidades representativas de limitaciones y excepciones sin autorización ni pago. -/
inductive ExcepcionDerechoAutorArt212 where
  | citaAnalisisCriticaDocencia
  | procedimientoOficialAdministrativoJudicial
  | actoOficialGratuitoSinRemuneracion
  | informacionActualidad
  | obraPermanenteLugarPublico
  | preservacionBibliotecaArchivoMuseo
  | traduccionBibliotecaObraExtranjera
  | grabacionEfimeraRadiodifusion
  | parodiaSatiraPastiche
  | ensenanzaObraHuerfanaOIndisponible
  | formatoAccesibleDiscapacidad
  | establecimientoMicroPequenoOArtesano
  | transportePublicoNoTuristico
  | radiodifusionComunitaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y funciones ejecutables puras
-- ============================================================================

/-- Art. 93 COESC: participación estatal en titularidad de PI y beneficios sobre biodiversidad. -/
def participacionEstatalBiodiversidadPIArt93
    (derivadoOBiodiversidad reconoceParticipacionEstado : Bool) : Bool :=
  !derivadoOBiodiversidad || reconoceParticipacionEstado

/-- Art. 94 COESC: participación equitativa mínima proporcional al aporte del conocimiento tradicional. -/
def participacionEquitativaConocimientoTradicionalArt94
    (involucraConocimientoTradicional participacionMinimaEquitativaPoseedores : Bool) : Bool :=
  !involucraConocimientoTradicional || participacionMinimaEquitativaPoseedores

/-- Art. 95 COESC: los derechos y beneficios de limitaciones y excepciones son irrenunciables;
    toda estipulación contractual en contrario es nula. -/
def estipulacionRenunciaLimitacionesValidaArt95 (renunciaALimitacionesOExcepciones : Bool) : Bool :=
  !renunciaALimitacionesOExcepciones

/-- Art. 96 COESC: límites constitucionales y legales al ejercicio de derechos de PI. -/
def ejercicioDerechoPIDentroLimitesArt96
    (respetaAccesoBiodiversidadYCT respetaConsumidorAmbienteYCompetencia : Bool) : Bool :=
  respetaAccesoBiodiversidadYCT && respetaConsumidorAmbienteYCompetencia

/-- Art. 97 COESC: igualdad de trato nacional/extranjero; apátridas asimilados a país de domicilio. -/
def tratoNacionalYApatridaArt97 (esApatrida tieneDomicilioEnPaisConTrato : Bool) : Bool :=
  !esApatrida || tieneDomicilioEnPaisConTrato

/-- Art. 98 COESC: solicitantes o titulares no domiciliados deben mantener apoderado inscrito. -/
def cumpleApoderadoNoDomiciliadoArt98
    (domiciliadoEnEcuador tieneApoderadoInscritoSENADI : Bool) : Bool :=
  domiciliadoEnEcuador || tieneApoderadoInscritoSENADI

/-- Art. 99 COESC: inscripción obligatoria ante SENADI para eficacia de licencias/transferencias
    industriales y para deducción tributaria de regalías. -/
def transferenciaOLicenciaEficazArt99 (esPropiedadIndustrial inscritaEnSENADI : Bool) : Bool :=
  !esPropiedadIndustrial || inscritaEnSENADI

def deduccionRegaliasPIValidaArt99
    (acreditaMaterialidadTransaccion documentoPreviamenteInscritoSENADI : Bool) : Bool :=
  acreditaMaterialidadTransaccion && documentoPreviamenteInscritoSENADI

/-- Art. 101 COESC: ausencia de formalidades y separación respecto al soporte material. -/
def proteccionSinFormalidadesEIndependienteSoporteArt101
    (exigeRegistroPrevioParaNacer : Bool) : Bool :=
  !exigeRegistroPrevioParaNacer

/-- Art. 102 COESC: protección por creación de forma original; excluye ideas, forma única,
    procedimientos, métodos de operación y conceptos matemáticos en sí. -/
def objetoProtegibleDerechoAutorArt102
    (esFormaExpresionOriginal esIdeaOProcedimientoOMetodoOMatematico esFormaUnicaDeIdea : Bool) : Bool :=
  esFormaExpresionOriginal && !esIdeaOProcedimientoOMetodoOMatematico && !esFormaUnicaDeIdea

/-- Art. 103 COESC: derecho de propiedad industrial no impide utilizar obra en dominio público. -/
def compatibilidadDominioPublicoYPIArt103
    (obraEnDominioPublico pretendeImpedirUsoPorPIIndustrial : Bool) : Bool :=
  !(obraEnDominioPublico && pretendeImpedirUsoPorPIIndustrial)

/-- Art. 104 COESC: susceptibilidad de protección de obras originales reproducibles o divulgables. -/
def obraOriginalSusceptibleProteccionArt104
    (_cat : CategoriaObraProtegidaArt104) (esOriginal reproducibleODivulgable : Bool) : Bool :=
  esOriginal && reproducibleODivulgable

/-- Art. 105 COESC: obra derivada protegida si es original y cuenta con autorización del originario. -/
def obraDerivadaProtegidaArt105 (derivadaOriginal autorizacionTitularOriginario : Bool) : Bool :=
  derivadaOriginal && autorizacionTitularOriginario

/-- Art. 106 COESC: adaptaciones de tradiciones ancestrales deben respetar derechos colectivos. -/
def adaptacionExpresionAncestralValidaArt106 (respetaDerechosColectivos : Bool) : Bool :=
  respetaDerechosColectivos

/-- Art. 107 COESC: exclusión de textos oficiales y discursos políticos/judiciales (salvo colección). -/
def textoExcluidoDerechoAutorArt107 (t : TipoTextoOficialArt107) : Bool :=
  match t with
  | .coleccionAutorizadaDiscursosPoliticos => false
  | _ => true

/-- Art. 108 COESC: únicamente la persona natural puede ser autor; personas jurídicas solo patrimonial. -/
def puedeSerAutorTitularArt108 (esPersonaNatural solicitaCalidadDeAutor : Bool) : Bool :=
  !solicitaCalidadDeAutor || esPersonaNatural

/-- Art. 109 COESC: titularidad comunitaria en obras de pueblos/nacionalidades sin autor identificable. -/
def titularidadObraComunitariaArt109
    (creadaEnComunidad autorIndividualIdentificable asignadaAComunidad : Bool) : Bool :=
  !(creadaEnComunidad && !autorIndividualIdentificable) || asignadaAComunidad

/-- Art. 110 COESC: presunción de legitimación activa por nombre habitual o seudónimo inequívoco. -/
def presuncionLegitimacionObservanciaArt110
    (nombreHabitualEnObra seudonimoSinDudaIdentidad pruebaEnContrario : Bool) : Bool :=
  (nombreHabitualEnObra || seudonimoSinDudaIdentidad) && !pruebaEnContrario

/-- Art. 111 COESC: el derecho de autor no integra la sociedad conyugal/de bienes, pero sí los
    beneficios económicos de su explotación. -/
def integraSociedadConyugalArt111 (esBeneficioEconomicoExplotacion : Bool) : Bool :=
  esBeneficioEconomicoExplotacion

/-- Art. 112 COESC: régimen de divulgación y explotación separada en obra en colaboración. -/
def explotacionObraColaboracionValidaArt112
    (yaDivulgada consentimientoTodosCoautores esDivisible perjudicaExplotacionNormal repartoProrrata : Bool) : Bool :=
  if !yaDivulgada then consentimientoTodosCoautores
  else if esDivisible then !perjudicaExplotacionNormal
  else !perjudicaExplotacionNormal && repartoProrrata

/-- Art. 114 COESC: obras creadas en IES, centros educativos e IPI: autor conserva titularidad,
    institución tiene licencia académica gratuita no comercial; uso comercial exige >= 40 %
    (`4000` bps) para autores; emprendimientos de titulación registrados en Bolsa y financiados:
    año 1 (>= 40 %), año 2 (70 % = `7000` bps), desde año 3 (100 % = `10000` bps). -/
def minParticipacionAutorComercialIESBpsArt114 : PuntosBase := ⟨4000⟩
def participacionEmprendimientoAnio2BpsArt114 : PuntosBase := ⟨7000⟩
def participacionEmprendimientoAnio3BpsArt114 : PuntosBase := ⟨10000⟩

def participacionEmprendimientoTitulacionBpsArt114 (anioExplotacion : Anios) : PuntosBase :=
  if anioExplotacion.valor ≤ 1 then minParticipacionAutorComercialIESBpsArt114
  else if anioExplotacion.valor == 2 then participacionEmprendimientoAnio2BpsArt114
  else participacionEmprendimientoAnio3BpsArt114

def usoComercialObraIESValidoArt114
    (autorizacionTitularesYNotificacionAutor : Bool)
    (porcentajeAutorBps : PuntosBase)
    (esEmprendimientoBolsaFinanciado : Bool) (anioExplotacion : Anios) : Bool :=
  let minimo :=
    if esEmprendimientoBolsaFinanciado then participacionEmprendimientoTitulacionBpsArt114 anioExplotacion
    else minParticipacionAutorComercialIESBpsArt114
  autorizacionTitularesYNotificacionAutor && decide (porcentajeAutorBps.valor ≥ minimo.valor)

/-- Art. 116 COESC: titularidad pública de obras de servidores/consultorías LOSNCP y acceso abierto
    de bases de datos financiadas con fondos públicos (salvo reserva por seguridad/datos/PI). -/
def titularidadYAccesoObraPublicaArt116
    (financiadaConRecursosPublicos causalReservaLegal publicadaAccesoAbierto remitidaASENESCYT : Bool) : Bool :=
  !financiadaConRecursosPublicos ||
  (if causalReservaLegal then remitidaASENESCYT else publicadaAccesoAbierto)

/-- Art. 117 COESC: en obra anónima el editor cuyo nombre figura representa al autor hasta revelación. -/
def editorRepresentaObraAnonimaArt117
    (nombreEditorEnObra autorReveloIdentidadYJustifico : Bool) : Bool :=
  nombreEditorEnObra && !autorReveloIdentidadYJustifico

/-- Art. 118 COESC: exigibilidad de derechos morales frente a terceros (num. 2 y 4 imprescriptibles;
    num. 1 y 3 no exigibles frente a terceros tras vencer plazo de protección). -/
def derechoMoralExigibleArt118 (d : DerechoMoralAutorArt118) (plazoProteccionCumplido : Bool) : Bool :=
  match d with
  | .reivindicarPaternidad => true
  | .accederAEjemplarUnicoORaro => true
  | .ineditaODivulgacion => !plazoProteccionCumplido
  | .oponerseAMutilacionODeformacion => !plazoProteccionCumplido

/-- Art. 119 COESC: ejercicio mortis causa de derechos morales por causahabientes mientras dure
    el plazo patrimonial. -/
def causahabientesEjercenDerechosMoralesArt119
    (autorFallecido plazoPatrimonialVigente : Bool) : Bool :=
  autorFallecido && plazoPatrimonialVigente

/-- Art. 121 COESC: derechos irrenunciables de remuneración equitativa bajo gestión colectiva obligatoria. -/
def remuneracionEquitativaGestionColectivaArt121
    (esRemuneracionEquitativa gestionadoColectivamente : Bool) : Bool :=
  !esRemuneracionEquitativa || gestionadoColectivamente

/-- Art. 125 COESC: agotamiento internacional tras primera venta lícita, excepto arrendamiento. -/
def agotamientoDistribucionAplicaArt125
    (primeraVentaLicitaEnCualquierPais actoEsArrendamiento : Bool) : Bool :=
  primeraVentaLicitaEnCualquierPais && !actoEsArrendamiento

/-- Art. 126 COESC: prohibición de importación de copias no autorizadas salvo equipaje de viajeros. -/
def puedeProhibirImportacionCopiasArt126
    (copiaSinAutorizacion formaParteEquipajeViajero : Bool) : Bool :=
  copiaSinAutorizacion && !formaParteEquipajeViajero

/-- Art. 127 COESC: establecimiento lícito de medidas tecnológicas efectivas sobre obras protegidas. -/
def medidaTecnologicaPermitidaArt127 (protegeObraOPrestacion : Bool) : Bool :=
  protegeObraOPrestacion

/-- Art. 128 COESC: ilicitud de suprimir/alterar información electrónica de gestión de derechos o
    distribuir/comunicar ejemplares sabiéndolo. -/
def actoSobreInfoGestionDerechosLicitoArt128
    (suprimeOAlteraInfoSinAutorizacion distribuyeSabiendoSupresion : Bool) : Bool :=
  !suprimeOAlteraInfoSinAutorizacion && !distribuyeSabiendoSupresion

/-- Art. 129 COESC: obligación de titulares de facilitar neutralización para dominio público o límites. -/
def obligadoProveerMediosNeutralizacionArt129
    (incorporaMedidaTecnologica usuarioEjerceDominioPublicoOLimitacion : Bool) : Bool :=
  incorporaMedidaTecnologica && usuarioEjerceDominioPublicoOLimitacion

/-- Art. 130 COESC: facultad del usuario de eludir/neutralizar medida tecnológica para ejercer límite. -/
def elusionParaLimitacionPermitidaArt130 (paraEjercerLimitacionOExcepcionCOESC : Bool) : Bool :=
  paraEjercerLimitacionOExcepcionCOESC

/-- Art. 131 COESC: protección de software como obra literaria excluyendo formas estándar. -/
def softwareProtegidoComoObraLiterariaArt131 (esFormaEstandarDesarrollo : Bool) : Bool :=
  !esFormaEstandarDesarrollo

/-- Art. 132 COESC: adaptación del software por propietario o usuario legítimo sin fines comerciales. -/
def adaptacionSoftwarePorUsuarioLicitaArt132
    (propietarioOUsuarioLegitimo paraUtilizacionPropia finComercial : Bool) : Bool :=
  propietarioOUsuarioLegitimo && paraUtilizacionPropia && !finComercial

/-- Art. 133 COESC: presunción de titularidad del productor de software modificable por acuerdo. -/
def titularidadProductorSoftwareArt133
    (asumioIniciativaYResponsabilidad acuerdoDistintoAutoresProductor : Bool) : Bool :=
  asumioIniciativaYResponsabilidad && !acuerdoDistintoAutoresProductor

/-- Art. 134 COESC: cinco actividades lícitas sobre software de lícita circulación sin autorización. -/
def actividadSoftwareSinAutorizacionLicitaArt134
    (a : ActividadLicitaSoftwareArt134) (copiaLicitaCirculacion cumpleCondicionEspecifica : Bool) : Bool :=
  match a with
  | .copiaOAdaptacionNecesariaUso => copiaLicitaCirculacion && cumpleCondicionEspecifica
  | .copiaSeguridadYArchivo => copiaLicitaCirculacion && cumpleCondicionEspecifica
  | .ingenieriaInversaCompatibilidadOEstudio => copiaLicitaCirculacion && cumpleCondicionEspecifica
  | .pruebasFuncionamientoOSeguridad => copiaLicitaCirculacion && cumpleCondicionEspecifica
  | .demostracionLocalComercial => copiaLicitaCirculacion && cumpleCondicionEspecifica

/-- Art. 135 COESC: carga en memoria interna para exclusivo uso personal no constituye reproducción. -/
def cargaEnMemoriaUsoPersonalEsReproduccionArt135 (exclusivoUsoPersonal : Bool) : Bool :=
  !exclusivoUsoPersonal

/-- Art. 136 COESC: aprovechamiento en varias estaciones mediante redes lícito salvo pacto en contrario. -/
def usoEnRedEstacionesLicitoArt136 (pactoProhibitivoExpreso : Bool) : Bool :=
  !pactoProhibitivoExpreso

/-- Art. 137 COESC: adaptación por usuario legítimo para utilización exclusiva no es transformación. -/
def adaptacionUsoExclusivoEsTransformacionArt137 (utilizacionExclusivaUsuarioLegitimo : Bool) : Bool :=
  !utilizacionExclusivaUsuarioLegitimo

/-- Art. 138 COESC: prohibición de transferir adaptaciones o ejemplares salvo junto con matriz y autorización. -/
def transferenciaAdaptacionSoftwareLicitaArt138
    (conjuntamenteConProgramaMatriz autorizacionTitular : Bool) : Bool :=
  conjuntamenteConProgramaMatriz && autorizacionTitular

/-- Art. 139 COESC: aplicabilidad de limitaciones/excepciones de obras literarias al software. -/
def aplicaExcepcionObraLiterariaASoftwareArt139 (cumpleRequisitosExcepcionLiteraria : Bool) : Bool :=
  cumpleRequisitosExcepcionLiteraria

/-- Art. 140 COESC: protección de base de datos por originalidad de selección/disposición, excluyendo
    datos recopilados y el software de fabricación o funcionamiento. -/
def proteccionBaseDatosOriginalArt140
    (esOriginalSeleccionODisposicion recaeSoloSobreDatosOSoftware : Bool) : Bool :=
  esOriginalSeleccionODisposicion && !recaeSoloSobreDatosOSoftware

/-- Art. 143 COESC: preferencia contractual estatal para hardware libre desarrollado en el país. -/
def preferenciaHardwareLibreNacionalArt143 (esHardwareLibreDesarrolladoEnEcuador : Bool) : Bool :=
  esHardwareLibreDesarrolladoEnEcuador

/-- Art. 144 COESC: obligación de prelación Art. 148 en gestión administrativa educativa; exención en
    cátedra e investigación con enseñanza holística. -/
def sujetoAPrelacionSoftwareArt144 (esUsoAdministrativo esCatedraOInvestigacionIES : Bool) : Bool :=
  esUsoAdministrativo && !esCatedraOInvestigacionIES

/-- Art. 145 COESC: evaluación de factibilidad de migración cubriendo los cuatro criterios legales. -/
def evaluacionFactibilidadMigracionCompletaArt145
    (criterios : List CriterioCriticidadSoftwareArt145) : Bool :=
  [ CriterioCriticidadSoftwareArt145.sostenibilidadSolucion
  , CriterioCriticidadSoftwareArt145.costoOportunidad
  , CriterioCriticidadSoftwareArt145.estandaresSeguridad
  , CriterioCriticidadSoftwareArt145.capacidadTecnicaSoporte
  ].all (fun c => criterios.contains c)

/-- Art. 146 COESC: datos reservados y confidenciales por seguridad nacional del Estado deben
    alojarse en centros de datos ubicados en territorio ecuatoriano. -/
def alojamientoDatoPublicoValidoArt146
    (clasificacion : ClasificacionDatoPublicoArt146)
    (cumpleEstandarInternacionalSeguridad centroDatosEnEcuador : Bool) : Bool :=
  if !cumpleEstandarInternacionalSeguridad then false
  else match clasificacion with
    | .reservadoSeguridadNacional => centroDatosEnEcuador
    | .confidencialSeguridadNacional => centroDatosEnEcuador
    | .confidencialOtroMotivo => true
    | .abierto => true

/-- Art. 147 COESC: publicación obligatoria del código fuente de código abierto estatal en SNI;
    reserva excepcional por seguridad nacional, sector estratégico o componente crítico con acceso
    restringido de la versión inmediata anterior. -/
def publicacionCodigoFuentePublicoValidaArt147
    (esSoftwareCodigoAbierto publicadoEnSNI causalReservaLegal versionAnteriorRestringida : Bool) : Bool :=
  !esSoftwareCodigoAbierto ||
  (if causalReservaLegal then versionAnteriorRestringida else publicadoEnSNI)

/-- Art. 148 COESC: prelación de contratación pública de software; pronunciamiento de Gobierno
    Electrónico en `30` días, plan de factibilidad de migración en `180` días y ejecución hasta `5` años. -/
def plazoPronunciamientoGobiernoElectronicoDiasArt148 : Dias := ⟨30⟩
def plazoPlanMigracionDiasArt148 : Dias := ⟨180⟩
def plazoEjecucionMigracionAniosArt148 : Anios := ⟨5⟩

def contratacionSoftwarePublicoValidaArt148
    (nivel : NivelPrelacionSoftwareArt148)
    (esActualizacionPreexistente justificacionAutorizada : Bool)
    (diasPronunciamiento diasPresentacionPlan : Dias) (aniosEjecucionMigracion : Anios) : Bool :=
  match nivel with
  | .codigoAbiertoConServiciosVAE => true
  | _ =>
    if esActualizacionPreexistente then true
    else
      justificacionAutorizada &&
      decide (diasPronunciamiento.valor ≤ plazoPronunciamientoGobiernoElectronicoDiasArt148.valor) &&
      decide (diasPresentacionPlan.valor ≤ plazoPlanMigracionDiasArt148.valor) &&
      decide (aniosEjecucionMigracion.valor ≤ plazoEjecucionMigracionAniosArt148.valor)

/-- Art. 149 COESC: obra derivada de código abierto puede ser cerrada salvo prohibición en licencia. -/
def derivadaCodigoAbiertoPuedeCerrarseArt149 (licenciaOriginalProhibeCierre : Bool) : Bool :=
  !licenciaOriginalProhibeCierre

/-- Art. 150 COESC: prohibición absoluta de agentes/mecanismos de extracción de información sin
    autorización y conocimiento de la entidad adquiriente. -/
def softwareConAgenteExtraccionSinAutorizacionArt150
    (instalaAgenteExtraccion autorizadoYConocidoPorEntidad : Bool) : Bool :=
  !instalaAgenteExtraccion || autorizadoYConocidoPorEntidad

/-- Art. 151 COESC: oferta de computadores/móviles con alternativa abierta o cerrada y desglose de precios. -/
def ofertaDispositivoComputoValidaArt151
    (admiteMasDeUnSO ofreceAlternativaExistente muestraPrecioHardwareYLicenciaSeparado : Bool) : Bool :=
  (!admiteMasDeUnSO || ofreceAlternativaExistente) && muestraPrecioHardwareYLicenciaSeparado

/-- Art. 154 COESC: contrato de obra audiovisual garantiza remuneración irrenunciable por alquiler y
    porcentaje en exhibición pública con precio de entrada. -/
def contratoObraAudiovisualConformeArt154
    (reconoceRemuneracionAlquiler reconocePorcentajeExhibicionPublicaConEntrada : Bool) : Bool :=
  reconoceRemuneracionAlquiler && reconocePorcentajeExhibicionPublicaConEntrada

/-- Art. 156 COESC: autor arquitectónico no puede oponerse a modificación ni demolición, pero sí exigir
    supresión de su nombre en obra modificada. -/
def derechosAutorObraArquitectonicaArt156
    (puedeOponerseAModificacionODemolicion puedeExigirExcluirNombre : Bool) : Bool :=
  !puedeOponerseAModificacionODemolicion && puedeExigirExcluirNombre

/-- Art. 157 COESC: adquisición del proyecto arquitectónico habilita su ejecución, pero uso en otras
    obras requiere consentimiento del autor. -/
def usoProyectoArquitectonicoValidoArt157 (esMismaObraAdquirida tieneConsentimientoAutor : Bool) : Bool :=
  esMismaObraAdquirida || tieneConsentimientoAutor

/-- Art. 158 COESC: derecho de participación en reventa de obra plástica o manuscrito original:
    participación >= `5 %` (`500` bps) si precio de reventa > primera venta; prescripción de `2` años. -/
def minParticipacionReventaBpsArt158 : PuntosBase := ⟨500⟩
def prescripcionReventaAniosArt158 : Anios := ⟨2⟩

def derechoParticipacionReventaValidoArt158
    (enSubastaOConComerciante : Bool) (precioPrimeraVenta precioReventa : CentavosUSD)
    (participacionBps : PuntosBase) (aniosDesdeReventa : Anios) : Bool :=
  enSubastaOConComerciante &&
  decide (precioReventa.valor > precioPrimeraVenta.valor) &&
  decide (participacionBps.valor ≥ minParticipacionReventaBpsArt158.valor) &&
  decide (aniosDesdeReventa.valor ≤ prescripcionReventaAniosArt158.valor)

/-- Art. 159 COESC: notificación obligatoria de reventa dentro de `3` meses posteriores. -/
def plazoNotificacionReventaMesesArt159 : Meses := ⟨3⟩

def notificacionReventaEnPlazoArt159 (mesesDesdeReventa : Meses) (conDocumentacion : Bool) : Bool :=
  conDocumentacion && decide (mesesDesdeReventa.valor ≤ plazoNotificacionReventaMesesArt159.valor)

/-- Art. 161 COESC: retrato fotográfico requiere autorización escrita específica salvo componente
    secundario o hecho de actualidad excepcionado. -/
def usoRetratoFotograficoLicitoArt161
    (autorizacionEscritaEspecifica componenteSecundario hechoActualidadExcepcionado : Bool) : Bool :=
  autorizacionEscritaEspecifica || componenteSecundario || hechoActualidadExcepcionado

/-- Art. 163 COESC: heredero/legatario que explota obra previa autorización SENADI deduce gastos y
    `20 %` (`2000` bps) de beneficios a su favor antes del reparto a prorrata. -/
def bonificacionHerederoExplotadorBpsArt163 : PuntosBase := ⟨2000⟩

def calculoBeneficioHerederoExplotadorArt163 (beneficioNetoTrasGastos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase beneficioNetoTrasGastos.valor bonificacionHerederoExplotadorBpsArt163⟩

/-- Art. 164 COESC: enajenación del soporte material no implica cesión ni autorización sobre la obra. -/
def enajenacionSoporteTransfiereDerechoArt164 (_soloEnajenacionSoporte : Bool) : Bool :=
  false

/-- Art. 165 COESC: licitud de licencias libres, abiertas y otros modelos alternativos o renuncia. -/
def licenciaLibreOAbiertaPermitidaArt165 (dispuestaPorTitular : Bool) : Bool :=
  dispuestaPorTitular

/-- Art. 167 COESC: duración supletoria `10` años y acción de revisión por manifiesta desproporción
    dentro de `10` años posteriores a la cesión; nulidad de cesión global futura o compromiso de no crear. -/
def duracionSupletoriaContratoAniosArt167 : Anios := ⟨10⟩
def plazoRevisionDesproporcionAniosArt167 : Anios := ⟨10⟩

def clausulaContratoExplotacionValidaArt167
    (cedeConjuntoObrasFuturas comprometeNoCrear : Bool)
    (aniosDesdeCesionRevision : Anios) : Bool :=
  !cedeConjuntoObrasFuturas &&
  !comprometeNoCrear &&
  decide (aniosDesdeCesionRevision.valor ≤ plazoRevisionDesproporcionAniosArt167.valor)

def duracionContratoAplicableArt167 (pactada : Option Anios) : Anios :=
  match pactada with
  | some a => a
  | none => duracionSupletoriaContratoAniosArt167

/-- Art. 168 COESC: presunción de no exclusividad en cesión; sublicencia en exclusiva salvo pacto,
    prohibida en no exclusiva salvo pacto. -/
def cesionEsExclusivaArt168 (estipulacionExpresaExclusiva : Bool) : Bool :=
  estipulacionExpresaExclusiva

def cesionarioPuedeSublicenciarArt168 (esExclusiva pactoPermiteSublicencia pactoProhibeSublicencia : Bool) : Bool :=
  if esExclusiva then !pactoProhibeSublicencia else pactoPermiteSublicencia

/-- Art. 169 COESC: cesión de obras futuras nula salvo dependencia laboral o género determinado
    que no exceda de `5` años. -/
def maxAniosCesionObraFuturaArt169 : Anios := ⟨5⟩

def cesionObraFuturaValidaArt169
    (bajoDependenciaLaboral generoDeterminado : Bool) (aniosDuracion : Anios) : Bool :=
  bajoDependenciaLaboral ||
  (generoDeterminado && decide (aniosDuracion.valor ≤ maxAniosCesionObraFuturaArt169.valor))

/-- Art. 170 COESC: presunción de no exclusividad en licencia; prohibición de transferir o sublicenciar
    (exclusiva o no) salvo estipulación en contrario. -/
def licenciaEsExclusivaArt170 (estipulacionExpresaExclusiva : Bool) : Bool :=
  estipulacionExpresaExclusiva

def licenciatarioPuedeSublicenciarArt170 (estipulacionPermiteSublicencia : Bool) : Bool :=
  estipulacionPermiteSublicencia

/-- Art. 174 COESC: obligación precontractual de revelar contrato de edición o publicación previa. -/
def deberInformacionPreviaEdicionCumplidoArt174
    (existioContratoOPublicacionPrevia informoAlEditorAntesDeContrato : Bool) : Bool :=
  !existioContratoOPublicacionPrevia || informoAlEditorAntesDeContrato

/-- Art. 175 COESC: prohibición de nuevo contrato o reproducción/distribución durante vigencia territorial. -/
def nuevoContratoEdicionPermitidoArt175
    (dentroVigenciaYAmbito pactoEnContrarioOConsentimientoEditor : Bool) : Bool :=
  !dentroVigenciaYAmbito || pactoEnContrarioOConsentimientoEditor

/-- Art. 176 COESC: editor no puede abreviar, añadir, suprimir o modificar obra sin consentimiento. -/
def publicacionModificadaPorEditorLicitaArt176 (consentimientoAutor : Bool) : Bool :=
  consentimientoAutor

/-- Art. 177 COESC: correcciones previas a impresión; cambios fundamentales no aceptados equivalen a retiro. -/
def modificacionPreImpresionAutorArt177
    (antesDeImpresion implicaCambioFundamental aceptadoPorEditor : Bool) : Bool :=
  antesDeImpresion && (!implicaCambioFundamental || aceptadoPorEditor)

/-- Art. 178 COESC: editor fija precio de venta únicamente a falta de estipulación expresa. -/
def editorFijaPrecioSupletorioArt178 (hayEstipulacionExpresaPrecio : Bool) : Bool :=
  !hayEstipulacionExpresaPrecio

/-- Art. 179 COESC: opción de compra de ejemplares remanentes a costo + `10 %` (`1000` bps) en `30` días. -/
def recargoCompraEjemplaresBpsArt179 : PuntosBase := ⟨1000⟩
def plazoOpcionCompraAutorDiasArt179 : Dias := ⟨30⟩

def precioCompraEjemplaresAutorArt179 (costoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨costoCentavos.valor + aplicarPuntosBase costoCentavos.valor recargoCompraEjemplaresBpsArt179⟩

def opcionCompraAutorEnPlazoArt179 (diasDesdeTerminacion : Dias) : Bool :=
  decide (diasDesdeTerminacion.valor ≤ plazoOpcionCompraAutorDiasArt179.valor)

/-- Art. 180 COESC: contrato de edición termina al concluir plazo o agotarse la edición. -/
def contratoEdicionTerminadoArt180 (plazoConcluido edicionAgotada : Bool) : Bool :=
  plazoConcluido || edicionAgotada

/-- Art. 181 COESC: todo ejemplar editado en el país debe consignar las ocho menciones obligatorias. -/
def ejemplarEditadoCumpleMencionesArt181 (menciones : List MencionObligatoriaEdicionArt181) : Bool :=
  [ MencionObligatoriaEdicionArt181.tituloYAutorOAnonimo
  , MencionObligatoriaEdicionArt181.compiladorAdaptadorOVersion
  , MencionObligatoriaEdicionArt181.reservaDerechosOLicencia
  , MencionObligatoriaEdicionArt181.anioYRegistroDA
  , MencionObligatoriaEdicionArt181.nombreDomicilioEditorEImpresor
  , MencionObligatoriaEdicionArt181.lugarYFechaImpresion
  , MencionObligatoriaEdicionArt181.numeroEdicion
  , MencionObligatoriaEdicionArt181.codigoBarrasISBN
  ].all (fun m => menciones.contains m)

/-- Art. 182 COESC: si el editor edita más ejemplares que los convenidos debe pagar por los
    efectivamente editados. -/
def ejemplaresAPagarPorSobreedicionArt182 (convenidos editados : Nat) : Nat :=
  Nat.max convenidos editados

/-- Art. 183 COESC: liquidación y pago semestral (`6` meses) salvo pacto, más inspección irrestricta. -/
def periodicidadSupletoriaLiquidacionMesesArt183 : Meses := ⟨6⟩

def liquidacionEInspeccionEditorValidaArt183
    (mesesTranscurridos : Meses) (pactoPlazoDiferente permiteExamenEnCualquierMomento : Bool) : Bool :=
  permiteExamenEnCualquierMomento &&
  (pactoPlazoDiferente || decide (mesesTranscurridos.valor ≤ periodicidadSupletoriaLiquidacionMesesArt183.valor))

/-- Art. 184 COESC: quiebra del editor solo termina contrato si no inició la impresión. -/
def quiebraEditorTerminaContratoArt184 (inicioImpresionObra : Bool) : Bool :=
  !inicioImpresionObra

/-- Art. 186 COESC: facultades del editor musical salvo pacto en contrario. -/
def editorMusicalFacultadoArt186 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

/-- Art. 187 COESC: legitimación procesal independiente del editor salvo pacto en contrario. -/
def editorTieneLegitimacionActivaArt187 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

/-- Art. 188 COESC: autorización al productor fonográfico no comprende comunicación pública salvo pacto. -/
def contratoFonograficoIncluyeComunicacionArt188 (pactoExpresoComunicacion : Bool) : Bool :=
  pactoExpresoComunicacion

/-- Art. 189 COESC: liquidación semestral (`6` meses) proporcional al valor vendido y derecho de examen. -/
def liquidacionEInspeccionFonogramaValidaArt189
    (mesesDesdeUltimaLiquidacion : Meses) (pactoPlazoDistinto permiteExamen : Bool) : Bool :=
  permiteExamen &&
  (pactoPlazoDistinto || decide (mesesDesdeUltimaLiquidacion.valor ≤ periodicidadSupletoriaLiquidacionMesesArt183.valor))

/-- Art. 190 COESC: cumplimiento de las cinco menciones obligatorias en soporte de fonogramas. -/
def fonogramaCumpleMencionesArt190 (menciones : List MencionObligatoriaFonogramaArt190) : Bool :=
  [ MencionObligatoriaFonogramaArt190.tituloYAutorOVersion
  , MencionObligatoriaFonogramaArt190.nombresInterpretesODirector
  , MencionObligatoriaFonogramaArt190.simboloPYAnioPrimeraPublicacion
  , MencionObligatoriaFonogramaArt190.razonSocialOMarcaProductor
  , MencionObligatoriaFonogramaArt190.numeroOrdenTiraje
  ].all (fun m => menciones.contains m)

/-- Art. 191 COESC: aplicabilidad de Art. 189 a obra literaria empleada en fonograma. -/
def aplicaLiquidacionObraLiterariaEnFonogramaArt191 (empleadaEnFonograma : Bool) : Bool :=
  empleadaEnFonograma

/-- Art. 192 COESC: exclusividad supletoria del agente `6` meses desde estreno; plazo supletorio de
    primera representación `1` año. -/
def exclusividadAgenteRepresentacionMesesArt192 : Meses := ⟨6⟩
def plazoPrimeraRepresentacionAniosArt192 : Anios := ⟨1⟩

def representacionEnExclusividadYPlazoArt192
    (mesesDesdeEstreno : Meses) (aniosHastaPrimeraRepresentacion : Anios) : Bool :=
  decide (mesesDesdeEstreno.valor ≤ exclusividadAgenteRepresentacionMesesArt192.valor) &&
  decide (aniosHastaPrimeraRepresentacion.valor ≤ plazoPrimeraRepresentacionAniosArt192.valor)

/-- Art. 193 COESC: participación mínima supletoria `10 %` (`1000` bps) en función ordinaria y
    `20 %` (`2000` bps) en estreno, aplicable incluso sobre recaudación potencial gratuita salvo pacto. -/
def porcentajeFuncionOrdinariaBpsArt193 : PuntosBase := ⟨1000⟩
def porcentajeFuncionEstrenoBpsArt193 : PuntosBase := ⟨2000⟩

def regaliaMinimaRepresentacionArt193
    (valorTotalEntradasOPotencial : CentavosUSD) (esEstreno : Bool) : CentavosUSD :=
  let bps := if esEstreno then porcentajeFuncionEstrenoBpsArt193 else porcentajeFuncionOrdinariaBpsArt193
  ⟨aplicarPuntosBase valorTotalEntradasOPotencial.valor bps⟩

/-- Art. 194 COESC: mora en pago habilita suspensión o retención inmediata de recaudaciones. -/
def procedeRetencionOSuspensionPorMoraArt194 (agenteEnMoraPago solicitudAutorORepresentante : Bool) : Bool :=
  agenteEnMoraPago && solicitudAutorORepresentante

/-- Art. 195 COESC: agente puede terminar contrato por rechazo público en `3` primeras funciones o
    caso fortuito/fuerza mayor (perdiendo anticipos). -/
def funcionesRechazoTerminacionArt195 : Nat := 3

def agentePuedeTerminarRepresentacionArt195
    (rechazoPublicoPrimerasFunciones : Nat) (casoFortuitoOFuerzaMayor : Bool) : Bool :=
  casoFortuitoOFuerzaMayor || decide (rechazoPublicoPrimerasFunciones ≥ funcionesRechazoTerminacionArt195)

/-- Art. 197 COESC: autorización de transmisión excluye reemisión salvo pacto; transmisión al exterior
    exige autorización expresa salvo medios digitales/Internet sin pacto en contrario. -/
def transmisionExteriorAutorizadaArt197
    (autorizacionExpresaExterior esMedioDigitalOInternet pactoProhibitivoDigital : Bool) : Bool :=
  autorizacionExpresaExterior || (esMedioDigitalOInternet && !pactoProhibitivoDigital)

/-- Art. 198 COESC: a falta de contrato audiovisual se aplica presunción de cesión del Art. 154. -/
def aplicaPresuncionCesionAudiovisualArt198 (existeContratoAudiovisual : Bool) : Bool :=
  !existeContratoAudiovisual

/-- Art. 199 COESC: prohibición de negociar distribución o comunicación pública audiovisual sin
    convenio previo que garantice pago a autores y artistas intérpretes. -/
def negociacionAudiovisualHabilitadaArt199 (existeConvenioPrevioGarantiaPago : Bool) : Bool :=
  existeConvenioPrevioGarantiaPago

/-- Arts. 202–208 COESC: duración de `70` años post mortem / divulgación / registro y umbral de
    `50` años para obras audiovisuales no divulgadas. -/
def plazoProteccionSetentaAniosArt202 : Anios := ⟨70⟩
def plazoDivulgacionAudiovisualAniosArt206 : Anios := ⟨50⟩

def obraPostumaVigenteArt202 (aniosDesdeMuerteAutor : Anios) : Bool :=
  decide (aniosDesdeMuerteAutor.valor ≤ plazoProteccionSetentaAniosArt202.valor)

def obraAnonimaOSeudonimaVigenteArt203
    (identidadConocidaORevelada : Bool)
    (aniosDesdeAccesoPublico aniosDesdeMuerteAutor : Anios) : Bool :=
  if identidadConocidaORevelada then
    decide (aniosDesdeMuerteAutor.valor ≤ plazoProteccionSetentaAniosArt202.valor)
  else
    decide (aniosDesdeAccesoPublico.valor ≤ plazoProteccionSetentaAniosArt202.valor)

def obraColaboracionVigenteArt204 (aniosDesdeMuerteUltimoCoautor : Anios) : Bool :=
  decide (aniosDesdeMuerteUltimoCoautor.valor ≤ plazoProteccionSetentaAniosArt202.valor)

def parteObraColectivaVigenteArt205 (aniosDesdeDivulgacionParte : Anios) : Bool :=
  decide (aniosDesdeDivulgacionParte.valor ≤ plazoProteccionSetentaAniosArt202.valor)

def obraAudiovisualVigenteArt206
    (divulgadaEnPlazo50Anios : Bool)
    (aniosDesdeDivulgacion aniosDesdeRealizacion : Anios) : Bool :=
  if divulgadaEnPlazo50Anios then
    decide (aniosDesdeDivulgacion.valor ≤ plazoProteccionSetentaAniosArt202.valor)
  else
    decide (aniosDesdeRealizacion.valor ≤ plazoDivulgacionAudiovisualAniosArt206.valor + plazoProteccionSetentaAniosArt202.valor)

def obraFotograficaOArteAplicadoVigenteArt207 (aniosDesdeHechoUlterior : Anios) : Bool :=
  decide (aniosDesdeHechoUlterior.valor ≤ plazoProteccionSetentaAniosArt202.valor)

def obraComunitariaRegistradaVigenteArt208
    (consentimientoColectivoVerificado : Bool) (aniosDesdeRegistro : Anios) : Bool :=
  consentimientoColectivoVerificado &&
  decide (aniosDesdeRegistro.valor ≤ plazoProteccionSetentaAniosArt202.valor)

/-- Art. 209 COESC: cómputo desde fecha exacta del hecho o, si se desconoce, desde 1 de enero del
    año siguiente. -/
def inicioComputoProteccionArt209 (fechaExactaConocida : Bool) : InicioComputoProteccionArt209 :=
  if fechaExactaConocida then .fechaExactaHechoDeterminante else .primeroEneroAnioSiguiente

/-- Art. 210 COESC: cumplidos los plazos, obra en dominio público es de libre uso respetando paternidad. -/
def usoEnDominioPublicoLicitoArt210 (plazoCumplido respetaPaternidadObra : Bool) : Bool :=
  plazoCumplido && respetaPaternidadObra

/-- Art. 212 COESC: limitaciones y excepciones tasadas; plazos `3` años (traducción biblioteca libro),
    `1` año (traducción publicación periódica / indisponibilidad obra huérfana) y `5` años (destrucción
    de grabación efímera); exclusión absoluta por fines religiosos o de proselitismo político y
    exclusión de lucro (num. 28). -/
def plazoTraduccionBibliotecaLibroAniosArt212 : Anios := ⟨3⟩
def plazoTraduccionBibliotecaPeriodicaAniosArt212 : Anios := ⟨1⟩
def plazoGrabacionEfimeraAniosArt212 : Anios := ⟨5⟩

def excepcionDerechoAutorProcedeArt212
    (excepcion : ExcepcionDerechoAutorArt212)
    (finReligiosoOProselitismoPolitico finLucrativo : Bool)
    (aniosTranscurridos : Anios) (valorHistoricoOCultural : Bool) : Bool :=
  if finReligiosoOProselitismoPolitico then false
  else match excepcion with
    | .traduccionBibliotecaObraExtranjera =>
      decide (aniosTranscurridos.valor ≥ plazoTraduccionBibliotecaLibroAniosArt212.valor)
    | .grabacionEfimeraRadiodifusion =>
      valorHistoricoOCultural ||
      decide (aniosTranscurridos.valor ≤ plazoGrabacionEfimeraAniosArt212.valor)
    | .ensenanzaObraHuerfanaOIndisponible =>
      !finLucrativo &&
      decide (aniosTranscurridos.valor > plazoTraduccionBibliotecaPeriodicaAniosArt212.valor)
    | _ => !finLucrativo

/-- Art. 213 COESC: reproducción autorizada por excepción comprende traducción de idioma extranjero y
    distribución en la medida justificada. -/
def traduccionYDistribucionAccesoriasPermitidasArt213
    (reproduccionPermitidaPorExcepcion enMedidaJustificada : Bool) : Bool :=
  reproduccionPermitidaPorExcepcion && enMedidaJustificada

/-- Art. 215 COESC: exención de mencionar autor e intérpretes en obras audiovisuales y fotografías
    publicitarias. -/
def obligacionMencionarAutorPublicitariaArt215 (esObraOFotografiaPublicitaria : Bool) : Bool :=
  !esObraOFotografiaPublicitaria

/-- Art. 216 COESC: aplicación de las limitaciones y excepciones a prestaciones de derechos conexos. -/
def aplicaLimitacionesADerechosConexosArt216 (esPrestacionProtegidaPorConexos : Bool) : Bool :=
  esPrestacionProtegidaPorConexos

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-93", categoria := .regla_determinista, resumen := "Dispone participación del Estado en titularidad de PI y beneficios sobre productos de biodiversidad.", funcionesAsociadas := ["participacionEstatalBiodiversidadPIArt93"] }
  , { unidadId := "art-94", categoria := .regla_mixta, resumen := "Exige participación equitativa mínima para poseedores de conocimientos tradicionales conforme su aporte.", funcionesAsociadas := ["participacionEquitativaConocimientoTradicionalArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Declara irrenunciables los derechos de limitaciones/excepciones y nula toda estipulación contraria.", funcionesAsociadas := ["estipulacionRenunciaLimitacionesValidaArt95"] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Sujeta adquisición y ejercicio de PI a límites de biodiversidad, CT, consumidor, ambiente y competencia.", funcionesAsociadas := ["ejercicioDerechoPIDentroLimitesArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Consagra trato igualitario nacional/extranjero y asimilación de apátridas al país de domicilio.", funcionesAsociadas := ["tratoNacionalYApatridaArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "Exige apoderado domiciliado e inscrito para titulares no domiciliados (y observancia de autor).", funcionesAsociadas := ["cumpleApoderadoNoDomiciliadoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Exige inscripción en SENADI para eficacia de licencias/transferencias y deducción tributaria de regalías.", funcionesAsociadas := ["transferenciaOLicenciaEficazArt99", "deduccionRegaliasPIValidaArt99"] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Cláusula declarativa general de ámbito del Título de derechos de autor y derechos conexos.", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Exime derechos de autor y conexos de registro o formalidades y los separa del objeto material.", funcionesAsociadas := ["proteccionSinFormalidadesEIndependienteSoporteArt101"] }
  , { unidadId := "art-102", categoria := .regla_derrotable, resumen := "Protege expresión original desde creación y excluye ideas, forma única, métodos y matemáticas.", funcionesAsociadas := ["objetoProtegibleDerechoAutorArt102"] }
  , { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Declara independencia de PI industrial y prohíbe que afecte usos en dominio público.", funcionesAsociadas := ["compatibilidadDominioPublicoYPIArt103"] }
  , { unidadId := "art-104", categoria := .definicion, resumen := "Define objeto protegible de obras originales y enumera doce categorías incluidas (software, remezcla).", funcionesAsociadas := ["CategoriaObraProtegidaArt104", "obraOriginalSusceptibleProteccionArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Protege obras derivadas siempre que sean originales y cuenten con autorización del titular originario.", funcionesAsociadas := ["obraDerivadaProtegidaArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Exige respeto a derechos colectivos en creaciones o adaptaciones basadas en prácticas ancestrales.", funcionesAsociadas := ["adaptacionExpresionAncestralValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Excluye textos oficiales y discursos políticos/judiciales salvo derecho de reunirlos en colección.", funcionesAsociadas := ["TipoTextoOficialArt107", "textoExcluidoDerechoAutorArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Reserva calidad de autor exclusivamente a persona natural y habilita titularidad patrimonial jurídica.", funcionesAsociadas := ["puedeSerAutorTitularArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Atribuye a la comunidad la titularidad de obras colectivas indígenas sin autoría identificable.", funcionesAsociadas := ["titularidadObraComunitariaArt109"] }
  , { unidadId := "art-110", categoria := .regla_derrotable, resumen := "Presume legitimación de autor o titular por mención habitual del nombre o seudónimo inequívoco.", funcionesAsociadas := ["presuncionLegitimacionObservanciaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Excluye derecho de autor de sociedad conyugal/de bienes pero incluye beneficios de explotación.", funcionesAsociadas := ["integraSociedadConyugalArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Regula consentimiento de divulgación y explotación divisible o proindiviso de obras en colaboración.", funcionesAsociadas := ["explotacionObraColaboracionValidaArt112"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Atribuye titularidad a autores en IES/IPI con licencia académica y >= 40 % comercial (70 %/100 % emprendimiento).", funcionesAsociadas := ["minParticipacionAutorComercialIESBpsArt114", "participacionEmprendimientoAnio2BpsArt114", "participacionEmprendimientoAnio3BpsArt114", "participacionEmprendimientoTitulacionBpsArt114", "usoComercialObraIESValidoArt114"] }
  , { unidadId := "art-116", categoria := .regla_derrotable, resumen := "Regula titularidad pública en cargos y consultorías LOSNCP y acceso abierto salvo reserva legal.", funcionesAsociadas := ["titularidadYAccesoObraPublicaArt116"] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "Confiere representación legal del autor anónimo al editor cuyo nombre figura hasta revelación.", funcionesAsociadas := ["editorRepresentaObraAnonimaArt117"] }
  , { unidadId := "art-118", categoria := .regla_derrotable, resumen := "Enumera cuatro derechos morales imprescriptibles y extingue exigibilidad de divulgación/integridad tras plazo.", funcionesAsociadas := ["DerechoMoralAutorArt118", "derechoMoralExigibleArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Transfiere ejercicio de derechos morales a causahabientes por duración del plazo patrimonial.", funcionesAsociadas := ["causahabientesEjercenDerechosMoralesArt119"] }
  , { unidadId := "art-120", categoria := .definicion, resumen := "Enumera los seis derechos patrimoniales exclusivos del autor o derechohabiente.", funcionesAsociadas := ["DerechoPatrimonialExclusivoArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Consagra derechos irrenunciables de remuneración equitativa de gestión colectiva obligatoria.", funcionesAsociadas := ["remuneracionEquitativaGestionColectivaArt121"] }
  , { unidadId := "art-125", categoria := .regla_derrotable, resumen := "Fija agotamiento internacional tras primera venta lícita sin afectar exclusividad de arrendamiento.", funcionesAsociadas := ["agotamientoDistribucionAplicaArt125"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Habilita prohibición de importación de copias ilícitas con excepción del equipaje de viajeros.", funcionesAsociadas := ["puedeProhibirImportacionCopiasArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Autoriza implementación de medidas tecnológicas efectivas como cifrado para protección de obras.", funcionesAsociadas := ["medidaTecnologicaPermitidaArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Prohíbe suprimir/alterar información electrónica de gestión de derechos y su tráfico ilícito.", funcionesAsociadas := ["actoSobreInfoGestionDerechosLicitoArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Obliga a titulares a proveer medios para neutralizar medidas tecnológicas ante dominio público o límites.", funcionesAsociadas := ["obligadoProveerMediosNeutralizacionArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Faculta a usuarios a eludir o neutralizar medidas tecnológicas para ejercer limitaciones/excepciones.", funcionesAsociadas := ["elusionParaLimitacionPermitidaArt130"] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Protege software como obra literaria en fuente u objeto, excluyendo formas estándar de desarrollo.", funcionesAsociadas := ["softwareProtegidoComoObraLiterariaArt131"] }
  , { unidadId := "art-132", categoria := .regla_derrotable, resumen := "Permite adaptaciones necesarias del software por propietario o usuario legítimo sin fin comercial.", funcionesAsociadas := ["adaptacionSoftwarePorUsuarioLicitaArt132"] }
  , { unidadId := "art-133", categoria := .regla_derrotable, resumen := "Atribuye titularidad y exclusividad de derivados de software al productor salvo acuerdo.", funcionesAsociadas := ["titularidadProductorSoftwareArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Lista cinco actividades lícitas sobre software sin autorización (respaldo, ingeniería inversa, prueba).", funcionesAsociadas := ["ActividadLicitaSoftwareArt134", "actividadSoftwareSinAutorizacionLicitaArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Excluye del concepto de reproducción la carga en memoria interna para uso personal exclusivo.", funcionesAsociadas := ["cargaEnMemoriaUsoPersonalEsReproduccionArt135"] }
  , { unidadId := "art-136", categoria := .regla_derrotable, resumen := "Declara lícito el aprovechamiento de software en red entre estaciones salvo pacto en contrario.", funcionesAsociadas := ["usoEnRedEstacionesLicitoArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Excluye de transformación la adaptación de software para uso exclusivo del usuario legítimo.", funcionesAsociadas := ["adaptacionUsoExclusivoEsTransformacionArt137"] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Prohíbe transferir adaptaciones de software salvo conjuntamente con programa matriz y autorización.", funcionesAsociadas := ["transferenciaAdaptacionSoftwareLicitaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Extiende limitaciones y excepciones de obras literarias al software.", funcionesAsociadas := ["aplicaExcepcionObraLiterariaASoftwareArt139"] }
  , { unidadId := "art-140", categoria := .regla_derrotable, resumen := "Protege compilaciones/bases de datos originales excluyendo datos puros y software operativo.", funcionesAsociadas := ["proteccionBaseDatosOriginalArt140"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Establece fomento y preferencia de contratación estatal para hardware libre nacional.", funcionesAsociadas := ["preferenciaHardwareLibreNacionalArt143"] }
  , { unidadId := "art-144", categoria := .regla_derrotable, resumen := "Aplica prelación Art. 148 a administración educativa y exime cátedra e investigación con enfoque holístico.", funcionesAsociadas := ["sujetoAPrelacionSoftwareArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Impone evaluación de factibilidad de migración a software libre bajo cuatro criterios de criticidad.", funcionesAsociadas := ["CriterioCriticidadSoftwareArt145", "evaluacionFactibilidadMigracionCompletaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Clasifica datos públicos y exige alojar en Ecuador los reservados y confidenciales por seguridad nacional.", funcionesAsociadas := ["ClasificacionDatoPublicoArt146", "alojamientoDatoPublicoValidoArt146"] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Ordena publicar código fuente abierto estatal y regula reserva excepcional con acceso a versión previa.", funcionesAsociadas := ["publicacionCodigoFuentePublicoValidaArt147"] }
  , { unidadId := "art-148", categoria := .regla_derrotable, resumen := "Fija prelación de 5 niveles, pronunciamiento en 30 días, plan de migración en 180 días y ejecución en 5 años.", funcionesAsociadas := ["NivelPrelacionSoftwareArt148", "plazoPronunciamientoGobiernoElectronicoDiasArt148", "plazoPlanMigracionDiasArt148", "plazoEjecucionMigracionAniosArt148", "contratacionSoftwarePublicoValidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_derrotable, resumen := "Autoriza derivar software de código cerrado desde código abierto salvo prohibición en licencia original.", funcionesAsociadas := ["derivadaCodigoAbiertoPuedeCerrarseArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Prohíbe instalar agentes de extracción de información sin autorización ni conocimiento de entidad.", funcionesAsociadas := ["softwareConAgenteExtraccionSinAutorizacionArt150"] }
  , { unidadId := "art-151", categoria := .regla_derrotable, resumen := "Garantiza libre elección de SO, oferta de software abierto/cerrado y separación de precios hardware/licencia.", funcionesAsociadas := ["ofertaDispositivoComputoValidaArt151"] }
  , { unidadId := "art-152", categoria := .definicion, resumen := "Enumera las cuatro categorías de personas presumidas coautoras de la obra audiovisual.", funcionesAsociadas := ["RolCoautorAudiovisualArt152"] }
  , { unidadId := "art-154", categoria := .regla_derrotable, resumen := "Regula presunción de cesión al productor audiovisual y derechos irrenunciables de alquiler y exhibición.", funcionesAsociadas := ["contratoObraAudiovisualConformeArt154"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Limita oposición del autor arquitectónico a modificaciones/demolición y reconoce derecho a retirar nombre.", funcionesAsociadas := ["derechosAutorObraArquitectonicaArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Autoriza ejecutar obra arquitectónica adquirida pero exige consentimiento para usarla en otras obras.", funcionesAsociadas := ["usoProyectoArquitectonicoValidoArt157"] }
  , { unidadId := "art-158", categoria := .regla_derrotable, resumen := "Establece droit de suite >= 5 % en reventa de originales con plusvalía y prescripción de 2 años.", funcionesAsociadas := ["minParticipacionReventaBpsArt158", "prescripcionReventaAniosArt158", "derechoParticipacionReventaValidoArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Fija solidaridad de intermediarios en reventa y plazo de 3 meses para notificar con documentación.", funcionesAsociadas := ["plazoNotificacionReventaMesesArt159", "notificacionReventaEnPlazoArt159"] }
  , { unidadId := "art-161", categoria := .regla_derrotable, resumen := "Exige autorización escrita específica para usar retrato fotográfico salvo componente secundario o actualidad.", funcionesAsociadas := ["usoRetratoFotograficoLicitoArt161"] }
  , { unidadId := "art-162", categoria := .no_operativa, resumen := "Norma de remisión pura al derecho civil sobre transmisión mortis causa de derechos patrimoniales.", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .regla_mixta, resumen := "Permite explotación por heredero previa autorización SENADI con deducción de gastos y 20 % adicional.", funcionesAsociadas := ["bonificacionHerederoExplotadorBpsArt163", "calculoBeneficioHerederoExplotadorArt163"] }
  , { unidadId := "art-164", categoria := .regla_derrotable, resumen := "Declara transferibles derechos patrimoniales y desvincula enajenación del soporte material de la cesión.", funcionesAsociadas := ["enajenacionSoporteTransfiereDerechoArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Reconoce facultad de disponer derechos mediante licencias libres, abiertas, alternativas o renuncia.", funcionesAsociadas := ["licenciaLibreOAbiertaPermitidaArt165"] }
  , { unidadId := "art-167", categoria := .regla_mixta, resumen := "Fija independencia de modalidades, duración supletoria de 10 años, nulidad futura y revisión en 10 años.", funcionesAsociadas := ["duracionSupletoriaContratoAniosArt167", "plazoRevisionDesproporcionAniosArt167", "clausulaContratoExplotacionValidaArt167", "duracionContratoAplicableArt167"] }
  , { unidadId := "art-168", categoria := .regla_derrotable, resumen := "Regula cesión exclusiva vs no exclusiva y presume no exclusividad salvo estipulación expresa.", funcionesAsociadas := ["cesionEsExclusivaArt168", "cesionarioPuedeSublicenciarArt168"] }
  , { unidadId := "art-169", categoria := .regla_derrotable, resumen := "Anula cesión de obras futuras salvo relación laboral o género determinado hasta por 5 años.", funcionesAsociadas := ["maxAniosCesionObraFuturaArt169", "cesionObraFuturaValidaArt169"] }
  , { unidadId := "art-170", categoria := .regla_derrotable, resumen := "Regula licencias exclusivas/no exclusivas, intransferibilidad salvo pacto y presunción no exclusiva.", funcionesAsociadas := ["licenciaEsExclusivaArt170", "licenciatarioPuedeSublicenciarArt170"] }
  , { unidadId := "art-171", categoria := .estandar_abierto { unidadId := "art-171", conceptoIndeterminado := "Medios necesarios para efectividad de la explotación según naturaleza de la obra y usos vigentes", motivoAbstencion := "Estándar contractual abierto dependiente de la naturaleza de cada obra y usos profesionales o comerciales del sector.", autoridadInterprete := "Jueces civiles competentes y SENADI" }, resumen := "Estándar abierto de diligencia contractual en explotación con participación de beneficios.", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .definicion, resumen := "Define el contrato de edición por cuenta y riesgo del editor.", funcionesAsociadas := [] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Obliga al autor a informar precontractualmente contratos de edición o publicaciones previas.", funcionesAsociadas := ["deberInformacionPreviaEdicionCumplidoArt174"] }
  , { unidadId := "art-175", categoria := .regla_derrotable, resumen := "Prohíbe al autor celebrar nuevo contrato de edición o publicar en el territorio vigente salvo pacto.", funcionesAsociadas := ["nuevoContratoEdicionPermitidoArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Prohíbe al editor publicar abreviaturas, adiciones, supresiones o modificaciones sin consentimiento.", funcionesAsociadas := ["publicacionModificadaPorEditorLicitaArt176"] }
  , { unidadId := "art-177", categoria := .regla_derrotable, resumen := "Regula enmiendas del autor antes de impresión y retiro indemnizable ante cambios fundamentales.", funcionesAsociadas := ["modificacionPreImpresionAutorArt177"] }
  , { unidadId := "art-178", categoria := .regla_derrotable, resumen := "Faculta al editor a fijar precio de venta de ejemplares únicamente a falta de pacto expreso.", funcionesAsociadas := ["editorFijaPrecioSupletorioArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Concede al autor opción de compra de remanentes a costo + 10 % durante 30 días tras terminación.", funcionesAsociadas := ["recargoCompraEjemplaresBpsArt179", "plazoOpcionCompraAutorDiasArt179", "precioCompraEjemplaresAutorArt179", "opcionCompraAutorEnPlazoArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Dispone terminación del contrato de edición por expiración del plazo o agotamiento de edición.", funcionesAsociadas := ["contratoEdicionTerminadoArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Exige ocho menciones obligatorias visibles en todo ejemplar editado en el Ecuador (incluye ISBN).", funcionesAsociadas := ["MencionObligatoriaEdicionArt181", "ejemplarEditadoCumpleMencionesArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Prohíbe sobreedición y obliga al editor a pagar por el mayor número efectivamente editado.", funcionesAsociadas := ["ejemplaresAPagarPorSobreedicionArt182"] }
  , { unidadId := "art-183", categoria := .regla_derrotable, resumen := "Impone liquidación y pago semestral salvo pacto y derecho permanente de inspección del autor.", funcionesAsociadas := ["periodicidadSupletoriaLiquidacionMesesArt183", "liquidacionEInspeccionEditorValidaArt183"] }
  , { unidadId := "art-184", categoria := .regla_derrotable, resumen := "Mantiene contrato pese a quiebra del editor si ya inició impresión y veda cesiones lesivas.", funcionesAsociadas := ["quiebraEditorTerminaContratoArt184"] }
  , { unidadId := "art-185", categoria := .no_operativa, resumen := "Norma de remisión de reglas de edición a obras musicales salvo incompatibilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .regla_derrotable, resumen := "Faculta al editor musical (salvo pacto) a autorizar inclusión fonográfica, sincronización y comunicación.", funcionesAsociadas := ["editorMusicalFacultadoArt186"] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Otorga legitimación procesal independiente al editor salvo pacto en contrario.", funcionesAsociadas := ["editorTieneLegitimacionActivaArt187"] }
  , { unidadId := "art-188", categoria := .regla_derrotable, resumen := "Define contrato de inclusión fonográfica y excluye comunicación pública salvo pacto en contrario.", funcionesAsociadas := ["contratoFonograficoIncluyeComunicacionArt188"] }
  , { unidadId := "art-189", categoria := .regla_derrotable, resumen := "Fija regalía proporcional en fonogramas, liquidación semestral salvo pacto y derecho de examen.", funcionesAsociadas := ["liquidacionEInspeccionFonogramaValidaArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Exige cinco menciones obligatorias en el soporte material de fonogramas (incluye símbolo P y tiraje).", funcionesAsociadas := ["MencionObligatoriaFonogramaArt190", "fonogramaCumpleMencionesArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Extiende reglas de liquidación fonográfica a obras literarias empleadas o declamadas en fonogramas.", funcionesAsociadas := ["aplicaLiquidacionObraLiterariaEnFonogramaArt191"] }
  , { unidadId := "art-192", categoria := .regla_derrotable, resumen := "Regula contrato de representación: exclusividad supletoria de 6 meses desde estreno y plazo de 1 año.", funcionesAsociadas := ["exclusividadAgenteRepresentacionMesesArt192", "plazoPrimeraRepresentacionAniosArt192", "representacionEnExclusividadYPlazoArt192"] }
  , { unidadId := "art-193", categoria := .regla_derrotable, resumen := "Fija participación mínima supletoria del 10 % por función y 20 % en estreno (incluye gratuitas).", funcionesAsociadas := ["porcentajeFuncionOrdinariaBpsArt193", "porcentajeFuncionEstrenoBpsArt193", "regaliaMinimaRepresentacionArt193"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Habilita suspensión o retención inmediata de recaudaciones por mora en pago al autor.", funcionesAsociadas := ["procedeRetencionOSuspensionPorMoraArt194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Permite al agente terminar contrato perdiendo anticipos por rechazo en 3 primeras funciones o fuerza mayor.", funcionesAsociadas := ["funcionesRechazoTerminacionArt195", "agentePuedeTerminarRepresentacionArt195"] }
  , { unidadId := "art-196", categoria := .definicion, resumen := "Define contrato de radiodifusión y lo extiende a cable, hilo, fibra óptica y análogos.", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .regla_derrotable, resumen := "Excluye reemisión salvo pacto y regula autorización expresa al exterior con salvedad digital.", funcionesAsociadas := ["transmisionExteriorAutorizadaArt197"] }
  , { unidadId := "art-198", categoria := .definicion, resumen := "Define contrato de obra audiovisual y remite a cesión presunta Art. 154 ante falta de contrato.", funcionesAsociadas := ["aplicaPresuncionCesionAudiovisualArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Veda negociar distribución o comunicación audiovisual sin convenio previo que garantice pagos.", funcionesAsociadas := ["negociacionAudiovisualHabilitadaArt199"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Fija protección de 70 años para obras póstumas contados desde la muerte del autor.", funcionesAsociadas := ["plazoProteccionSetentaAniosArt202", "obraPostumaVigenteArt202"] }
  , { unidadId := "art-203", categoria := .regla_derrotable, resumen := "Fija 70 años desde accesibilidad para anónimas/seudónimas salvo revelación o seudónimo inequívoco.", funcionesAsociadas := ["obraAnonimaOSeudonimaVigenteArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Computa el plazo de 70 años en obras en colaboración desde la muerte del último coautor.", funcionesAsociadas := ["obraColaboracionVigenteArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Computa protección independiente por cada parte, suplemento o volumen de obra colectiva.", funcionesAsociadas := ["parteObraColectivaVigenteArt205"] }
  , { unidadId := "art-206", categoria := .regla_derrotable, resumen := "Fija 70 años para audiovisual desde divulgación o desde realización si no divulga en 50 años.", funcionesAsociadas := ["plazoDivulgacionAudiovisualAniosArt206", "obraAudiovisualVigenteArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Fija 70 años desde realización, divulgación o publicación ulterior para fotografía y arte aplicado.", funcionesAsociadas := ["obraFotograficaOArteAplicadoVigenteArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Fija 70 años desde registro en SENADI (con consentimiento colectivo) para obras de comunidades.", funcionesAsociadas := ["obraComunitariaRegistradaVigenteArt208"] }
  , { unidadId := "art-209", categoria := .regla_derrotable, resumen := "Computa plazo desde hecho determinante o desde 1 de enero del año siguiente si se desconoce fecha.", funcionesAsociadas := ["InicioComputoProteccionArt209", "inicioComputoProteccionArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Dispone ingreso al dominio público al vencer plazos con obligación de respetar la paternidad.", funcionesAsociadas := ["usoEnDominioPublicoLicitoArt210"] }
  , { unidadId := "art-211", categoria := .estandar_abierto { unidadId := "art-211", conceptoIndeterminado := "Normal explotación de la obra y perjuicio injustificado a legítimos intereses bajo cinco factores", motivoAbstencion := "Prueba cualitativa de los tres pasos y ponderación de uso honrado sin umbrales deterministas en el texto.", autoridadInterprete := "SENADI, jueces competentes y Tribunal de Justicia de la Comunidad Andina" }, resumen := "Estándar abierto de prueba de tres pasos y cinco factores para limitaciones y excepciones.", funcionesAsociadas := [] }
  , { unidadId := "art-212", categoria := .regla_derrotable, resumen := "Catálogo de 30 excepciones sin autorización ni pago (plazos 3, 1 y 5 años) y veto político/religioso.", funcionesAsociadas := ["ExcepcionDerechoAutorArt212", "plazoTraduccionBibliotecaLibroAniosArt212", "plazoTraduccionBibliotecaPeriodicaAniosArt212", "plazoGrabacionEfimeraAniosArt212", "excepcionDerechoAutorProcedeArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Extiende excepciones de reproducción a traducción desde idioma extranjero y distribución justificada.", funcionesAsociadas := ["traduccionYDistribucionAccesoriasPermitidasArt213"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Exime mencionar autor e intérpretes en obras audiovisuales y fotografías publicitarias.", funcionesAsociadas := ["obligacionMencionarAutorPublicitariaArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Aplica limitaciones y excepciones de este Parágrafo a prestaciones protegidas por derechos conexos.", funcionesAsociadas := ["aplicaLimitacionesADerechosConexosArt216"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b2_renuncia_limitaciones_siempre_nula_art95 :
    estipulacionRenunciaLimitacionesValidaArt95 true = false ∧
    estipulacionRenunciaLimitacionesValidaArt95 false = true := by
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b2_textos_oficiales_excluidos_salvo_coleccion_art107 :
    ∀ (t : TipoTextoOficialArt107),
      t ≠ .coleccionAutorizadaDiscursosPoliticos →
      textoExcluidoDerechoAutorArt107 t = true := by
  intro t ht
  cases t <;> first | rfl | contradiction

theorem thm_coesc_b2_autor_siempre_persona_natural_art108 :
    puedeSerAutorTitularArt108 false true = false ∧
    ∀ (s : Bool), puedeSerAutorTitularArt108 true s = true := by
  refine ⟨rfl, ?_⟩
  intro s
  cases s <;> rfl

theorem thm_coesc_b2_regalia_ies_minimo_40_por_ciento_art114 :
    ∀ (a : Anios) (p : PuntosBase) (aut emp : Bool),
      p.valor < 4000 →
      usoComercialObraIESValidoArt114 aut p emp a = false := by
  intro a p aut emp hp
  unfold usoComercialObraIESValidoArt114 participacionEmprendimientoTitulacionBpsArt114
    minParticipacionAutorComercialIESBpsArt114 participacionEmprendimientoAnio2BpsArt114
    participacionEmprendimientoAnio3BpsArt114
  cases aut <;> cases emp
  · simp
  · simp
  · have : ¬(p.valor ≥ 4000) := by omega
    simp [this]
  · by_cases h1 : a.valor ≤ 1
    · have : ¬(p.valor ≥ 4000) := by omega
      simp [h1, this]
    · by_cases h2 : a.valor = 2
      · have h2b : (a.valor == 2) = true := by simp [h2]
        have : ¬(p.valor ≥ 7000) := by omega
        simp [h1, h2b, this]
      · have h2b : (a.valor == 2) = false := by simp [h2]
        have : ¬(p.valor ≥ 10000) := by omega
        simp [h1, h2b, this]

theorem thm_coesc_b2_agotamiento_no_afecta_arrendamiento_art125 :
    ∀ (v : Bool),
      agotamientoDistribucionAplicaArt125 v true = false := by
  intro v
  cases v <;> rfl

theorem thm_coesc_b2_agente_extraccion_sin_autorizacion_prohibido_art150 :
    softwareConAgenteExtraccionSinAutorizacionArt150 true false = false ∧
    ∀ (a : Bool), softwareConAgenteExtraccionSinAutorizacionArt150 false a = true := by
  refine ⟨rfl, ?_⟩
  intro a
  cases a <;> rfl

theorem thm_coesc_b2_reventa_prescribe_a_los_dos_anios_art158 :
    ∀ (sub : Bool) (p1 p2 : CentavosUSD) (bps : PuntosBase) (a : Anios),
      a.valor > 2 →
      derechoParticipacionReventaValidoArt158 sub p1 p2 bps a = false := by
  intro sub p1 p2 bps a ha
  unfold derechoParticipacionReventaValidoArt158 prescripcionReventaAniosArt158
  have h : ¬(a.valor ≤ 2) := by omega
  cases sub <;> simp [h]

theorem thm_coesc_b2_cesion_obra_futura_maximo_5_anios_art169 :
    ∀ (g : Bool) (a : Anios),
      a.valor > 5 →
      cesionObraFuturaValidaArt169 false g a = false := by
  intro g a ha
  unfold cesionObraFuturaValidaArt169 maxAniosCesionObraFuturaArt169
  have h : ¬(a.valor ≤ 5) := by omega
  cases g <;> simp [h]

theorem thm_coesc_b2_audiovisual_prohibido_negociar_sin_garantia_art199 :
    negociacionAudiovisualHabilitadaArt199 false = false ∧
    negociacionAudiovisualHabilitadaArt199 true = true := by
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b2_limitaciones_prohibidas_en_proselitismo_o_religion_art212 :
    ∀ (ex : ExcepcionDerechoAutorArt212) (l v : Bool) (a : Anios),
      excepcionDerechoAutorProcedeArt212 ex true l a v = false := by
  intro ex l v a
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    participacionEstatalBiodiversidadPIArt93 true true = true ∧
    participacionEstatalBiodiversidadPIArt93 true false = false ∧
    participacionEquitativaConocimientoTradicionalArt94 true true = true ∧
    participacionEquitativaConocimientoTradicionalArt94 true false = false ∧
    estipulacionRenunciaLimitacionesValidaArt95 false = true ∧
    estipulacionRenunciaLimitacionesValidaArt95 true = false ∧
    ejercicioDerechoPIDentroLimitesArt96 true true = true ∧
    ejercicioDerechoPIDentroLimitesArt96 true false = false ∧
    tratoNacionalYApatridaArt97 true true = true ∧
    tratoNacionalYApatridaArt97 true false = false ∧
    cumpleApoderadoNoDomiciliadoArt98 false true = true ∧
    cumpleApoderadoNoDomiciliadoArt98 false false = false ∧
    transferenciaOLicenciaEficazArt99 true true = true ∧
    transferenciaOLicenciaEficazArt99 true false = false ∧
    deduccionRegaliasPIValidaArt99 true true = true ∧
    deduccionRegaliasPIValidaArt99 true false = false ∧
    proteccionSinFormalidadesEIndependienteSoporteArt101 false = true ∧
    proteccionSinFormalidadesEIndependienteSoporteArt101 true = false ∧
    objetoProtegibleDerechoAutorArt102 true false false = true ∧
    objetoProtegibleDerechoAutorArt102 true true false = false ∧
    objetoProtegibleDerechoAutorArt102 true false true = false ∧
    compatibilidadDominioPublicoYPIArt103 true true = false ∧
    compatibilidadDominioPublicoYPIArt103 true false = true ∧
    obraOriginalSusceptibleProteccionArt104 .software true true = true ∧
    obraOriginalSusceptibleProteccionArt104 .libroOFolletoOEscrito false true = false ∧
    obraDerivadaProtegidaArt105 true true = true ∧
    obraDerivadaProtegidaArt105 true false = false ∧
    adaptacionExpresionAncestralValidaArt106 true = true ∧
    adaptacionExpresionAncestralValidaArt106 false = false ∧
    textoExcluidoDerechoAutorArt107 .disposicionLegalOReglamentaria = true ∧
    textoExcluidoDerechoAutorArt107 .coleccionAutorizadaDiscursosPoliticos = false ∧
    puedeSerAutorTitularArt108 true true = true ∧
    puedeSerAutorTitularArt108 false true = false ∧
    titularidadObraComunitariaArt109 true false true = true ∧
    titularidadObraComunitariaArt109 true false false = false ∧
    presuncionLegitimacionObservanciaArt110 true false false = true ∧
    presuncionLegitimacionObservanciaArt110 true false true = false ∧
    integraSociedadConyugalArt111 true = true ∧
    integraSociedadConyugalArt111 false = false ∧
    explotacionObraColaboracionValidaArt112 false true false false false = true ∧
    explotacionObraColaboracionValidaArt112 true false false false true = true ∧
    explotacionObraColaboracionValidaArt112 true false false false false = false := by
  decide

example :
    -- Art. 114 fronteras 4000 / 7000 / 10000 bps y años 1, 2, 3
    participacionEmprendimientoTitulacionBpsArt114 ⟨0⟩ = ⟨4000⟩ ∧
    participacionEmprendimientoTitulacionBpsArt114 ⟨1⟩ = ⟨4000⟩ ∧
    participacionEmprendimientoTitulacionBpsArt114 ⟨2⟩ = ⟨7000⟩ ∧
    participacionEmprendimientoTitulacionBpsArt114 ⟨3⟩ = ⟨10000⟩ ∧
    usoComercialObraIESValidoArt114 true ⟨3999⟩ false ⟨1⟩ = false ∧
    usoComercialObraIESValidoArt114 true ⟨4000⟩ false ⟨1⟩ = true ∧
    usoComercialObraIESValidoArt114 true ⟨4001⟩ false ⟨1⟩ = true ∧
    usoComercialObraIESValidoArt114 true ⟨6999⟩ true ⟨2⟩ = false ∧
    usoComercialObraIESValidoArt114 true ⟨7000⟩ true ⟨2⟩ = true ∧
    usoComercialObraIESValidoArt114 true ⟨9999⟩ true ⟨3⟩ = false ∧
    usoComercialObraIESValidoArt114 true ⟨10000⟩ true ⟨3⟩ = true ∧
    titularidadYAccesoObraPublicaArt116 true false true false = true ∧
    titularidadYAccesoObraPublicaArt116 true false false false = false ∧
    titularidadYAccesoObraPublicaArt116 true true false true = true ∧
    editorRepresentaObraAnonimaArt117 true false = true ∧
    editorRepresentaObraAnonimaArt117 true true = false ∧
    derechoMoralExigibleArt118 .reivindicarPaternidad true = true ∧
    derechoMoralExigibleArt118 .ineditaODivulgacion true = false ∧
    causahabientesEjercenDerechosMoralesArt119 true true = true ∧
    causahabientesEjercenDerechosMoralesArt119 true false = false ∧
    remuneracionEquitativaGestionColectivaArt121 true true = true ∧
    remuneracionEquitativaGestionColectivaArt121 true false = false ∧
    agotamientoDistribucionAplicaArt125 true false = true ∧
    agotamientoDistribucionAplicaArt125 true true = false ∧
    puedeProhibirImportacionCopiasArt126 true false = true ∧
    puedeProhibirImportacionCopiasArt126 true true = false ∧
    medidaTecnologicaPermitidaArt127 true = true ∧
    medidaTecnologicaPermitidaArt127 false = false ∧
    actoSobreInfoGestionDerechosLicitoArt128 false false = true ∧
    actoSobreInfoGestionDerechosLicitoArt128 true false = false ∧
    obligadoProveerMediosNeutralizacionArt129 true true = true ∧
    obligadoProveerMediosNeutralizacionArt129 true false = false ∧
    elusionParaLimitacionPermitidaArt130 true = true ∧
    elusionParaLimitacionPermitidaArt130 false = false := by
  decide

example :
    softwareProtegidoComoObraLiterariaArt131 false = true ∧
    softwareProtegidoComoObraLiterariaArt131 true = false ∧
    adaptacionSoftwarePorUsuarioLicitaArt132 true true false = true ∧
    adaptacionSoftwarePorUsuarioLicitaArt132 true true true = false ∧
    titularidadProductorSoftwareArt133 true false = true ∧
    titularidadProductorSoftwareArt133 true true = false ∧
    actividadSoftwareSinAutorizacionLicitaArt134 .copiaSeguridadYArchivo true true = true ∧
    actividadSoftwareSinAutorizacionLicitaArt134 .ingenieriaInversaCompatibilidadOEstudio true false = false ∧
    cargaEnMemoriaUsoPersonalEsReproduccionArt135 true = false ∧
    cargaEnMemoriaUsoPersonalEsReproduccionArt135 false = true ∧
    usoEnRedEstacionesLicitoArt136 false = true ∧
    usoEnRedEstacionesLicitoArt136 true = false ∧
    adaptacionUsoExclusivoEsTransformacionArt137 true = false ∧
    adaptacionUsoExclusivoEsTransformacionArt137 false = true ∧
    transferenciaAdaptacionSoftwareLicitaArt138 true true = true ∧
    transferenciaAdaptacionSoftwareLicitaArt138 false true = false ∧
    aplicaExcepcionObraLiterariaASoftwareArt139 true = true ∧
    aplicaExcepcionObraLiterariaASoftwareArt139 false = false ∧
    proteccionBaseDatosOriginalArt140 true false = true ∧
    proteccionBaseDatosOriginalArt140 true true = false ∧
    preferenciaHardwareLibreNacionalArt143 true = true ∧
    preferenciaHardwareLibreNacionalArt143 false = false ∧
    sujetoAPrelacionSoftwareArt144 true false = true ∧
    sujetoAPrelacionSoftwareArt144 true true = false ∧
    evaluacionFactibilidadMigracionCompletaArt145
      [ .sostenibilidadSolucion, .costoOportunidad
      , .estandaresSeguridad, .capacidadTecnicaSoporte ] = true ∧
    evaluacionFactibilidadMigracionCompletaArt145 [.sostenibilidadSolucion] = false ∧
    alojamientoDatoPublicoValidoArt146 .reservadoSeguridadNacional true true = true ∧
    alojamientoDatoPublicoValidoArt146 .reservadoSeguridadNacional true false = false ∧
    alojamientoDatoPublicoValidoArt146 .abierto true false = true ∧
    publicacionCodigoFuentePublicoValidaArt147 true true false false = true ∧
    publicacionCodigoFuentePublicoValidaArt147 true false true false = false ∧
    -- Art. 148 fronteras 30 días (29,30,31), 180 días (179,180,181) y 5 años (4,5,6)
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨29⟩ ⟨180⟩ ⟨5⟩ = true ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨30⟩ ⟨180⟩ ⟨5⟩ = true ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨31⟩ ⟨180⟩ ⟨5⟩ = false ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨30⟩ ⟨179⟩ ⟨5⟩ = true ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨30⟩ ⟨181⟩ ⟨5⟩ = false ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨30⟩ ⟨180⟩ ⟨4⟩ = true ∧
    contratacionSoftwarePublicoValidaArt148 .otraModalidadConServiciosVAE false true ⟨30⟩ ⟨180⟩ ⟨6⟩ = false ∧
    derivadaCodigoAbiertoPuedeCerrarseArt149 false = true ∧
    derivadaCodigoAbiertoPuedeCerrarseArt149 true = false ∧
    softwareConAgenteExtraccionSinAutorizacionArt150 true false = false ∧
    softwareConAgenteExtraccionSinAutorizacionArt150 false false = true ∧
    ofertaDispositivoComputoValidaArt151 true true true = true ∧
    ofertaDispositivoComputoValidaArt151 true false true = false ∧
    contratoObraAudiovisualConformeArt154 true true = true ∧
    contratoObraAudiovisualConformeArt154 true false = false ∧
    derechosAutorObraArquitectonicaArt156 false true = true ∧
    derechosAutorObraArquitectonicaArt156 true true = false ∧
    usoProyectoArquitectonicoValidoArt157 false false = false ∧
    usoProyectoArquitectonicoValidoArt157 false true = true := by
  decide

example :
    -- Art. 158 fronteras 500 bps (499,500,501) y 2 años (1,2,3)
    derechoParticipacionReventaValidoArt158 true ⟨1000⟩ ⟨2000⟩ ⟨499⟩ ⟨2⟩ = false ∧
    derechoParticipacionReventaValidoArt158 true ⟨1000⟩ ⟨2000⟩ ⟨500⟩ ⟨2⟩ = true ∧
    derechoParticipacionReventaValidoArt158 true ⟨1000⟩ ⟨2000⟩ ⟨501⟩ ⟨2⟩ = true ∧
    derechoParticipacionReventaValidoArt158 true ⟨1000⟩ ⟨2000⟩ ⟨500⟩ ⟨1⟩ = true ∧
    derechoParticipacionReventaValidoArt158 true ⟨1000⟩ ⟨2000⟩ ⟨500⟩ ⟨3⟩ = false ∧
    -- Art. 159 fronteras 3 meses (2,3,4)
    notificacionReventaEnPlazoArt159 ⟨2⟩ true = true ∧
    notificacionReventaEnPlazoArt159 ⟨3⟩ true = true ∧
    notificacionReventaEnPlazoArt159 ⟨4⟩ true = false ∧
    usoRetratoFotograficoLicitoArt161 false false false = false ∧
    usoRetratoFotograficoLicitoArt161 false true false = true ∧
    -- Art. 163 2000 bps exactos
    calculoBeneficioHerederoExplotadorArt163 ⟨10000⟩ = ⟨2000⟩ ∧
    enajenacionSoporteTransfiereDerechoArt164 true = false ∧
    licenciaLibreOAbiertaPermitidaArt165 true = true ∧
    licenciaLibreOAbiertaPermitidaArt165 false = false ∧
    -- Art. 167 fronteras 10 años (9,10,11)
    clausulaContratoExplotacionValidaArt167 false false ⟨9⟩ = true ∧
    clausulaContratoExplotacionValidaArt167 false false ⟨10⟩ = true ∧
    clausulaContratoExplotacionValidaArt167 false false ⟨11⟩ = false ∧
    duracionContratoAplicableArt167 none = ⟨10⟩ ∧
    duracionContratoAplicableArt167 (some ⟨4⟩) = ⟨4⟩ ∧
    cesionEsExclusivaArt168 false = false ∧
    cesionEsExclusivaArt168 true = true ∧
    cesionarioPuedeSublicenciarArt168 true false false = true ∧
    cesionarioPuedeSublicenciarArt168 false false false = false ∧
    -- Art. 169 fronteras 5 años (4,5,6)
    cesionObraFuturaValidaArt169 false true ⟨4⟩ = true ∧
    cesionObraFuturaValidaArt169 false true ⟨5⟩ = true ∧
    cesionObraFuturaValidaArt169 false true ⟨6⟩ = false ∧
    licenciaEsExclusivaArt170 false = false ∧
    licenciaEsExclusivaArt170 true = true ∧
    licenciatarioPuedeSublicenciarArt170 false = false ∧
    licenciatarioPuedeSublicenciarArt170 true = true ∧
    deberInformacionPreviaEdicionCumplidoArt174 true false = false ∧
    deberInformacionPreviaEdicionCumplidoArt174 true true = true ∧
    nuevoContratoEdicionPermitidoArt175 true false = false ∧
    nuevoContratoEdicionPermitidoArt175 true true = true ∧
    publicacionModificadaPorEditorLicitaArt176 true = true ∧
    publicacionModificadaPorEditorLicitaArt176 false = false ∧
    modificacionPreImpresionAutorArt177 true true false = false ∧
    modificacionPreImpresionAutorArt177 true false false = true ∧
    editorFijaPrecioSupletorioArt178 false = true ∧
    editorFijaPrecioSupletorioArt178 true = false ∧
    -- Art. 179 fronteras 1000 bps y 30 días (29,30,31)
    precioCompraEjemplaresAutorArt179 ⟨10000⟩ = ⟨11000⟩ ∧
    opcionCompraAutorEnPlazoArt179 ⟨29⟩ = true ∧
    opcionCompraAutorEnPlazoArt179 ⟨30⟩ = true ∧
    opcionCompraAutorEnPlazoArt179 ⟨31⟩ = false := by
  decide

example :
    contratoEdicionTerminadoArt180 true false = true ∧
    contratoEdicionTerminadoArt180 false false = false ∧
    ejemplarEditadoCumpleMencionesArt181
      [ .tituloYAutorOAnonimo, .compiladorAdaptadorOVersion, .reservaDerechosOLicencia
      , .anioYRegistroDA, .nombreDomicilioEditorEImpresor, .lugarYFechaImpresion
      , .numeroEdicion, .codigoBarrasISBN ] = true ∧
    ejemplarEditadoCumpleMencionesArt181 [.tituloYAutorOAnonimo] = false ∧
    ejemplaresAPagarPorSobreedicionArt182 100 150 = 150 ∧
    ejemplaresAPagarPorSobreedicionArt182 100 80 = 100 ∧
    -- Art. 183 y 189 fronteras 6 meses (5,6,7)
    liquidacionEInspeccionEditorValidaArt183 ⟨5⟩ false true = true ∧
    liquidacionEInspeccionEditorValidaArt183 ⟨6⟩ false true = true ∧
    liquidacionEInspeccionEditorValidaArt183 ⟨7⟩ false true = false ∧
    quiebraEditorTerminaContratoArt184 false = true ∧
    quiebraEditorTerminaContratoArt184 true = false ∧
    editorMusicalFacultadoArt186 false = true ∧
    editorMusicalFacultadoArt186 true = false ∧
    editorTieneLegitimacionActivaArt187 false = true ∧
    editorTieneLegitimacionActivaArt187 true = false ∧
    contratoFonograficoIncluyeComunicacionArt188 true = true ∧
    contratoFonograficoIncluyeComunicacionArt188 false = false ∧
    liquidacionEInspeccionFonogramaValidaArt189 ⟨5⟩ false true = true ∧
    liquidacionEInspeccionFonogramaValidaArt189 ⟨6⟩ false true = true ∧
    liquidacionEInspeccionFonogramaValidaArt189 ⟨7⟩ false true = false ∧
    fonogramaCumpleMencionesArt190
      [ .tituloYAutorOVersion, .nombresInterpretesODirector, .simboloPYAnioPrimeraPublicacion
      , .razonSocialOMarcaProductor, .numeroOrdenTiraje ] = true ∧
    fonogramaCumpleMencionesArt190 [.tituloYAutorOVersion] = false ∧
    aplicaLiquidacionObraLiterariaEnFonogramaArt191 true = true ∧
    aplicaLiquidacionObraLiterariaEnFonogramaArt191 false = false ∧
    -- Art. 192 fronteras 6 meses (5,6,7) y 1 año (0,1,2)
    representacionEnExclusividadYPlazoArt192 ⟨5⟩ ⟨1⟩ = true ∧
    representacionEnExclusividadYPlazoArt192 ⟨6⟩ ⟨1⟩ = true ∧
    representacionEnExclusividadYPlazoArt192 ⟨7⟩ ⟨1⟩ = false ∧
    representacionEnExclusividadYPlazoArt192 ⟨6⟩ ⟨0⟩ = true ∧
    representacionEnExclusividadYPlazoArt192 ⟨6⟩ ⟨2⟩ = false ∧
    -- Art. 193 exactos 1000 bps y 2000 bps
    regaliaMinimaRepresentacionArt193 ⟨10000⟩ false = ⟨1000⟩ ∧
    regaliaMinimaRepresentacionArt193 ⟨10000⟩ true = ⟨2000⟩ ∧
    procedeRetencionOSuspensionPorMoraArt194 true true = true ∧
    procedeRetencionOSuspensionPorMoraArt194 false true = false ∧
    -- Art. 195 fronteras 3 funciones (2,3,4)
    agentePuedeTerminarRepresentacionArt195 2 false = false ∧
    agentePuedeTerminarRepresentacionArt195 3 false = true ∧
    agentePuedeTerminarRepresentacionArt195 4 false = true := by
  decide

example :
    transmisionExteriorAutorizadaArt197 false true false = true ∧
    transmisionExteriorAutorizadaArt197 false true true = false ∧
    aplicaPresuncionCesionAudiovisualArt198 false = true ∧
    aplicaPresuncionCesionAudiovisualArt198 true = false ∧
    negociacionAudiovisualHabilitadaArt199 true = true ∧
    negociacionAudiovisualHabilitadaArt199 false = false ∧
    -- Arts. 202-208 fronteras 70 años (69,70,71) y 50 años audiovisual
    obraPostumaVigenteArt202 ⟨69⟩ = true ∧
    obraPostumaVigenteArt202 ⟨70⟩ = true ∧
    obraPostumaVigenteArt202 ⟨71⟩ = false ∧
    obraAnonimaOSeudonimaVigenteArt203 false ⟨70⟩ ⟨40⟩ = true ∧
    obraAnonimaOSeudonimaVigenteArt203 false ⟨71⟩ ⟨40⟩ = false ∧
    obraColaboracionVigenteArt204 ⟨70⟩ = true ∧
    obraColaboracionVigenteArt204 ⟨71⟩ = false ∧
    parteObraColectivaVigenteArt205 ⟨70⟩ = true ∧
    parteObraColectivaVigenteArt205 ⟨71⟩ = false ∧
    obraAudiovisualVigenteArt206 true ⟨70⟩ ⟨100⟩ = true ∧
    obraAudiovisualVigenteArt206 true ⟨71⟩ ⟨100⟩ = false ∧
    obraAudiovisualVigenteArt206 false ⟨10⟩ ⟨120⟩ = true ∧
    obraAudiovisualVigenteArt206 false ⟨10⟩ ⟨121⟩ = false ∧
    obraFotograficaOArteAplicadoVigenteArt207 ⟨70⟩ = true ∧
    obraFotograficaOArteAplicadoVigenteArt207 ⟨71⟩ = false ∧
    obraComunitariaRegistradaVigenteArt208 true ⟨70⟩ = true ∧
    obraComunitariaRegistradaVigenteArt208 true ⟨71⟩ = false ∧
    inicioComputoProteccionArt209 true = .fechaExactaHechoDeterminante ∧
    inicioComputoProteccionArt209 false = .primeroEneroAnioSiguiente ∧
    usoEnDominioPublicoLicitoArt210 true true = true ∧
    usoEnDominioPublicoLicitoArt210 true false = false ∧
    -- Art. 212 fronteras 3 años (2,3,4), 1 año (0,1,2) y 5 años (4,5,6)
    excepcionDerechoAutorProcedeArt212 .traduccionBibliotecaObraExtranjera false false ⟨2⟩ false = false ∧
    excepcionDerechoAutorProcedeArt212 .traduccionBibliotecaObraExtranjera false false ⟨3⟩ false = true ∧
    excepcionDerechoAutorProcedeArt212 .traduccionBibliotecaObraExtranjera false false ⟨4⟩ false = true ∧
    excepcionDerechoAutorProcedeArt212 .grabacionEfimeraRadiodifusion false false ⟨4⟩ false = true ∧
    excepcionDerechoAutorProcedeArt212 .grabacionEfimeraRadiodifusion false false ⟨5⟩ false = true ∧
    excepcionDerechoAutorProcedeArt212 .grabacionEfimeraRadiodifusion false false ⟨6⟩ false = false ∧
    excepcionDerechoAutorProcedeArt212 .grabacionEfimeraRadiodifusion false false ⟨6⟩ true = true ∧
    excepcionDerechoAutorProcedeArt212 .ensenanzaObraHuerfanaOIndisponible false false ⟨1⟩ false = false ∧
    excepcionDerechoAutorProcedeArt212 .ensenanzaObraHuerfanaOIndisponible false false ⟨2⟩ false = true ∧
    traduccionYDistribucionAccesoriasPermitidasArt213 true true = true ∧
    traduccionYDistribucionAccesoriasPermitidasArt213 true false = false ∧
    obligacionMencionarAutorPublicitariaArt215 true = false ∧
    obligacionMencionarAutorPublicitariaArt215 false = true ∧
    aplicaLimitacionesADerechosConexosArt216 true = true ∧
    aplicaLimitacionesADerechosConexosArt216 false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque02
