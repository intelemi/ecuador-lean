import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOC.Bloque01

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del Bloque 01 de la
**Ley Orgánica de Comunicación (LOC)** (`ley-organica-de-comunicacion`, `70` unidades:
`art-2` hasta `art-87`, excluyendo unidades ya formalizadas en el módulo base o derogadas).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título I (Arts. 2–9.1): titularidad y aplicación directa, exclusión de internet personal,
    definición de medios y espectro, clasificación territorial (`5%` / `30%`) y restricción
    societaria extranjera, retransmisión, códigos de ética y autorregulación.
  - Título II (Arts. 11–44): difusión de políticas editoriales, prohibición de censura previa y
    excepción de espectáculos para NNA, responsabilidad ulterior y civil, calidad informativa,
    presunción de inocencia, reserva de identidad NNA y violencia de género, entrega de copias
    (`5` días), inviolabilidad de comunicaciones, cláusula de conciencia, secreto profesional,
    título profesional periodístico y Mecanismo de protección.
  - Título III (Arts. 44.1–54): Sistema de Comunicación Social, integración del Consejo (`5` con
    voto + `5` sin voto), requisitos (`4°/2°`, `6%`, `2` y `1` año), destitución (`3/5`, `> 3`
    inasistencias) y Consejo Consultivo (`8` sectores).
  - Título IV (Arts. 60–69): clasificación de contenidos (`I/O/F/E/D/P`), contenidos violentos,
    discriminatorios y sexualmente explícitos, Informe Técnico.
  - Título V (Arts. 70–87): tipos de medios, servicios sociales gratuitos (`24h`, `1h/día`,
    desastres niveles `4`/`5`/alerta roja), retransmisión obligatoria gratuita, estado de
    excepción, medios públicos (`>= 2` en EP), privados y comunitarios (`30%` adicional).
-/

namespace LeyesEc.Fase7B.NivelA.LOC.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo del Bloque 01 (70/70 unidades)
-- ============================================================================

def slugNorma : String := "ley-organica-de-comunicacion"
def codigoPadre : String := "LOC"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-4", "art-5", "art-6", "art-8", "art-9-innum-1", "art-9-1"
  , "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-25", "art-25-innum-1"
  , "art-28", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-37", "art-38", "art-39", "art-41", "art-42", "art-42-1", "art-44"
  , "art-44-1", "art-45", "art-46", "art-47", "art-48", "art-48-1", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-60", "art-62"
  , "art-66", "art-67", "art-68", "art-68-innum-1", "art-68-1", "art-69"
  , "art-70", "art-72", "art-74", "art-75", "art-76", "art-77", "art-78"
  , "art-78-1", "art-79", "art-81", "art-82", "art-84", "art-84-1", "art-85"
  , "art-86", "art-87"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del Bloque 01
-- ============================================================================

inductive UbicacionPersonaArt2 where
  | territorioNacional
  | exteriorJurisdiccionEc
  | exteriorSinJurisdiccionEc
  deriving DecidableEq, Repr, BEq

inductive TipoSoporteArt5 where
  | impreso
  | radio
  | television
  | audioVideoSuscripcion
  | espectroRadioelectrico
  deriving DecidableEq, Repr, BEq

inductive AmbitoCoberturaArt6 where
  | localMedio
  | regional
  | nacional
  deriving DecidableEq, Repr, BEq

inductive TipoRestriccionArt9_1 where
  | codigoEticaPropio
  | leyOrganica
  | leyOrdinariaOReglamento
  | estandarEstatalImpuesto
  deriving DecidableEq, Repr, BEq

inductive TipoActorExpresionArt17 where
  | expresionGeneral
  | espectaculoPublicoProteccionNNA
  | propagandaGuerraUOdio
  deriving DecidableEq, Repr, BEq

inductive TipoDatoPeriodisticoArt22 where
  | verificable
  | cuantitativoNoVerificablePresentadoComoEstimacion
  | cualitativoNoVerificablePresentadoComoSuposicion
  | noVerificableSinCalificacion
  deriving DecidableEq, Repr, BEq

inductive RolActividadPeriodisticaArt42 where
  | permanenteEnMedio
  | cargoComunicacionEntidadPublica
  | espacioOpinion
  | columnaOProgramaEspecializadoOtraRama
  | programaLenguaPueblosONacionalidadesEnMedio
  | actividadEnMedioComunitario
  deriving DecidableEq, Repr, BEq

inductive CausalRiesgoPeriodisticoArt42_1 where
  | estupefacientes
  | contrabando
  | mineriaIlegal
  | traficoIlicitoPersonas
  | trataPersonas
  | corrupcion
  | violenciaCarcelaria
  | conflictoArmado
  | desastreNatural
  | otraDeterminadaMecanismo
  | sinRiesgoExtraordinario
  deriving DecidableEq, Repr, BEq

inductive TipoContenidoArt60 where
  | informativoI
  | opinionO
  | formativoEducativoCulturalF
  | entretenimientoE
  | deportivoD
  | publicitarioP
  deriving DecidableEq, Repr, BEq

inductive FranjaEmisionArt68 where
  | familiarAptaTodoPublico
  | responsabilidadCompartida
  | soloAdultos
  deriving DecidableEq, Repr, BEq

inductive TipoMedioSocialArt70 where
  | publico
  | privado
  | comunitario
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoPublicoArt81 where
  | recursosInstitucion
  | ventaPublicidad
  | comercializacionProductos
  | donacionPatrocinioCooperacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas tipadas (todas usadas en funciones y fronteras)
-- ============================================================================

/-- Art. 6 LOC: hasta `5 %` (`500` bps) de la población nacional define medio local. -/
def umbralCoberturaLocalMaxBpsArt6 : PuntosBase := ⟨500⟩

/-- Art. 6 LOC: más del `5 %` y hasta el `30 %` (`3000` bps) define medio regional. -/
def umbralCoberturaRegionalMaxBpsArt6 : PuntosBase := ⟨3000⟩

/-- Art. 28 LOC: término máximo de `5` días para entregar copias solicitadas. -/
def plazoEntregaCopiasDiasArt28 : Dias := ⟨5⟩

/-- Art. 48 LOC: `5` integrantes con voz y voto en el Consejo. -/
def miembrosConVotoConsejoArt48 : Nat := 5

/-- Art. 48 LOC: `2` representantes de gremios de periodistas (voz sin voto). -/
def representantesPeriodistasConsejoArt48 : Nat := 2

/-- Art. 48 LOC: `3` representantes de medios públicos, privados y comunitarios (voz sin voto). -/
def representantesMediosConsejoArt48 : Nat := 3

/-- Art. 50 LOC: parentesco inhabilitante hasta `4°` grado de consanguinidad. -/
def gradoConsanguinidadMaxArt50 : Nat := 4

/-- Art. 50 LOC: parentesco inhabilitante hasta `2°` grado de afinidad. -/
def gradoAfinidadMaxArt50 : Nat := 2

/-- Art. 50 lit. b LOC: umbral de participación accionaria superior al `6 %` (`600` bps). -/
def porcentajeAccionarioMaxBpsArt50 : PuntosBase := ⟨600⟩

/-- Art. 50 lit. b LOC: carencia de `2` años anteriores para vínculo societario en medios. -/
def aniosCarenciaSocietariaArt50 : Anios := ⟨2⟩

/-- Art. 50 lit. c LOC: carencia de `1` año anterior para dependencia o gerencia en medios. -/
def aniosCarenciaDependenciaArt50 : Anios := ⟨1⟩

/-- Art. 51 LOC: mínimo `3` votos favorables de integrantes del Consejo para destituir. -/
def votosMinDestitucionConsejeroArt51 : Nat := 3

/-- Art. 52 lit. d LOC: inasistencia injustificada a más de `3` sesiones consecutivas. -/
def limiteInasistenciasConsecutivasArt52 : Nat := 3

/-- Art. 54 LOC: `8` delegados de sectores en el Consejo Consultivo. -/
def numeroDelegadosConsultivoArt54 : Nat := 8

/-- Art. 74 lit. a LOC: notificación previa de al menos `24` horas para cadenas. -/
def anticipacionMinCadenaHorasArt74 : Horas := ⟨24⟩

/-- Art. 74 lit. c LOC: `1` hora diaria no acumulable para programas oficiales. -/
def cuotaDiariaTeleeducacionHorasArt74 : Horas := ⟨1⟩

/-- Art. 74 lit. d LOC: desastres/catástrofes de niveles `4` y `5` (o alerta roja). -/
def nivelDesastreUmbralMinArt74 : Nat := 4

/-- Art. 74 lit. d LOC: nivel máximo `5` de desastre/catástrofe. -/
def nivelDesastreUmbralMaxArt74 : Nat := 5

/-- Art. 79 LOC: agrupación de `2` o más medios públicos requiere empresa pública. -/
def minMediosAgrupadosEpArt79 : Nat := 2

/-- Art. 86 num. 2 LOC: puntaje adicional del `30 %` (`3000` bps) a medios comunitarios. -/
def puntajeAdicionalComunitarioBpsArt86 : PuntosBase := ⟨3000⟩

-- ============================================================================
-- 4. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 2 LOC: titularidad de derechos en territorio nacional o exterior bajo jurisdicción ecuatoriana. -/
def esTitularDerechosArt2 (ubicacion : UbicacionPersonaArt2) : Bool :=
  match ubicacion with
  | .territorioNacional => true
  | .exteriorJurisdiccionEc => true
  | .exteriorSinJurisdiccionEc => false

/-- Art. 4 LOC: internet personal fuera del ámbito LOC, salvo acciones civiles o penales de otras leyes. -/
def regimenInternetPersonalArt4 (esEmisionPersonalEnInternet existeInfraccionOtraLey : Bool) : Bool :=
  if esEmisionPersonalEnInternet then !existeInfraccionOtraLey else true

/-- Art. 5 LOC: medios de comunicación social versus espectro radioeléctrico excluido. -/
def esMedioComunicacionSocialArt5 (soporte : TipoSoporteArt5) (difusionMasiva : Bool) : Bool :=
  match soporte with
  | .espectroRadioelectrico => false
  | _ => difusionMasiva

/-- Art. 6 LOC: clasificación territorial (local <= 5%, regional > 5% y <= 30%, nacional > 30%)
    y validez accionaria de medios nacionales. -/
def ambitoCoberturaMedioArt6 (coberturaPoblacionBps : PuntosBase) : AmbitoCoberturaArt6 :=
  if coberturaPoblacionBps.valor ≤ umbralCoberturaLocalMaxBpsArt6.valor then .localMedio
  else if coberturaPoblacionBps.valor ≤ umbralCoberturaRegionalMaxBpsArt6.valor then .regional
  else .nacional

def propiedadPermitidaMedioNacionalArt6 (ambito : AmbitoCoberturaArt6)
    (esOrgExtranjeraNoDomiciliada esCiudadanoExtranjeroSinResidenciaRegular : Bool) : Bool :=
  match ambito with
  | .nacional => !esOrgExtranjeraNoDomiciliada && !esCiudadanoExtranjeroSinResidenciaRegular
  | _ => true

/-- Art. 9 innum. 1 LOC: la mera retransmisión no otorga calidad de medio; redes sociales personales excluidas. -/
def otorgaCalidadMedioPorRetransmisionArt9Innum1 (soloRetransmisionSenal : Bool) : Bool :=
  !soloRetransmisionSenal

/-- Art. 9.1 LOC: publicidad de autorregulación y rango exclusivo de ley orgánica para restricciones. -/
def cumpleAutorregulacionYRestriccionArt9_1 (codigoPublicadoEnWebOAccesible : Bool)
    (tipoRestriccion : TipoRestriccionArt9_1) : Bool :=
  codigoPublicadoEnWebOAccesible &&
  match tipoRestriccion with
  | .codigoEticaPropio => true
  | .leyOrganica => true
  | .leyOrdinariaOReglamento => false
  | .estandarEstatalImpuesto => false

/-- Art. 16 LOC: difusión obligatoria de políticas editoriales y código deontológico. -/
def cumpleDifusionPoliticasYCodigoArt16 (enPortalWebOInstrumentoPublico : Bool) : Bool :=
  enPortalWebOInstrumentoPublico

/-- Art. 17 LOC: prohibición de restricciones y propaganda de guerra/odio; censura previa solo legal en espectáculos para NNA. -/
def regulacionExpresionPermitidaArt17 (tipo : TipoActorExpresionArt17)
    (previstaEnLeyParaNNA sinRestriccionIndirecta : Bool) : Bool :=
  match tipo with
  | .expresionGeneral => sinRestriccionIndirecta
  | .espectaculoPublicoProteccionNNA => previstaEnLeyParaNNA && sinRestriccionIndirecta
  | .propagandaGuerraUOdio => false

/-- Art. 18 LOC: prohibición absoluta de censura previa por autoridad o funcionario público. -/
def actoAutoridadSinCensuraPreviaArt18 (apruebaDesapruebaOVetaPrevioDifusion : Bool) : Bool :=
  !apruebaDesapruebaOVetaPrevioDifusion

/-- Art. 20 LOC: responsabilidad ulterior del medio por contenidos asumidos o no atribuidos explícitamente. -/
def tieneResponsabilidadUlteriorMedioArt20 (asumidoExpresamente atribuidoExplicitamenteAPersona : Bool) : Bool :=
  asumidoExpresamente || !atribuidoExplicitamenteAPersona

/-- Art. 21 LOC: responsabilidad civil por incumplimiento de rectificación/réplica o afectación a derechos, previo debido proceso. -/
def esCivilmenteResponsableArt21 (imputableAfectacionODesacatado debidoProcesoPrevio : Bool) : Bool :=
  imputableAfectacionODesacatado && debidoProcesoPrevio

/-- Art. 22 LOC: información verificada, contrastada, precisa (estimación/suposición) y contextualizada. -/
def cumpleCalidadInformativaArt22 (hechosVerificados versionesContrastadasONegativaConConstancia
    antecedentesContextualizados interesFuenteDeclarado : Bool)
    (tipoDato : TipoDatoPeriodisticoArt22) : Bool :=
  hechosVerificados &&
  versionesContrastadasONegativaConConstancia &&
  antecedentesContextualizados &&
  interesFuenteDeclarado &&
  match tipoDato with
  | .noVerificableSinCalificacion => false
  | _ => true

/-- Art. 25 LOC: presunción de inocencia y deber de informar sentencia absolutoria ejecutoriada a pedido. -/
def cumplePresuncionInocenciaArt25 (tomaPosicionInstitucionalPreviaEjecutoria
    sentenciaInocenciaEjecutoriadaSolicitada informoEnMismoEspacioYCaracteristicas : Bool) : Bool :=
  !tomaPosicionInstitucionalPreviaEjecutoria &&
  (!sentenciaInocenciaEjecutoriadaSolicitada || informoEnMismoEspacioYCaracteristicas)

/-- Art. 25 innum. 1 LOC: prohibición de identificar NNA en infracción penal y víctimas de violencia de género. -/
def publicacionIdentidadPermitidaArt25Innum1 (involucraNNAInfraccionPenal esVictimaViolenciaGenero
    esTestimonioVictimaIndirectaMayorEdad autorizacionVoluntariaExplicita : Bool) : Bool :=
  if involucraNNAInfraccionPenal then false
  else if esVictimaViolenciaGenero then
    esTestimonioVictimaIndirectaMayorEdad && autorizacionVoluntariaExplicita
  else true

/-- Art. 28 LOC: entrega de copias en término no mayor a `5` días tras solicitud escrita fundada. -/
def cumpleEntregaCopiasArt28 (solicitudEscritaYFundada : Bool) (diasTranscurridos : Dias)
    (entregada : Bool) : Bool :=
  !solicitudEscritaYFundada ||
  (entregada && decide (diasTranscurridos.valor ≤ plazoEntregaCopiasDiasArt28.valor))

/-- Art. 30 LOC: prohibición de libre circulación de información protegida expresamente por la ley. -/
def circulacionLibrePermitidaArt30 (protegidaExpresamentePorLey : Bool) : Bool :=
  !protegidaExpresamentePorLey

/-- Art. 31 LOC: inviolabilidad de comunicaciones; grabación prohibida salvo orden judicial en investigación encubierta. -/
def grabacionComunicacionPermitidaArt31 (conocimientoYAutorizacionTerceros
    investigacionEncubiertaAutorizadaPorJuez : Bool) : Bool :=
  conocimientoYAutorizacionTerceros || investigacionEncubiertaAutorizadaPorJuez

/-- Art. 33 LOC: derecho a formar medios salvo inhabilidad constitucional/legal de grupos financieros o empresariales. -/
def puedeFormarMedioArt33 (incursoLimitacionGrupoFinancieroOEmpresarial : Bool) : Bool :=
  !incursoLimitacionGrupoFinancieroOEmpresarial

/-- Art. 37 LOC: mecanismos de accesibilidad para personas con discapacidad en contenidos prioritarios y portales web. -/
def cumpleAccesibilidadDiscapacidadArt37 (esContenidoPrioritario cuentaConSubtitulosSenasOBraille
    portalWebAccesible : Bool) : Bool :=
  portalWebAccesible && (!esContenidoPrioritario || cuentaConSubtitulosSenasOBraille)

/-- Art. 39 LOC: procedencia de cláusula de conciencia y prohibición absoluta de despido por su ejercicio. -/
def procedeClausulaConcienciaArt39 (ordenContradiceCodigoEticaOPrincipios
    textoModificadoPorSuperiorEnContravencion motivada : Bool) : Bool :=
  motivada && (ordenContradiceCodigoEticaOPrincipios || textoModificadoPorSuperiorEnContravencion)

def despidoValidoTrasClausulaArt39 (causalEsEjercicioClausulaConciencia : Bool) : Bool :=
  !causalEsEjercicioClausulaConciencia

/-- Art. 41 LOC: secreto profesional; información obtenida forzadamente carece de valor jurídico. -/
def tieneValorJuridicoInformacionArt41 (obtenidaForzandoSecretoProfesional : Bool) : Bool :=
  !obtenidaForzandoSecretoProfesional

/-- Art. 42 LOC: título profesional en periodismo o comunicación para actividades permanentes y sector público. -/
def puedeEjercerActividadPeriodisticaArt42 (rol : RolActividadPeriodisticaArt42)
    (tieneTituloPeriodismoOComunicacion : Bool) : Bool :=
  match rol with
  | .permanenteEnMedio => tieneTituloPeriodismoOComunicacion
  | .cargoComunicacionEntidadPublica => tieneTituloPeriodismoOComunicacion
  | _ => true

/-- Art. 42.1 LOC: calificación de actividad de riesgo periodístico para activar medidas del Mecanismo. -/
def procedeMecanismoProteccionArt42_1 (causal : CausalRiesgoPeriodisticoArt42_1)
    (riesgoVidaTrabajadorComunicacion : Bool) : Bool :=
  match causal with
  | .sinRiesgoExtraordinario => false
  | _ => riesgoVidaTrabajadorComunicacion

/-- Art. 44 LOC: exigibilidad de derechos laborales y remunerativos, salvo participación voluntaria comunitaria. -/
def exigibleRemuneracionLaboralArt44 (esMedioComunitarioSoloVoluntario : Bool) : Bool :=
  !esMedioComunitarioSoloVoluntario

/-- Art. 48 LOC: integración válida del Consejo (`5` con voto, `2` periodistas y `3` medios sin voto). -/
def composicionConsejoValidaArt48 (conVoto periodistasSinVoto mediosSinVoto : Nat) : Bool :=
  conVoto == miembrosConVotoConsejoArt48 &&
  periodistasSinVoto == representantesPeriodistasConsejoArt48 &&
  mediosSinVoto == representantesMediosConsejoArt48

/-- Art. 50 LOC: requisitos e inhabilidades de integrantes del Consejo (`4°/2°`, `> 6%`, `2` y `1` año). -/
def cumpleRequisitosConsejeroArt50 (ecuatorianoOResidenteLegal goceDerechosPoliticos sinProhibicionCreLosep
    vinculoSocioMayor6Porciento2Anios ejercicioGerenciaODependencia1Anio
    parentescoConsangSocio parentescoAfinSocio
    parentescoConsangEjecutivo parentescoAfinEjecutivo : Bool)
    (porcentajeSocioBps : PuntosBase) (aniosDesdeVinculoSocio aniosDesdeDependencia : Anios)
    (gradoConsangSocio gradoAfinSocio gradoConsangEjecutivo gradoAfinEjecutivo : Nat) : Bool :=
  let inhabilidadSocio :=
    vinculoSocioMayor6Porciento2Anios &&
    porcentajeSocioBps.valor > porcentajeAccionarioMaxBpsArt50.valor &&
    aniosDesdeVinculoSocio.valor ≤ aniosCarenciaSocietariaArt50.valor &&
    ((parentescoConsangSocio && gradoConsangSocio ≤ gradoConsanguinidadMaxArt50) ||
     (parentescoAfinSocio && gradoAfinSocio ≤ gradoAfinidadMaxArt50))
  let inhabilidadDependencia :=
    ejercicioGerenciaODependencia1Anio &&
    aniosDesdeDependencia.valor ≤ aniosCarenciaDependenciaArt50.valor
  let inhabilidadEjecutivo :=
    (parentescoConsangEjecutivo && gradoConsangEjecutivo ≤ gradoConsanguinidadMaxArt50) ||
    (parentescoAfinEjecutivo && gradoAfinEjecutivo ≤ gradoAfinidadMaxArt50)
  ecuatorianoOResidenteLegal &&
  goceDerechosPoliticos &&
  sinProhibicionCreLosep &&
  !inhabilidadSocio &&
  !inhabilidadDependencia &&
  !inhabilidadEjecutivo

/-- Art. 51 LOC: destitución de consejero requiere falta grave, debido proceso y >= `3` votos de `5`. -/
def procedeDestitucionConsejeroArt51 (faltaGrave debidoProceso : Bool) (votosFavorables : Nat) : Bool :=
  faltaGrave &&
  debidoProceso &&
  votosFavorables ≥ votosMinDestitucionConsejeroArt51 &&
  votosFavorables ≤ miembrosConVotoConsejoArt48

/-- Art. 52 LOC: causales de destitución, incluyendo más de `3` inasistencias consecutivas injustificadas. -/
def configuraCausalDestitucionArt52 (recibioDadivas proselitismoPolitico incompatibilidadPrevia
    otraCausalFuncionPublica : Bool) (inasistenciasConsecutivasInjustificadas : Nat) : Bool :=
  recibioDadivas ||
  proselitismoPolitico ||
  incompatibilidadPrevia ||
  otraCausalFuncionPublica ||
  inasistenciasConsecutivasInjustificadas > limiteInasistenciasConsecutivasArt52

/-- Art. 54 LOC: Consejo Consultivo no vinculante con `8` delegados sin relación de dependencia. -/
def conformacionConsultivoValidaArt54 (delegadosSectores : Nat)
    (sinDependenciaConsejo caracterNoVinculante : Bool) : Bool :=
  delegadosSectores == numeroDelegadosConsultivoArt54 &&
  sinDependenciaConsejo &&
  caracterNoVinculante

/-- Art. 60 LOC: obligación de identificar tipo de contenido y aptitud, con exención radial deportiva. -/
def requiereIdentificarContenidoArt60 (tipo : TipoContenidoArt60)
    (esMedioRadialEnTransmisionDeportiva : Bool) : Bool :=
  match tipo with
  | .publicitarioP => !esMedioRadialEnTransmisionDeportiva
  | _ => true

/-- Art. 62 LOC: prohibición de contenidos discriminatorios o de apología/incitación discriminatoria. -/
def contenidoPermitidoSinDiscriminacionArt62 (menoscabaDerechosHumanos
    apologiaOIncitacionViolenciaDiscriminatoria : Bool) : Bool :=
  !menoscabaDerechosHumanos && !apologiaOIncitacionViolenciaDiscriminatoria

/-- Art. 66 LOC: contenido violento por uso intencional e ilegítimo de fuerza; deportes de contacto son legítimos. -/
def esContenidoViolentoArt66 (usoIntencionalFuerzaFisica esActividadDeportivaContacto : Bool) : Bool :=
  usoIntencionalFuerzaFisica && !esActividadDeportivaContacto

/-- Art. 67 LOC: prohibición absoluta de mensajes que inciten violencia, trata, abuso sexual, odio o guerra. -/
def mensajePermitidoArt67 (incitaViolenciaOuActoIlegal trataOAbusoSexual violenciaAnimal apologiaGuerraUOdio : Bool) : Bool :=
  !incitaViolenciaOuActoIlegal && !trataOAbusoSexual && !violenciaAnimal && !apologiaGuerraUOdio

/-- Art. 68 LOC: contenido sexualmente explícito en franja adultos, o en otras franjas si tiene fin educativo contextualizado. -/
def transmisionSexualExplicitoPermitidaArt68 (franja : FranjaEmisionArt68)
    (finalidadEducativa debidamenteContextualizado : Bool) : Bool :=
  match franja with
  | .soloAdultos => true
  | .responsabilidadCompartida => finalidadEducativa && debidamenteContextualizado
  | .familiarAptaTodoPublico => finalidadEducativa && debidamenteContextualizado

/-- Art. 68 innum. 1 LOC: calificación conceptual de mensajes que motivan violencia de género. -/
def esContenidoViolenciaGeneroArt68Innum1 (orientadoPatronesInferioridadSuperioridadSexo
    difundeEstereotiposGenero : Bool) : Bool :=
  orientadoPatronesInferioridadSuperioridadSexo || difundeEstereotiposGenero

/-- Art. 68.1 LOC: Informe Técnico de Contenido no es vinculante ni requisito procesal, pero debe valorarse si lo pide autoridad. -/
def valoracionInformeTecnicoObligatoriaArt68_1 (solicitadoPorAutoridadPublica : Bool) : Bool :=
  solicitadoPorAutoridadPublica

/-- Art. 74 LOC: servicios sociales gratuitos (`24h` cadena, `1h` diaria no acumulable, desastres niveles `4`/`5` o alerta roja). -/
def obligacionCadenaGratuitaArt74 (esEstadoExcepcion : Bool) (horasAnticipacion : Horas) : Bool :=
  esEstadoExcepcion || horasAnticipacion.valor ≥ anticipacionMinCadenaHorasArt74.valor

def cumpleCuotaTeleeducacionArt74 (horasDiarias : Horas) (esAcumulable : Bool) : Bool :=
  !esAcumulable && horasDiarias.valor == cuotaDiariaTeleeducacionHorasArt74.valor

def procedeVoceriaDesastreArt74 (nivelDesastre : Nat) (alertaRojaDeclarada : Bool) : Bool :=
  alertaRojaDeclarada ||
  (nivelDesastre ≥ nivelDesastreUmbralMinArt74 && nivelDesastre ≤ nivelDesastreUmbralMaxArt74)

/-- Art. 75 LOC: obligación de sistemas de audio y video por suscripción de enlazarse gratuitamente en cadena o excepción. -/
def debeEnlazarseSuscripcionArt75 (cadenaNacionalOLocal estadoExcepcion : Bool) : Bool :=
  cadenaNacionalOLocal || estadoExcepcion

/-- Art. 76 LOC: retransmisión gratuita de TV abierta calificada en sistemas por suscripción sin alterar programación. -/
def retransmisionTvAbiertaValidaArt76 (canalCalificadoPorConsejo cumpleCondicionesTecnicas
    exentoCobroDerechosYSuscriptores respetaProgramacionYPublicidadOriginal : Bool) : Bool :=
  canalCalificadoPorConsejo &&
  cumpleCondicionesTecnicas &&
  exentoCobroDerechosYSuscriptores &&
  respetaProgramacionYPublicidadOriginal

/-- Art. 77 LOC: validez de suspensión de libertad de información en estado de excepción (4 requisitos y límite material). -/
def suspensionLibertadInfoValidaArt77 (estadoExcepcionPrevio cumpleArt164Cre cumpleArt166Cre
    fundamentadoPorEscritoAlcanceYPlazo restringeOtrosDerechosComunicacion : Bool) : Bool :=
  estadoExcepcionPrevio &&
  cumpleArt164Cre &&
  cumpleArt166Cre &&
  fundamentadoPorEscritoAlcanceYPlazo &&
  !restringeOtrosDerechosComunicacion

/-- Art. 78 LOC: constitución válida de medio público con consejo editorial, consejo consultivo y autonomía. -/
def medioPublicoValidoArt78 (tieneConsejoEditorial tieneConsejoConsultivoCiudadano
    autonomiaFinancieraYEditorial : Bool) : Bool :=
  tieneConsejoEditorial && tieneConsejoConsultivoCiudadano && autonomiaFinancieraYEditorial

/-- Art. 79 LOC: agrupación de `2` o más medios públicos exige constitución en empresa pública y consejo editorial por medio. -/
def agrupacionMediosPublicosValidaArt79 (cantidadMedios : Nat)
    (constituidaEmpresaPublica cadaMedioConConsejoEditorial : Bool) : Bool :=
  if cantidadMedios ≥ minMediosAgrupadosEpArt79 then
    constituidaEmpresaPublica && cadaMedioConConsejoEditorial
  else true

/-- Art. 82 LOC: consejo ciudadano de medio público conforme LOPC y sin remuneración. -/
def consejoCiudadanoMedioPublicoValidoArt82 (conformeLopc miembrosRemunerados : Bool) : Bool :=
  conformeLopc && !miembrosRemunerados

/-- Art. 86 num. 2 LOC: puntaje adicional del `30 %` (`3000` bps) para medios comunitarios en concursos de frecuencias. -/
def puntajeConBonusComunitarioArt86 (puntajeEtapa : Nat) (esMedioComunitario : Bool) : Nat :=
  if esMedioComunitario then
    puntajeEtapa + aplicarPuntosBase puntajeEtapa puntajeAdicionalComunitarioBpsArt86
  else puntajeEtapa

/-- Art. 87 LOC: orden de prelación en reinversión de excedentes de medios comunitarios. -/
def destinoExcedentesComunitarioValidoArt87 (priorizoMejoramientoPropioMedio
    remanenteAProyectosComunidad : Bool) : Bool :=
  priorizoMejoramientoPropioMedio && remanenteAProyectosComunidad

-- ============================================================================
-- 5. Clasificación exhaustiva 100 % del Bloque 01 (70/70 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_determinista, resumen := "Titularidad territorial y extraterritorial bajo jurisdicción ecuatoriana; aplicación directa.", funcionesAsociadas := ["esTitularDerechosArt2"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Exclusión de información u opinión personal en internet, salvo acciones civiles/penales.", funcionesAsociadas := ["regimenInternetPersonalArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición de medios de comunicación social y exclusión del espectro radioeléctrico.", funcionesAsociadas := ["TipoSoporteArt5", "esMedioComunicacionSocialArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Umbrales poblacionales local (<=5%), regional (>5%–30%) y nacional (>30%), y restricción extranjera.", funcionesAsociadas := ["ambitoCoberturaMedioArt6", "propiedadPermitidaMedioNacionalArt6"] }
  , { unidadId := "art-8", categoria := .estandar_abierto { unidadId := "art-8", conceptoIndeterminado := "Prevalencia y calidad de contenidos informativos, educativos y culturales", motivoAbstencion := "Estándar cualitativo de prevalencia y calidad sin umbral porcentual en el artículo.", autoridadInterprete := "Consejo de Regulación, Desarrollo y Promoción de la Información y Comunicación" }, resumen := "Deber general cualitativo de difusión prevalente de contenidos de calidad.", funcionesAsociadas := [] }
  , { unidadId := "art-9-innum-1", categoria := .regla_determinista, resumen := "Libertad de expresión en redes sociales y exclusión de mera retransmisión como medio.", funcionesAsociadas := ["otorgaCalidadMedioPorRetransmisionArt9Innum1"] }
  , { unidadId := "art-9-1", categoria := .regla_mixta, resumen := "Autorregulación ética publicada y principio de reserva de ley orgánica para restricciones.", funcionesAsociadas := ["cumpleAutorregulacionYRestriccionArt9_1"] }
  , { unidadId := "art-11", categoria := .estandar_abierto { unidadId := "art-11", conceptoIndeterminado := "Desigualdad real fundada y tiempo necesario de medidas afirmativas", motivoAbstencion := "Alcance y duración dependen de evaluación concreta de desigualdad real sin umbral numérico.", autoridadInterprete := "Autoridades competentes de política pública comunicacional" }, resumen := "Medidas de política pública para superar desigualdad real y fomentar idiomas ancestrales.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "Mandato programático de democratización progresiva de propiedad y acceso.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "Principio declarativo de facilitación de participación ciudadana en comunicación.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa, resumen := "Mandato programático de políticas públicas de comunicación intercultural.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Obligación de difundir políticas editoriales/informativas y código deontológico.", funcionesAsociadas := ["cumpleDifusionPoliticasYCodigoArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Libertad de expresión sin restricciones indirectas; excepción legal en espectáculos para NNA y prohibición de guerra/odio.", funcionesAsociadas := ["regulacionExpresionPermitidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Prohibición absoluta de censura previa por autoridad o funcionario público.", funcionesAsociadas := ["actoAutoridadSinCensuraPreviaArt18"] }
  , { unidadId := "art-19", categoria := .definicion, resumen := "Definición conceptual de responsabilidad ulterior.", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Imputación de responsabilidad ulterior al medio por contenidos asumidos o sin atribución explícita.", funcionesAsociadas := ["tieneResponsabilidadUlteriorMedioArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Responsabilidad civil indemnizatoria imputable previo debido proceso.", funcionesAsociadas := ["esCivilmenteResponsableArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable, resumen := "Verificación, contrastación, precisión (estimaciones/suposiciones) y contextualización informativa.", funcionesAsociadas := ["cumpleCalidadInformativaArt22"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Presunción de inocencia hasta sentencia ejecutoriada e información obligatoria de inocencia.", funcionesAsociadas := ["cumplePresuncionInocenciaArt25"] }
  , { unidadId := "art-25-innum-1", categoria := .regla_derrotable, resumen := "Prohibición de identificar NNA en infracción penal y víctimas de violencia de género con salvedad expresa.", funcionesAsociadas := ["publicacionIdentidadPermitidaArt25Innum1"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Entrega de copias solicitadas fundadamente en término máximo de 5 días.", funcionesAsociadas := ["cumpleEntregaCopiasArt28"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Prohibición de libre circulación de información protegida expresamente por ley.", funcionesAsociadas := ["circulacionLibrePermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Inviolabilidad de comunicaciones personales salvo investigación encubierta con orden judicial.", funcionesAsociadas := ["grabacionComunicacionPermitidaArt31"] }
  , { unidadId := "art-32", categoria := .estandar_abierto { unidadId := "art-32", conceptoIndeterminado := "Protección integral de NNA y prevención de revictimización", motivoAbstencion := "Estándar protectorio cualitativo remitido a la valoración integral del caso y leyes especiales.", autoridadInterprete := "Jueces competentes y Defensoría del Pueblo" }, resumen := "Protección integral de niñas, niños y adolescentes contra revictimización.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Derecho a formar medios sujeto a limitaciones de entidades financieras y empresariales.", funcionesAsociadas := ["puedeFormarMedioArt33"] }
  , { unidadId := "art-34", categoria := .no_operativa, resumen := "Derecho programático de acceso en igualdad de condiciones a frecuencias en términos de ley.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Derecho declarativo de acceso, capacitación y uso de TIC.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_mixta, resumen := "Accesibilidad para personas con discapacidad (subtítulos, señas, braille y web).", funcionesAsociadas := ["cumpleAccesibilidadDiscapacidadArt37"] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Habilitación ciudadana para veedurías y observatorios sobre medios públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "Cláusula de conciencia motivada y prohibición absoluta de despido por su ejercicio.", funcionesAsociadas := ["procedeClausulaConcienciaArt39", "despidoValidoTrasClausulaArt39"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Secreto profesional e invalidez jurídica absoluta de información obtenida forzadamente.", funcionesAsociadas := ["tieneValorJuridicoInformacionArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Exigencia de título profesional con excepciones para opinión, expertos, lenguas ancestrales y comunitarios.", funcionesAsociadas := ["puedeEjercerActividadPeriodisticaArt42"] }
  , { unidadId := "art-42-1", categoria := .regla_mixta, resumen := "Mecanismo de prevención y protección periodística ante actividades de riesgo.", funcionesAsociadas := ["procedeMecanismoProteccionArt42_1"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Derechos laborales y remunerativos de comunicadores con salvedad comunitaria voluntaria.", funcionesAsociadas := ["exigibleRemuneracionLaboralArt44"] }
  , { unidadId := "art-44-1", categoria := .definicion, resumen := "Definición conceptual del Sistema de Comunicación Social.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Norma orgánica de conformación y rectoría del Sistema de Comunicación Social.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "Enumeración programática de objetivos del Sistema Nacional de Comunicación.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "Naturaleza jurídica, autonomía y representación legal del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Integración del Consejo: 5 miembros con voz y voto, 2 periodistas y 3 medios sin voto.", funcionesAsociadas := ["composicionConsejoValidaArt48"] }
  , { unidadId := "art-48-1", categoria := .no_operativa, resumen := "Remisión a normativa propia de cada instancia para designar miembros del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa, resumen := "Catálogo orgánico de atribuciones y funciones institucionales del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Requisitos e inhabilidades (4°/2°, >6% capital, 2 años societario, 1 año dependencia).", funcionesAsociadas := ["cumpleRequisitosConsejeroArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Destitución de consejero por falta grave con voto favorable de al menos 3 integrantes.", funcionesAsociadas := ["procedeDestitucionConsejeroArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Causales de destitución, incluida inasistencia injustificada a más de 3 sesiones consecutivas.", funcionesAsociadas := ["configuraCausalDestitucionArt52"] }
  , { unidadId := "art-53", categoria := .no_operativa, resumen := "Disposición presupuestaria sobre financiamiento del Consejo desde el PGE.", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Consejo Consultivo no vinculante de 8 delegados sin relación de dependencia.", funcionesAsociadas := ["conformacionConsultivoValidaArt54"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Clasificación de contenidos I/O/F/E/D/P y exención radial en transmisiones deportivas.", funcionesAsociadas := ["TipoContenidoArt60", "requiereIdentificarContenidoArt60"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Prohibición de contenidos discriminatorios o de apología e incitación discriminatoria.", funcionesAsociadas := ["contenidoPermitidoSinDiscriminacionArt62"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "Definición operativa de contenido violento con exclusión de deportes de contacto físico.", funcionesAsociadas := ["esContenidoViolentoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Prohibición absoluta de incitación directa a violencia, trata, abuso, odio o guerra.", funcionesAsociadas := ["mensajePermitidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Franja de adultos para contenido sexualmente explícito salvo fin educativo contextualizado.", funcionesAsociadas := ["transmisionSexualExplicitoPermitidaArt68"] }
  , { unidadId := "art-68-innum-1", categoria := .definicion, resumen := "Definición de contenidos que motivan la violencia de género.", funcionesAsociadas := ["esContenidoViolenciaGeneroArt68Innum1"] }
  , { unidadId := "art-68-1", categoria := .regla_mixta, resumen := "Naturaleza no vinculante del Informe Técnico de Contenido y deber de valoración por autoridad.", funcionesAsociadas := ["valoracionInformeTecnicoObligatoriaArt68_1"] }
  , { unidadId := "art-69", categoria := .no_operativa, resumen := "Remisión normativa a LODC y LORCPM para suspender publicidad engañosa.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "Taxonomía tripartita de medios de comunicación: públicos, privados y comunitarios.", funcionesAsociadas := ["TipoMedioSocialArt70"] }
  , { unidadId := "art-72", categoria := .estandar_abierto { unidadId := "art-72", conceptoIndeterminado := "Participación en igualdad de condiciones en debates y entrevistas electorales", motivoAbstencion := "Estándar editorial de trato equitativo en campaña sin cuota matemática fija en el texto.", autoridadInterprete := "Consejo Nacional Electoral" }, resumen := "Deber de propender a igualdad de condiciones en espacios electorales.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Servicios sociales gratuitos: cadenas (24h), teleeducación (1h/día) y desastres niveles 4–5.", funcionesAsociadas := ["obligacionCadenaGratuitaArt74", "cumpleCuotaTeleeducacionArt74", "procedeVoceriaDesastreArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Enlace obligatorio y gratuito de sistemas por suscripción en cadenas y estados de excepción.", funcionesAsociadas := ["debeEnlazarseSuscripcionArt75"] }
  , { unidadId := "art-76", categoria := .regla_mixta, resumen := "Retransmisión gratuita e íntegra de TV abierta calificada en sistemas por suscripción.", funcionesAsociadas := ["retransmisionTvAbiertaValidaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Condiciones constitucionales y límite material para suspender libertad de información en excepción.", funcionesAsociadas := ["suspensionLibertadInfoValidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Requisitos estructurales obligatorios de medios públicos: consejo editorial y consultivo.", funcionesAsociadas := ["medioPublicoValidoArt78"] }
  , { unidadId := "art-78-1", categoria := .no_operativa, resumen := "Catálogo programático de doce objetivos de los medios públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Agrupación de 2 o más medios públicos en empresa pública conservando consejo editorial.", funcionesAsociadas := ["agrupacionMediosPublicosValidaArt79"] }
  , { unidadId := "art-81", categoria := .definicion, resumen := "Enumeración taxativa de fuentes de financiamiento de los medios públicos.", funcionesAsociadas := ["FuenteFinanciamientoPublicoArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Conformación de consejos ciudadanos bajo LOPC con prohibición de remuneración.", funcionesAsociadas := ["consejoCiudadanoMedioPublicoValidoArt82"] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Definición conceptual de medios de comunicación privados.", funcionesAsociadas := [] }
  , { unidadId := "art-84-1", categoria := .no_operativa, resumen := "Garantía general de explotación comercial competitiva de medios privados.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .definicion, resumen := "Definición conceptual de medios comunitarios y su rentabilidad social.", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .regla_mixta, resumen := "Acciones afirmativas para medios comunitarios, incluido puntaje adicional del 30% en concursos.", funcionesAsociadas := ["puntajeConBonusComunitarioArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Fuentes lícitas y prelación de reinversión de excedentes en medios comunitarios.", funcionesAsociadas := ["destinoExcedentesComunitarioValidoArt87"] }
  ]

-- ============================================================================
-- 6. Teoremas universales (cobertura 100 % y propiedades sustantivas)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_loc_b1_censura_previa_siempre_prohibida :
    ∀ (b : Bool), actoAutoridadSinCensuraPreviaArt18 true = false ∧
      regulacionExpresionPermitidaArt17 .propagandaGuerraUOdio b true = false := by
  intro b
  cases b <;> constructor <;> rfl

theorem thm_loc_b1_clausula_conciencia_impide_despido :
    despidoValidoTrasClausulaArt39 true = false ∧
    ∀ (m : Bool), procedeClausulaConcienciaArt39 false false m = false := by
  constructor
  · rfl
  · intro m
    cases m <;> rfl

theorem thm_loc_b1_secreto_forzado_nulo :
    tieneValorJuridicoInformacionArt41 true = false ∧
    ∀ (a b : Bool), grabacionComunicacionPermitidaArt31 false false = false ∧
      (a = true → grabacionComunicacionPermitidaArt31 a b = true) := by
  constructor
  · rfl
  · intro a b
    constructor
    · rfl
    · intro ha
      subst ha
      rfl

theorem thm_loc_b1_nna_identidad_siempre_protegida :
    ∀ (v m a : Bool),
      publicacionIdentidadPermitidaArt25Innum1 true v m a = false := by
  intro v m a
  rfl

theorem thm_loc_b1_entrega_copias_en_plazo_maximo :
    ∀ (d : Dias), d.valor ≤ 5 →
      cumpleEntregaCopiasArt28 true d true = true := by
  intro d hd
  unfold cumpleEntregaCopiasArt28 plazoEntregaCopiasDiasArt28
  simp [hd]

theorem thm_loc_b1_bonus_comunitario_monotono_30_por_ciento :
    ∀ (p1 p2 : Nat), p1 ≤ p2 →
      puntajeConBonusComunitarioArt86 p1 true ≤ puntajeConBonusComunitarioArt86 p2 true := by
  intro p1 p2 hp
  unfold puntajeConBonusComunitarioArt86
  simp only [↓reduceIte]
  have h1 := aplicarPuntosBase_monotono p1 p2 puntajeAdicionalComunitarioBpsArt86 hp
  omega

theorem thm_loc_b1_suspension_excepcion_no_restringe_otros_derechos :
    ∀ (e a1 a2 f : Bool),
      suspensionLibertadInfoValidaArt77 e a1 a2 f true = false := by
  intro e a1 a2 f
  cases e <;> cases a1 <;> cases a2 <;> cases f <;> rfl

theorem thm_loc_b1_espectro_no_es_medio :
    ∀ (d : Bool), esMedioComunicacionSocialArt5 .espectroRadioelectrico d = false := by
  intro d
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esTitularDerechosArt2 .territorioNacional = true ∧
    esTitularDerechosArt2 .exteriorJurisdiccionEc = true ∧
    esTitularDerechosArt2 .exteriorSinJurisdiccionEc = false ∧
    regimenInternetPersonalArt4 true false = true ∧
    regimenInternetPersonalArt4 true true = false ∧
    esMedioComunicacionSocialArt5 .impreso true = true ∧
    esMedioComunicacionSocialArt5 .espectroRadioelectrico true = false ∧
    ambitoCoberturaMedioArt6 ⟨500⟩ = .localMedio ∧
    ambitoCoberturaMedioArt6 ⟨501⟩ = .regional ∧
    ambitoCoberturaMedioArt6 ⟨3000⟩ = .regional ∧
    ambitoCoberturaMedioArt6 ⟨3001⟩ = .nacional ∧
    propiedadPermitidaMedioNacionalArt6 .nacional true false = false ∧
    propiedadPermitidaMedioNacionalArt6 .regional true false = true ∧
    otorgaCalidadMedioPorRetransmisionArt9Innum1 true = false ∧
    cumpleAutorregulacionYRestriccionArt9_1 true .leyOrganica = true ∧
    cumpleAutorregulacionYRestriccionArt9_1 true .estandarEstatalImpuesto = false ∧
    cumpleDifusionPoliticasYCodigoArt16 true = true ∧
    regulacionExpresionPermitidaArt17 .espectaculoPublicoProteccionNNA true true = true ∧
    regulacionExpresionPermitidaArt17 .propagandaGuerraUOdio true true = false ∧
    actoAutoridadSinCensuraPreviaArt18 false = true ∧
    tieneResponsabilidadUlteriorMedioArt20 false false = true ∧
    tieneResponsabilidadUlteriorMedioArt20 false true = false ∧
    esCivilmenteResponsableArt21 true true = true ∧
    esCivilmenteResponsableArt21 true false = false ∧
    cumpleCalidadInformativaArt22 true true true true .cuantitativoNoVerificablePresentadoComoEstimacion = true ∧
    cumpleCalidadInformativaArt22 true true true true .noVerificableSinCalificacion = false ∧
    cumplePresuncionInocenciaArt25 false true true = true ∧
    cumplePresuncionInocenciaArt25 false true false = false ∧
    publicacionIdentidadPermitidaArt25Innum1 false true true true = true ∧
    publicacionIdentidadPermitidaArt25Innum1 false true false true = false ∧
    cumpleEntregaCopiasArt28 true ⟨5⟩ true = true ∧
    cumpleEntregaCopiasArt28 true ⟨6⟩ true = false ∧
    circulacionLibrePermitidaArt30 false = true ∧
    circulacionLibrePermitidaArt30 true = false ∧
    grabacionComunicacionPermitidaArt31 false true = true ∧
    puedeFormarMedioArt33 false = true ∧
    cumpleAccesibilidadDiscapacidadArt37 true true true = true ∧
    cumpleAccesibilidadDiscapacidadArt37 true false true = false ∧
    procedeClausulaConcienciaArt39 true false true = true ∧
    despidoValidoTrasClausulaArt39 false = true ∧
    tieneValorJuridicoInformacionArt41 false = true ∧
    puedeEjercerActividadPeriodisticaArt42 .permanenteEnMedio false = false ∧
    puedeEjercerActividadPeriodisticaArt42 .espacioOpinion false = true ∧
    procedeMecanismoProteccionArt42_1 .corrupcion true = true ∧
    procedeMecanismoProteccionArt42_1 .sinRiesgoExtraordinario true = false ∧
    exigibleRemuneracionLaboralArt44 false = true ∧
    exigibleRemuneracionLaboralArt44 true = false := by
  decide

example :
    composicionConsejoValidaArt48 5 2 3 = true ∧
    composicionConsejoValidaArt48 4 2 3 = false ∧
    composicionConsejoValidaArt48 6 2 3 = false ∧
    composicionConsejoValidaArt48 5 1 3 = false ∧
    composicionConsejoValidaArt48 5 3 3 = false ∧
    composicionConsejoValidaArt48 5 2 2 = false ∧
    composicionConsejoValidaArt48 5 2 4 = false ∧
    cumpleRequisitosConsejeroArt50 true true true true false true false false false ⟨600⟩ ⟨2⟩ ⟨2⟩ 4 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true true false true false false false ⟨601⟩ ⟨2⟩ ⟨2⟩ 4 3 5 3 = false ∧
    cumpleRequisitosConsejeroArt50 true true true true false true false false false ⟨601⟩ ⟨3⟩ ⟨2⟩ 4 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true true false true false false false ⟨601⟩ ⟨2⟩ ⟨2⟩ 5 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true true false false true false false ⟨601⟩ ⟨2⟩ ⟨2⟩ 5 2 5 3 = false ∧
    cumpleRequisitosConsejeroArt50 true true true true false false true false false ⟨601⟩ ⟨2⟩ ⟨2⟩ 5 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true false true false false false false ⟨600⟩ ⟨3⟩ ⟨1⟩ 5 3 5 3 = false ∧
    cumpleRequisitosConsejeroArt50 true true true false true false false false false ⟨600⟩ ⟨3⟩ ⟨2⟩ 5 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true false false false false true false ⟨600⟩ ⟨3⟩ ⟨2⟩ 5 3 4 3 = false ∧
    cumpleRequisitosConsejeroArt50 true true true false false false false true false ⟨600⟩ ⟨3⟩ ⟨2⟩ 5 3 5 3 = true ∧
    cumpleRequisitosConsejeroArt50 true true true false false false false false true ⟨600⟩ ⟨3⟩ ⟨2⟩ 5 3 5 2 = false ∧
    cumpleRequisitosConsejeroArt50 true true true false false false false false true ⟨600⟩ ⟨3⟩ ⟨2⟩ 5 3 5 3 = true ∧
    procedeDestitucionConsejeroArt51 true true 2 = false ∧
    procedeDestitucionConsejeroArt51 true true 3 = true ∧
    procedeDestitucionConsejeroArt51 true true 5 = true ∧
    procedeDestitucionConsejeroArt51 true true 6 = false ∧
    configuraCausalDestitucionArt52 false false false false 3 = false ∧
    configuraCausalDestitucionArt52 false false false false 4 = true ∧
    conformacionConsultivoValidaArt54 7 true true = false ∧
    conformacionConsultivoValidaArt54 8 true true = true ∧
    conformacionConsultivoValidaArt54 9 true true = false := by
  decide

example :
    requiereIdentificarContenidoArt60 .publicitarioP true = false ∧
    requiereIdentificarContenidoArt60 .informativoI true = true ∧
    contenidoPermitidoSinDiscriminacionArt62 false false = true ∧
    esContenidoViolentoArt66 true false = true ∧
    esContenidoViolentoArt66 true true = false ∧
    mensajePermitidoArt67 false false false false = true ∧
    transmisionSexualExplicitoPermitidaArt68 .soloAdultos false false = true ∧
    transmisionSexualExplicitoPermitidaArt68 .familiarAptaTodoPublico true true = true ∧
    transmisionSexualExplicitoPermitidaArt68 .familiarAptaTodoPublico true false = false ∧
    esContenidoViolenciaGeneroArt68Innum1 false true = true ∧
    valoracionInformeTecnicoObligatoriaArt68_1 true = true ∧
    obligacionCadenaGratuitaArt74 false ⟨23⟩ = false ∧
    obligacionCadenaGratuitaArt74 false ⟨24⟩ = true ∧
    cumpleCuotaTeleeducacionArt74 ⟨1⟩ false = true ∧
    cumpleCuotaTeleeducacionArt74 ⟨2⟩ false = false ∧
    procedeVoceriaDesastreArt74 3 false = false ∧
    procedeVoceriaDesastreArt74 4 false = true ∧
    procedeVoceriaDesastreArt74 5 false = true ∧
    procedeVoceriaDesastreArt74 6 false = false ∧
    debeEnlazarseSuscripcionArt75 true false = true ∧
    retransmisionTvAbiertaValidaArt76 true true true true = true ∧
    suspensionLibertadInfoValidaArt77 true true true true false = true ∧
    medioPublicoValidoArt78 true true true = true ∧
    agrupacionMediosPublicosValidaArt79 1 false false = true ∧
    agrupacionMediosPublicosValidaArt79 2 false true = false ∧
    agrupacionMediosPublicosValidaArt79 2 true true = true ∧
    consejoCiudadanoMedioPublicoValidoArt82 true false = true ∧
    puntajeConBonusComunitarioArt86 10000 true = 13000 ∧
    puntajeConBonusComunitarioArt86 10000 false = 10000 ∧
    destinoExcedentesComunitarioValidoArt87 true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.LOC.Bloque01
