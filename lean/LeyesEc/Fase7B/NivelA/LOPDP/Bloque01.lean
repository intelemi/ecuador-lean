import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOPDP.Bloque01

Formalización granular integral de las 73 unidades del Bloque01 de la
**Ley Orgánica de Protección de Datos Personales (LOPDP)**
(`ley-organica-de-proteccion-de-datos-personales`):
- Ámbito material, territorial, sistema, bases de licitud y consentimiento (Arts. 2–3, 5–9)
- Derechos de información 30d (Art. 12), oposición 15d (Art. 16), portabilidad y exclusiones (Arts. 17–19)
- Protección de NNA >= 15 años (Arts. 21, 24), categorías especiales, fallecidos, crediticio 5a/15d, salud (Arts. 25–32)
- Transferencias, encargo y seguridad (Arts. 33–42), obligaciones y delegado (Arts. 47–51)
- Responsabilidad proactiva y transferencias internacionales (Arts. 52–61)
- Procedimiento administrativo 10d, medidas correctivas, infracciones, APDP y vacatio de 2 años (Arts. 62–77, DG 1–9, DT 1–4).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOPDP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-proteccion-de-datos-personales"
def codigoPadre : String := "LOPDP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-12"
  , "art-16", "art-17", "art-18", "art-19", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-27", "art-28", "art-29", "art-31", "art-32", "art-33", "art-34"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62"
  , "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-74", "art-75", "art-76", "art-77"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ExclusionAmbitoLOPDPArt2 where
  | actividadFamiliarODomestica
  | personaFallecida
  | datosAnonimizados
  | actividadPeriodisticaOEditorial
  | seguridadDefensaDesastres
  | prevencionPersecucionPenal
  | personaJuridica
  deriving DecidableEq, Repr, BEq

inductive RolSistemaProteccionDatosArt5 where
  | titular
  | responsableTratamiento
  | encargadoTratamiento
  | destinatario
  | autoridadProteccionDatos
  | delegadoProteccionDatos
  deriving DecidableEq, Repr, BEq

inductive BaseLicitudArt7 where
  | consentimientoTitular
  | obligacionLegal
  | ordenJudicial
  | misionInteresPublicoPorLey
  | ejecucionContractualOPrecontractual
  | proteccionInteresVital
  | baseAccesoPublico
  | interesLegitimoSinPrevalencia
  deriving DecidableEq, Repr, BEq

inductive ExcepcionDerechosArt18 where
  | solicitanteNoAcreditado
  | obligacionLegalOContractual
  | ordenJudicialOMandatoAutoridad
  | defensaReclamacionesORecursos
  | perjuicioDerechosTerceros
  | obstaculizaActuacionJudicialOAdmin
  | libertadExpresionYOpinion
  | interesVital
  | interesPublicoConEstandares
  | archivoPatrimonioInvestigacionEstadistica
  deriving DecidableEq, Repr, BEq

inductive CapacidadEjercicioNNAArt24 where
  | requiereRepresentanteLegal
  | ejercicioDirectoAdolescente
  | ejercicioPlenoAdulto
  deriving DecidableEq, Repr, BEq

inductive CategoriaEspecialDatosArt25 where
  | datosSensibles
  | datosNNA
  | datosSalud
  | datosDiscapacidadYSustitutos
  deriving DecidableEq, Repr, BEq

inductive CausalTransferenciaSinConsentimientoArt36 where
  | fuentesAccesoPublico
  | relacionJuridicaNecesaria
  | ordenAutoridadCompetente
  | entreAdminPublicasDisociados
  | urgenciaVitalSalud
  | estudioEpidemiologicoInteresPublico
  deriving DecidableEq, Repr, BEq

inductive ExcepcionTransferenciaIntlArt60 where
  | competenciaInstitucional
  | consentimientoExplicitoInformadoRiesgos
  | obligacionLegalORegulatoria
  | ejecucionContractualOPrecontractual
  | interesPublico
  | colaboracionJudicialIntl
  | cooperacionPenal
  | cooperacionEntreEstados
  | operacionesBancariasYBursatiles
  | defensaReclamaciones
  | interesesVitalesConIncapacidad
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt66 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive ViaSancionatoriaArt66 where
  | medidasCorrectivasPrevias
  | procedimientoSancionatorioDirecto
  deriving DecidableEq, Repr, BEq

inductive InfraccionLeveResponsableArt67 where
  | noTramitarOExtemporaneoPeticion
  | noProteccionDisenoYDefecto
  | sinPoliticasProteccionDatos
  | encargadoSinGarantiasSuficientes
  | incumplirMedidasCorrectivas
  deriving DecidableEq, Repr, BEq

inductive InfraccionGraveResponsableArt68 where
  | sinMedidasSeguridadIntegrales
  | usoParaFinesDistintos
  | cesionSinRequisitos
  | sinMetodologiaAnalisisRiesgos
  | sinEvaluacionImpactoObligatoria
  | sinMedidasMitigacionRiesgos
  | noNotificarBrechaAPDPyTitular
  | noNotificarBrechaConAfectacionDerechos
  | sinContratoConfidencialidadEncargado
  | noActualizarRegistroNacional
  | noConsignarEnRegistroNacional
  | noDesignarDelegadoObligatorio
  | impedirAuditoriasAPDP
  | incumplirMedidasTrasSancionLeveOReiteracion
  deriving DecidableEq, Repr, BEq

inductive InfraccionLeveEncargadoArt69 where
  | noColaborarConResponsable
  | noFacilitarAccesoInfoCumplimiento
  | impedirAuditoriasResponsableOAPDP
  | incumplirMedidasCorrectivas
  deriving DecidableEq, Repr, BEq

inductive InfraccionGraveEncargadoArt70 where
  | tratarSinPrincipiosNiDerechos
  | incumplirContratoConResponsable
  | sinContratoConfidencialidadPersonal
  | sinMedidasConfidencialidadIntegridad
  | sinMedidasPreventivasYCorrectivas
  | noSuprimirDatosAlFinalizarEncargo
  | comunicarSinRequisitosLegales
  | incumplirMedidasTrasSancionLeve
  | noNotificarBrechaAlResponsable
  deriving DecidableEq, Repr, BEq

inductive FacultadAPDPArt76 where
  | supervisionYControl
  | potestadSancionadora
  | resolverReclamos
  | auditoriasTecnicas
  | normativaYClausulasEstandar
  | administrarRegistroNacional
  | autorizarTransferenciasIntl
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 LOPDP: sujeción de datos personales en cualquier soporte, salvo exclusiones taxativas;
    datos anonimizados reidentificados vuelven al ámbito de la Ley. -/
def aplicaLOPDPArt2
    (esTratamientoDatosPersonales : Bool)
    (exclusion : Option ExclusionAmbitoLOPDPArt2)
    (datosReidentificados : Bool) : Bool :=
  if !esTratamientoDatosPersonales then false
  else
    match exclusion with
    | none => true
    | some .datosAnonimizados => datosReidentificados
    | some _ => false

/-- Art. 3 LOPDP: aplicación territorial y extraterritorial por domicilio, oferta o control de
    comportamiento en Ecuador, o sumisión contractual/internacional. -/
def aplicaAmbitoTerritorialArt3
    (tratamientoEnEcuador domiciliadoEnEcuador ofertaOControlEnEcuador aplicaPorContratoODerechoIntl : Bool) : Bool :=
  tratamientoEnEcuador || domiciliadoEnEcuador || ofertaOControlEnEcuador || aplicaPorContratoODerechoIntl

/-- Art. 6 LOPDP: prohibición de que reglamentos o normas secundarias limiten derechos LOPDP. -/
def normaSecundariaNoLimitaDerechosArt6 (limitaEjercicioDerechos : Bool) : Bool :=
  !limitaEjercicioDerechos

/-- Art. 7 LOPDP: 8 bases de licitud; la misión de interés público requiere norma con rango de ley. -/
def tratamientoLicitoArt7
    (base : BaseLicitudArt7) (condicionesLegalesCumplidas tieneRangoLey : Bool) : Bool :=
  match base with
  | .misionInteresPublicoPorLey => condicionesLegalesCumplidas && tieneRangoLey
  | _ => condicionesLegalesCumplidas

/-- Art. 8 LOPDP: validez del consentimiento (libre, específico, informado, inequívoco, todas las
    finalidades, no revocado) y licitud no retroactiva previa a la revocación. -/
def consentimientoValidoArt8
    (libre especifico informado inequivoco paraTodasFinalidades revocado : Bool) : Bool :=
  libre && especifico && informado && inequivoco && paraTodasFinalidades && !revocado

def tratamientoPrevioARevocacionLicitoArt8
    (anteriorARevocacion consentimientoEraValido : Bool) : Bool :=
  anteriorARevocacion && consentimientoEraValido

/-- Art. 9 LOPDP: condiciones del tratamiento fundado en interés legítimo. -/
def interesLegitimoValidoArt9
    (datosEstrictamenteNecesarios transparenteAlTitular atiendeRequerimientoRiesgoAPDP : Bool) : Bool :=
  datosEstrictamenteNecesarios && transparenteAlTitular && atiendeRequerimientoRiesgoAPDP

/-- Art. 12 LOPDP: derecho de información; en recolección indirecta dentro de `30` días o
    en la primera comunicación. -/
def plazoInfoIndirectaDiasArt12 : Dias := ⟨30⟩

def deberInformacionCumplidoArt12
    (recoleccionDirecta informadoEnRecogida : Bool)
    (diasDesdeObtencionIndirecta : Dias)
    (primeraComunicacion cumpleDiecisietePuntos : Bool) : Bool :=
  if !cumpleDiecisietePuntos then false
  else if recoleccionDirecta then informadoEnRecogida
  else decide (diasDesdeObtencionIndirecta.valor ≤ plazoInfoIndirectaDiasArt12.valor) || primeraComunicacion

/-- Art. 16 LOPDP: derecho de oposición con plazo de atención de `15` días; en mercadotecnia
    directa no cabe oposición del responsable por motivos imperiosos. -/
def plazoAtencionOposicionDiasArt16 : Dias := ⟨15⟩

def oposicionAtendidaCorrectamenteArt16
    (esMercadotecniaDirecta causalLegalValida acreditaMotivosImperiososOEjercicioReclamacion : Bool)
    (diasRespuesta : Dias) (cesaTratamiento : Bool) : Bool :=
  if decide (diasRespuesta.valor > plazoAtencionOposicionDiasArt16.valor) then false
  else if esMercadotecniaDirecta then cesaTratamiento
  else if !causalLegalValida then true
  else cesaTratamiento || acreditaMotivosImperiososOEjercicioReclamacion

/-- Art. 17 LOPDP: derecho a la portabilidad; improcedente sobre datos inferidos o perfiles. -/
def portabilidadProcedenteArt17
    (consentimiento automatizado volumenRelevante ambitoLaboralOSegSocial esDatoInferidoOPerfil : Bool) : Bool :=
  !esDatoInferidoOPerfil && (consentimiento || automatizado || volumenRelevante || ambitoLaboralOSegSocial)

/-- Art. 18 LOPDP: procedencia de rectificación, eliminación, oposición, anulación y portabilidad
    en ausencia de las 10 excepciones legales. -/
def procedenDerechosARCOPlusArt18 (excepcion : Option ExcepcionDerechosArt18) : Bool :=
  match excepcion with
  | none => true
  | some _ => false

/-- Art. 19 LOPDP: derecho de suspensión del tratamiento y sus excepciones estrictas. -/
def suspensionTratamientoProcedeArt19
    (impugnaExactitud ilicitoSinSupresion necesitaReclamaciones oposicionPendiente : Bool) : Bool :=
  impugnaExactitud || ilicitoSinSupresion || necesitaReclamaciones || oposicionPendiente

def tratamientoDuranteSuspensionLicitoArt19
    (paraReclamaciones protegeDerechosTerceros interesPublicoImportante : Bool) : Bool :=
  paraReclamaciones || protegeDerechosTerceros || interesPublicoImportante

/-- Art. 21 LOPDP: adolescentes desde los `15` años pueden otorgar consentimiento explícito;
    sin autorización expresa o interés público esencial con salvaguardas no procede tratamiento
    de datos sensibles o de NNA. -/
def edadConsentimientoAdolescenteAniosArt21 : Anios := ⟨15⟩

def tratamientoDatosNNAOAdolescenteArt21
    (edadTitular : Anios)
    (autorizacionTitularORepresentante interesPublicoEsencialConSalvaguardas finesClaramenteEspecificados : Bool) : Bool :=
  let consentimientoPropioHabilitado := decide (edadTitular.valor ≥ edadConsentimientoAdolescenteAniosArt21.valor)
  (autorizacionTitularORepresentante && finesClaramenteEspecificados &&
    (consentimientoPropioHabilitado || autorizacionTitularORepresentante)) ||
  interesPublicoEsencialConSalvaguardas

def adolescentePuedeConsentirPorSiArt21 (edadTitular : Anios) : Bool :=
  decide (edadTitular.valor ≥ edadConsentimientoAdolescenteAniosArt21.valor)

/-- Art. 22 LOPDP: consulta pública y gratuita ante el Registro Nacional de Protección de Datos. -/
def consultaRegistroNacionalValidaArt22 (esPublica esGratuita : Bool) : Bool :=
  esPublica && esGratuita

/-- Art. 24 LOPDP: régimen de capacidad progresiva (`15` años ejercicio directo ante APDP/responsable;
    `18` años mayoría de edad) e irrenunciabilidad absoluta de derechos del titular. -/
def edadMinimaEjercicioDirectoNNAArt24 : Anios := ⟨15⟩
def edadMayoriaLegalArt24 : Anios := ⟨18⟩

def clasificarCapacidadEjercicioArt24 (edadTitular : Anios) : CapacidadEjercicioNNAArt24 :=
  if edadTitular.valor ≥ edadMayoriaLegalArt24.valor then .ejercicioPlenoAdulto
  else if edadTitular.valor ≥ edadMinimaEjercicioDirectoNNAArt24.valor then .ejercicioDirectoAdolescente
  else .requiereRepresentanteLegal

def ejercicioDerechosNNAValidoArt24 (edadTitular : Anios) (actuaConRepresentanteLegal : Bool) : Bool :=
  match clasificarCapacidadEjercicioArt24 edadTitular with
  | .requiereRepresentanteLegal => actuaConRepresentanteLegal
  | .ejercicioDirectoAdolescente => true
  | .ejercicioPlenoAdulto => true

def estipulacionRenunciaDerechosNulaArt24 (estipulaRenuncia : Bool) : Bool :=
  !estipulaRenuncia

/-- Art. 27 LOPDP: ejercicio de derechos sobre datos de personas fallecidas. -/
def accesoDatosFallecidoValidoArt27
    (esSucesorODesignado esUltimoRepresentanteNNAOIncapaz contravieneInstruccionEnVida : Bool) : Bool :=
  !contravieneInstruccionEnVida && (esSucesorODesignado || esUltimoRepresentanteNNAOIncapaz)

/-- Art. 28 LOPDP: prohibición de comunicar datos crediticios transcurridos `5` años desde la
    exigibilidad de la obligación y prohibición de finalidad secundaria. -/
def plazoCaducidadDatoCrediticioAniosArt28 : Anios := ⟨5⟩

def comunicacionDatoCrediticioValidaArt28
    (aniosDesdeExigibilidad : Anios) (soloFinalidadCrediticia : Bool) : Bool :=
  soloFinalidadCrediticia &&
  decide (aniosDesdeExigibilidad.valor < plazoCaducidadDatoCrediticioAniosArt28.valor)

/-- Art. 29 LOPDP: acceso gratuito ilimitado del titular y resolución de fuentes crediticias en
    el plazo máximo de `15` días. -/
def plazoResolucionFuenteCrediticiaDiasArt29 : Dias := ⟨15⟩

def resolucionDatoCrediticioValidaArt29
    (diasRespuesta : Dias) (resolucionMotivada accesoGratuito : Bool) : Bool :=
  accesoGratuito && resolucionMotivada &&
  decide (diasRespuesta.valor ≤ plazoResolucionFuenteCrediticiaDiasArt29.valor)

/-- Art. 31 LOPDP: parámetros del tratamiento de datos relativos a la salud. -/
def tratamientoDatosSaludValidoArt31
    (cumpleSecretoProfesional tieneConsentimiento excepcionLegalSanitaria esAnonimizado autorizadoPorAPDPYSanitaria : Bool) : Bool :=
  cumpleSecretoProfesional &&
  (tieneConsentimiento || excepcionLegalSanitaria) &&
  (!esAnonimizado || autorizadoPorAPDPYSanitaria)

/-- Art. 32 LOPDP: tratamiento de datos de salud del SNS para investigación científica. -/
def investigacionSaludSNSValidaArt32
    (finInvestigacionCientifica datosAnonimizados autorizacionAPDPConInformeSanitario : Bool) : Bool :=
  finInvestigacionCientifica && (datosAnonimizados || autorizacionAPDPConInformeSanitario)

/-- Art. 33 LOPDP: transferencia o comunicación a terceros con fines legítimos e información previa. -/
def transferenciaTercerosValidaArt33
    (finesDirectamenteRelacionados tieneCausalLegitimidad consentimientoInformadoFinalidadYTercero : Bool) : Bool :=
  finesDirectamenteRelacionados && tieneCausalLegitimidad && consentimientoInformadoFinalidadYTercero

/-- Art. 34 LOPDP: acceso del encargado para prestación de servicio mediante contrato y devolución/destrucción. -/
def encargoTratamientoValidoArt34
    (contratoClaroYPreciso sigueSoloInstrucciones devuelveODestruyeAlFinalizar : Bool) : Bool :=
  contratoClaroYPreciso && sigueSoloInstrucciones && devuelveODestruyeAlFinalizar

/-- Art. 35 LOPDP: acceso legítimo de tercero prestador de servicio bajo contrato regulado. -/
def accesoTerceroServicioValidoArt35
    (accesoLegitimo contratoClaroYPreciso devuelveODestruyeAlFinalizar : Bool) : Bool :=
  accesoLegitimo && contratoClaroYPreciso && devuelveODestruyeAlFinalizar

/-- Art. 36 LOPDP: 6 causales de transferencia sin consentimiento del titular. -/
def transferenciaSinConsentimientoLicitaArt36
    (causal : CausalTransferenciaSinConsentimientoArt36) (condicionEspecificaCumplida : Bool) : Bool :=
  match causal with
  | .fuentesAccesoPublico => true
  | .relacionJuridicaNecesaria => condicionEspecificaCumplida
  | .ordenAutoridadCompetente => condicionEspecificaCumplida
  | .entreAdminPublicasDisociados => condicionEspecificaCumplida
  | .urgenciaVitalSalud => condicionEspecificaCumplida
  | .estudioEpidemiologicoInteresPublico => condicionEspecificaCumplida

/-- Art. 38 LOPDP: obligatoriedad del mecanismo gubernamental de seguridad de la información. -/
def sujetoAMecanismoGubernamentalArt38
    (sectorPublicoCre225 prestadorServicioPublicoConcesion : Bool) : Bool :=
  sectorPublicoCre225 || prestadorServicioPublicoConcesion

/-- Art. 40 LOPDP: metodología de análisis de riesgos considerando tratamiento, partes y volumen. -/
def metodologiaAnalisisRiesgosValidaArt40
    (particularidadesTratamiento particularidadesPartes categoriasYVolumenDatos : Bool) : Bool :=
  particularidadesTratamiento && particularidadesPartes && categoriasYVolumenDatos

/-- Art. 42 LOPDP: obligatoriedad de evaluación de impacto (EIPD) previa al inicio del tratamiento. -/
def evaluacionImpactoCumplidaArt42
    (perfilamientoConEfectosJuridicos granEscalaEspecialesOPenales observacionPublicaGranEscala requeridoPorAPDP : Bool)
    (eipdRealizadaPreviamente : Bool) : Bool :=
  let obligatoria :=
    perfilamientoConEfectosJuridicos || granEscalaEspecialesOPenales ||
    observacionPublicaGranEscala || requeridoPorAPDP
  !obligatoria || eipdRealizadaPreviamente

/-- Art. 47 LOPDP: núcleo de obligaciones del responsable y del encargado en lo aplicable. -/
def obligacionesResponsableCumplidasArt47
    (principiosYSeguridad registroNacionalActualizado contratoConfidencialidad designaDelegadoSiAplica : Bool) : Bool :=
  principiosYSeguridad && registroNacionalActualizado && contratoConfidencialidad && designaDelegadoSiAplica

/-- Art. 48 LOPDP: obligatoriedad de designar Delegado de Protección de Datos Personales. -/
def requiereDelegadoProteccionDatosArt48
    (sectorPublicoCre225 controlPermanenteSistematizado granEscalaEspeciales esDatoReservadoDefensaNacional : Bool) : Bool :=
  !esDatoReservadoDefensaNacional &&
  (sectorPublicoCre225 || controlPermanenteSistematizado || granEscalaEspeciales)

/-- Art. 49 LOPDP: desempeño válido del Delegado de Protección de Datos Personales. -/
def desempenoDelegadoValidoArt49
    (asesoraYSupervisa analizaRiesgoYEIPD cooperaConAPDP : Bool) : Bool :=
  asesoraYSupervisa && analizaRiesgoYEIPD && cooperaConAPDP

/-- Art. 50 LOPDP: garantías de independencia y confidencialidad del Delegado. -/
def garantiasDelegadoRespetadasArt50
    (participacionOportuna accesoDatosYRecursos destituidoPorCorrectoDesempeno enlaceAltoNivel mantieneConfidencialidad : Bool) : Bool :=
  participacionOportuna && accesoDatosYRecursos && !destituidoPorCorrectoDesempeno &&
  enlaceAltoNivel && mantieneConfidencialidad

/-- Art. 51 LOPDP: reporte y actualización del Registro Nacional de Protección de Datos Personales. -/
def reporteRegistroNacionalCompletoArt51
    (identificacionYContacto finalidadYNaturaleza destinatariosYSeguridad tiempoConservacion : Bool) : Bool :=
  identificacionYContacto && finalidadYNaturaleza && destinatariosYSeguridad && tiempoConservacion

/-- Art. 52 LOPDP: sellos y códigos voluntarios no eximen del cumplimiento de la Ley. -/
def cumplimientoConSellosVoluntariosArt52
    (adheridoASelloOCodigo cumpleDisposicionesLOPDP : Bool) : Bool :=
  if adheridoASelloOCodigo then cumpleDisposicionesLOPDP else cumpleDisposicionesLOPDP

/-- Art. 53 LOPDP: aprobación de códigos de conducta sectoriales por la Autoridad de Control. -/
def codigoConductaAprobadoArt53
    (consideraNecesidadesSector cumpleLeyYReglamento aprobadoPorAutoridad : Bool) : Bool :=
  consideraNecesidadesSector && cumpleLeyYReglamento && aprobadoPorAutoridad

/-- Art. 54 LOPDP: facultades de Entidades de Certificación y valor probatorio de auditorías. -/
def certificacionEntidadValidaArt54
    (entidadAcreditada cumpleNormativaAPDP auditoriaAportadaComoPrueba : Bool) : Bool :=
  entidadAcreditada && cumpleNormativaAPDP && auditoriaAportadaComoPrueba

/-- Art. 55 LOPDP: habilitación general de transferencia internacional sujeta al Capítulo IX. -/
def transferenciaInternacionalHabilitadaArt55 (sujetaACapituloIXOLeyEspecializada : Bool) : Bool :=
  sujetaACapituloIXOLeyEspecializada

/-- Art. 56 LOPDP: transferencia internacional a países con resolución motivada de nivel adecuado. -/
def transferenciaNivelAdecuadoValidaArt56
    (resolucionMotivadaAPDP cumpleEstandaresReconocidos : Bool) : Bool :=
  resolucionMotivadaAPDP && cumpleEstandaresReconocidos

/-- Art. 57 LOPDP: transferencia internacional sin adecuación mediante instrumento jurídico
    vinculante que garantice estándar igual o mayor, tutela efectiva y reparación integral. -/
def transferenciaGarantiasAdecuadasValidaArt57
    (instrumentoVinculante estandarIgualOMayor tutelaEfectivaYReparacionIntegral : Bool) : Bool :=
  instrumentoVinculante && estandarIgualOMayor && tutelaEfectivaYReparacionIntegral

/-- Art. 58 LOPDP: normas corporativas vinculantes dentro del grupo empresarial. -/
def normasCorporativasVinculantesValidasArt58
    (obligatoriaGrupoYFiliales mecanismosDerechosYAuditorias responsabilidadGrupoYNotificacionCambios : Bool) : Bool :=
  obligatoriaGrupoYFiliales && mecanismosDerechosYAuditorias && responsabilidadGrupoYNotificacionCambios

/-- Art. 59 LOPDP: autorización previa de APDP y registro previo en el Registro Nacional. -/
def transferenciaSubsidiariaAutorizadaArt59
    (autorizacionPreviaAPDP registradaPreviamenteEnRNPD : Bool) : Bool :=
  autorizacionPreviaAPDP && registradaPreviamenteEnRNPD

/-- Art. 60 LOPDP: 11 casos excepcionales de transferencia internacional. -/
def transferenciaIntlExcepcionalLicitaArt60
    (exc : ExcepcionTransferenciaIntlArt60) (informadoRiesgosSiConsentimiento : Bool) : Bool :=
  match exc with
  | .consentimientoExplicitoInformadoRiesgos => informadoRiesgosSiConsentimiento
  | _ => true

/-- Art. 61 LOPDP: efecto de la resolución de no adecuación sobre transferencias internacionales. -/
def transferenciaTrasNoAdecuacionPermitidaArt61
    (resolucionNoAdecuacionVigente operaOtroMecanismoCapituloIX : Bool) : Bool :=
  !resolucionNoAdecuacionVigente || operaOtroMecanismoCapituloIX

/-- Art. 62 LOPDP: requerimiento directo gratuito al responsable con término de `10` días. -/
def terminoRespuestaRequerimientoDiasArt62 : Dias := ⟨10⟩

def requerimientoDirectoEnTerminoArt62 (diasTranscurridos : Dias) (esGratuito : Bool) : Bool :=
  esGratuito && decide (diasTranscurridos.valor ≤ terminoRespuestaRequerimientoDiasArt62.valor)

/-- Art. 63 LOPDP: actuaciones previas de la APDP conforme al COA. -/
def actuacionesPreviasAPDPProcedentesArt63
    (deOficioAPeticionTitular conformeCOA : Bool) : Bool :=
  deOficioAPeticionTitular && conformeCOA

/-- Art. 64 LOPDP: reclamo administrativo ante la APDP por falta de respuesta en término o negativa. -/
def reclamoAdministrativoAPDPProcedenteArt64 (noContestoEnTermino requerimientoNegado : Bool) : Bool :=
  noContestoEnTermino || requerimientoNegado

/-- Art. 65 LOPDP: dictado de medidas correctivas previo informe de unidad técnica competente. -/
def medidaCorrectivaAPDPValidaArt65 (incumplimientoNormativo informeUnidadTecnicaPrevio : Bool) : Bool :=
  incumplimientoNormativo && informeUnidadTecnicaPrevio

/-- Art. 66 LOPDP: regla de activación directa o escalonada del procedimiento sancionatorio. -/
def determinarViaProcedimientoArt66
    (gravedad : GravedadInfraccionArt66)
    (enRegistroIncumplidos medidaCorrectivaTardiaParcialODefectuosa : Bool) : ViaSancionatoriaArt66 :=
  match gravedad with
  | .leve =>
      if enRegistroIncumplidos then .procedimientoSancionatorioDirecto
      else .medidasCorrectivasPrevias
  | .grave =>
      if medidaCorrectivaTardiaParcialODefectuosa then .procedimientoSancionatorioDirecto
      else .medidasCorrectivasPrevias
  | .muyGrave => .procedimientoSancionatorioDirecto

/-- Arts. 67–70 LOPDP: calificación tipificada de infracciones leves y graves del responsable y encargado. -/
def calificarInfraccionLeveResponsableArt67 (_inf : InfraccionLeveResponsableArt67) : GravedadInfraccionArt66 :=
  .leve

def calificarInfraccionGraveResponsableArt68 (_inf : InfraccionGraveResponsableArt68) : GravedadInfraccionArt66 :=
  .grave

def calificarInfraccionLeveEncargadoArt69 (_inf : InfraccionLeveEncargadoArt69) : GravedadInfraccionArt66 :=
  .leve

def calificarInfraccionGraveEncargadoArt70 (_inf : InfraccionGraveEncargadoArt70) : GravedadInfraccionArt66 :=
  .grave

/-- Art. 74 LOPDP: aplicación de medidas provisionales de protección o cautelares administrativas. -/
def medidasCautelaresAPDPProcedentesArt74 (conformeNormaProcedimentalAdmin : Bool) : Bool :=
  conformeNormaProcedimentalAdmin

/-- Art. 75 LOPDP: inicio de actuaciones previas de la APDP en el marco del Capítulo XII (COA). -/
def actuacionesPreviasCapituloXIIArt75 (deOficioOPeticion conformeCOA : Bool) : Bool :=
  deOficioOPeticion && conformeCOA

/-- Art. 76 LOPDP: facultades habilitadas de la Autoridad de Protección de Datos Personales. -/
def facultadAPDPHabilitadaArt76 (f : FacultadAPDPArt76) (enAmbitoLey : Bool) : Bool :=
  match f with
  | .potestadSancionadora => enAmbitoLey
  | _ => enAmbitoLey

/-- Art. 77 LOPDP: Superintendente con título de cuarto nivel afín, mínimo `10` años de
    experiencia y período de funciones de `5` años. -/
def experienciaMinSuperintendenteAniosArt77 : Anios := ⟨10⟩
def periodoSuperintendenteAniosArt77 : Anios := ⟨5⟩

def superintendenteElegibleYEnPeriodoArt77
    (tituloCuartoNivelAfin : Bool) (aniosExperiencia aniosEnFunciones : Anios) : Bool :=
  tituloCuartoNivelAfin &&
  decide (aniosExperiencia.valor ≥ experienciaMinSuperintendenteAniosArt77.valor) &&
  decide (aniosEnFunciones.valor ≤ periodoSuperintendenteAniosArt77.valor)

/-- Disposición General Quinta LOPDP: informes anuales de evaluación y revisión a la ciudadanía. -/
def informeAnualEvaluacionDG5 (presentadoAnualmenteACiudadania : Bool) : Bool :=
  presentadoAnualmenteACiudadania

/-- Disposición General Sexta LOPDP: inscripción en Registro Único de Responsables y Encargados Incumplidos. -/
def inscripcionRegistroIncumplidosDG6 (incurrioEnInfraccionLOPDP : Bool) : Bool :=
  incurrioEnInfraccionLOPDP

/-- Disposición General Séptima LOPDP: exigibilidad de derechos independiente del régimen sancionatorio. -/
def derechosTitularExigiblesDG7 (esTitular : Bool) (regimenSancionatorioEnVigor : Bool) : Bool :=
  esTitular && (regimenSancionatorioEnVigor || !regimenSancionatorioEnVigor)

/-- Disposición General Octava LOPDP: prohibición de cobrar valores por entrega de información
    sustentada en datos del solicitante (`0` centavos). -/
def cobroEntregaDatosSolicitantePermitidoDG8 (montoCentavos : CentavosUSD) : Bool :=
  decide (montoCentavos.valor == 0)

/-- Disposición Transitoria Primera LOPDP: vacatio de `2` años para medidas correctivas y régimen
    sancionatorio desde publicación en Registro Oficial. -/
def vacatioSancionatoriaAniosDT1 : Anios := ⟨2⟩

def regimenSancionatorioVigenteDT1 (aniosDesdeRO : Anios) : Bool :=
  decide (aniosDesdeRO.valor ≥ vacatioSancionatoriaAniosDT1.valor)

/-- Disposición Transitoria Segunda LOPDP: plazo de `2` años para adecuación de tratamientos previos. -/
def plazoAdecuacionTratamientosAniosDT2 : Anios := ⟨2⟩

def tratamientoPrevioIncumpleAdecuacionDT2 (aniosDesdeRO : Anios) (tratamientoAdecuado : Bool) : Bool :=
  !tratamientoAdecuado && decide (aniosDesdeRO.valor ≥ plazoAdecuacionTratamientosAniosDT2.valor)

/-- Disposición Transitoria Tercera LOPDP: reconocimiento por buenas prácticas por implementación
    anticipada antes del plazo de la Disposición Transitoria Primera. -/
def reconocimientoBuenasPracticasDT3 (implementadoAntesPlazoDT1 : Bool) : Bool :=
  implementadoAntesPlazoDT1

/-- Disposición Transitoria Cuarta LOPDP: adecuación de transferencias internacionales previas en
    plazo no mayor de `2` años desde publicación en Registro Oficial. -/
def plazoAdecuacionTransferenciaIntlAniosDT4 : Anios := ⟨2⟩

def transferenciaPreviaAdecuadaEnPlazoDT4 (aniosDesdeRO : Anios) (adecuacionCumplida : Bool) : Bool :=
  adecuacionCumplida || decide (aniosDesdeRO.valor ≤ plazoAdecuacionTransferenciaIntlAniosDT4.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (73/73 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito material y 7 exclusiones taxativas con reincorporación por reidentificación.", funcionesAsociadas := ["aplicaLOPDPArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Ámbito territorial y extraterritorial de aplicación de la Ley.", funcionesAsociadas := ["aplicaAmbitoTerritorialArt3"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición de los seis integrantes del sistema de protección de datos personales.", funcionesAsociadas := ["RolSistemaProteccionDatosArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Canalización de derechos y prohibición de limitación reglamentaria.", funcionesAsociadas := ["normaSecundariaNoLimitaDerechosArt6"] }
  , { unidadId := "art-7", categoria := .regla_mixta, resumen := "Ocho bases de licitud del tratamiento de datos personales.", funcionesAsociadas := ["tratamientoLicitoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Requisitos del consentimiento válido y revocabilidad sin efecto retroactivo.", funcionesAsociadas := ["consentimientoValidoArt8", "tratamientoPrevioARevocacionLicitoArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta, resumen := "Condiciones de estricta necesidad y transparencia del interés legítimo.", funcionesAsociadas := ["interesLegitimoValidoArt9"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Derecho de información (17 elementos) y plazo de 30 días en obtención indirecta.", funcionesAsociadas := ["plazoInfoIndirectaDiasArt12", "deberInformacionCumplidoArt12"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Derecho de oposición y plazo máximo de atención de 15 días.", funcionesAsociadas := ["plazoAtencionOposicionDiasArt16", "oposicionAtendidaCorrectamenteArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Derecho a la portabilidad y exclusión de datos inferidos o perfiles.", funcionesAsociadas := ["portabilidadProcedenteArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Diez excepciones a rectificación, eliminación, oposición, anulación y portabilidad.", funcionesAsociadas := ["procedenDerechosARCOPlusArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Derecho a la suspensión del tratamiento y sus excepciones taxativas.", funcionesAsociadas := ["suspensionTratamientoProcedeArt19", "tratamientoDuranteSuspensionLicitoArt19"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Protección reforzada de NNA y consentimiento explícito desde los 15 años.", funcionesAsociadas := ["edadConsentimientoAdolescenteAniosArt21", "tratamientoDatosNNAOAdolescenteArt21", "adolescentePuedeConsentirPorSiArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Derecho a consulta pública y gratuita en el Registro Nacional.", funcionesAsociadas := ["consultaRegistroNacionalValidaArt22"] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "Derecho programático a la educación digital inclusiva.", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Capacidad progresiva de NNA (15/18 años) e irrenunciabilidad de derechos.", funcionesAsociadas := ["edadMinimaEjercicioDirectoNNAArt24", "edadMayoriaLegalArt24", "clasificarCapacidadEjercicioArt24", "ejercicioDerechosNNAValidoArt24", "estipulacionRenunciaDerechosNulaArt24"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Definición de las cuatro categorías especiales de datos personales.", funcionesAsociadas := ["CategoriaEspecialDatosArt25"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Legitimación para acceso y rectificación de datos de personas fallecidas.", funcionesAsociadas := ["accesoDatosFallecidoValidoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Datos crediticios: licitud, prohibición de fin secundario y caducidad a 5 años.", funcionesAsociadas := ["plazoCaducidadDatoCrediticioAniosArt28", "comunicacionDatoCrediticioValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Acceso gratuito crediticio y plazo de 15 días para resolver rectificaciones.", funcionesAsociadas := ["plazoResolucionFuenteCrediticiaDiasArt29", "resolucionDatoCrediticioValidaArt29"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Parámetros mínimos del tratamiento de datos relativos a la salud.", funcionesAsociadas := ["tratamientoDatosSaludValidoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Investigación científica con datos de salud del Sistema Nacional de Salud.", funcionesAsociadas := ["investigacionSaludSNSValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Requisitos de transferencia o comunicación de datos a terceros.", funcionesAsociadas := ["transferenciaTercerosValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Régimen contractual del encargado del tratamiento y devolución/destrucción.", funcionesAsociadas := ["encargoTratamientoValidoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Acceso legítimo de tercero prestador de servicio bajo contrato regulado.", funcionesAsociadas := ["accesoTerceroServicioValidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Seis supuestos de transferencia sin consentimiento del titular.", funcionesAsociadas := ["transferenciaSinConsentimientoLicitaArt36"] }
  , { unidadId := "art-37", categoria := .estandar_abierto { unidadId := "art-37", conceptoIndeterminado := "Estado de la técnica, mejores prácticas de seguridad integral y costos de aplicación", motivoAbstencion := "Estándar técnico evolutivo de proporcionalidad de medidas sin umbral numérico fijo.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto del principio de seguridad de datos personales.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Sujeción del sector público y concesionarios al mecanismo gubernamental de seguridad.", funcionesAsociadas := ["sujetoAMecanismoGubernamentalArt38"] }
  , { unidadId := "art-39", categoria := .estandar_abierto { unidadId := "art-39", conceptoIndeterminado := "Protección de datos desde el diseño y por defecto conforme al estado de la técnica", motivoAbstencion := "Remite a evaluación contextual del estado de la técnica y desarrollo reglamentario.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto de privacidad desde el diseño y por defecto.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Requisitos mínimos de la metodología de análisis de riesgos.", funcionesAsociadas := ["metodologiaAnalisisRiesgosValidaArt40"] }
  , { unidadId := "art-41", categoria := .estandar_abierto { unidadId := "art-41", conceptoIndeterminado := "Medidas de seguridad aceptadas por el estado de la técnica", motivoAbstencion := "Estándar tecnológico dinámico dependiente de directrices técnicas y evaluación de riesgos.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto sobre selección de medidas de seguridad aceptadas.", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .regla_mixta, resumen := "Casos obligatorios de evaluación de impacto previa y criterio de alto riesgo.", funcionesAsociadas := ["evaluacionImpactoCumplidaArt42"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Catálogo de obligaciones del responsable y encargado del tratamiento.", funcionesAsociadas := ["obligacionesResponsableCumplidasArt47"] }
  , { unidadId := "art-48", categoria := .regla_mixta, resumen := "Supuestos obligatorios de designación de Delegado de Protección de Datos.", funcionesAsociadas := ["requiereDelegadoProteccionDatosArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Funciones, atribuciones y responsabilidad del Delegado de Protección de Datos.", funcionesAsociadas := ["desempenoDelegadoValidoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Garantías de independencia, recursos y no remoción del Delegado.", funcionesAsociadas := ["garantiasDelegadoRespetadasArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Contenido obligatorio de reporte ante el Registro Nacional de Protección de Datos.", funcionesAsociadas := ["reporteRegistroNacionalCompletoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Carácter voluntario y no eximente de sellos y códigos de conducta.", funcionesAsociadas := ["cumplimientoConSellosVoluntariosArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Requisitos de elaboración y aprobación de códigos de conducta sectoriales.", funcionesAsociadas := ["codigoConductaAprobadoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Facultades de Entidades de Certificación y valor probatorio de auditorías.", funcionesAsociadas := ["certificacionEntidadValidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Sujeción general de las transferencias internacionales al Capítulo IX.", funcionesAsociadas := ["transferenciaInternacionalHabilitadaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Transferencias internacionales a países declarados de nivel adecuado.", funcionesAsociadas := ["transferenciaNivelAdecuadoValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Transferencias internacionales con garantías adecuadas vinculantes.", funcionesAsociadas := ["transferenciaGarantiasAdecuadasValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Requisitos de validez de normas corporativas vinculantes.", funcionesAsociadas := ["normasCorporativasVinculantesValidasArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Autorización previa y registro previo de transferencias subsidiarias.", funcionesAsociadas := ["transferenciaSubsidiariaAutorizadaArt59"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Once excepciones habilitantes para transferencia internacional.", funcionesAsociadas := ["transferenciaIntlExcepcionalLicitaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Efecto prohibitivo de la resolución de no adecuación internacional.", funcionesAsociadas := ["transferenciaTrasNoAdecuacionPermitidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Requerimiento directo gratuito y término de 10 días para respuesta.", funcionesAsociadas := ["terminoRespuestaRequerimientoDiasArt62", "requerimientoDirectoEnTerminoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Actuaciones previas de la APDP conforme al Código Orgánico Administrativo.", funcionesAsociadas := ["actuacionesPreviasAPDPProcedentesArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Procedencia del reclamo administrativo por silencio o negativa del responsable.", funcionesAsociadas := ["reclamoAdministrativoAPDPProcedenteArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Medidas correctivas dictadas por la APDP previo informe técnico.", funcionesAsociadas := ["medidaCorrectivaAPDPValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Reglas de activación directa o escalonada del procedimiento sancionatorio.", funcionesAsociadas := ["determinarViaProcedimientoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Tipificación de las 5 infracciones leves del responsable.", funcionesAsociadas := ["calificarInfraccionLeveResponsableArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Tipificación de las 14 infracciones graves del responsable.", funcionesAsociadas := ["calificarInfraccionGraveResponsableArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Tipificación de las 4 infracciones leves del encargado.", funcionesAsociadas := ["calificarInfraccionLeveEncargadoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Tipificación de las 9 infracciones graves del encargado.", funcionesAsociadas := ["calificarInfraccionGraveEncargadoArt70"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Medidas provisionales o cautelares administrativas de la APDP.", funcionesAsociadas := ["medidasCautelaresAPDPProcedentesArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Actuaciones previas de oficio o a petición del titular en el Capítulo XII.", funcionesAsociadas := ["actuacionesPreviasCapituloXIIArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Atribuciones de control, sanción y registro de la APDP.", funcionesAsociadas := ["facultadAPDPHabilitadaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Requisitos del Superintendente (10 años experiencia) y período de 5 años.", funcionesAsociadas := ["experienciaMinSuperintendenteAniosArt77", "periodoSuperintendenteAniosArt77", "superintendenteElegibleYEnPeriodoArt77"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Remisión procesal supletoria al Código Orgánico Administrativo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Remisión a leyes de acceso a la información pública.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Remisión a leyes sobre datos personales registrables.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Mandato de coordinación para funcionamiento del Registro Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Presentación de informes anuales de evaluación y revisión a la ciudadanía.", funcionesAsociadas := ["informeAnualEvaluacionDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Creación del Registro Único de Responsables y Encargados Incumplidos.", funcionesAsociadas := ["inscripcionRegistroIncumplidosDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Exigibilidad inmediata de derechos independiente de la vacatio sancionatoria.", funcionesAsociadas := ["derechosTitularExigiblesDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Prohibición de cobro por entrega de información sustentada en datos del solicitante.", funcionesAsociadas := ["cobroEntregaDatosSolicitantePermitidoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "Disposición programática sobre uso de lenguas ancestrales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Vacatio legis de 2 años para medidas correctivas y régimen sancionatorio.", funcionesAsociadas := ["vacatioSancionatoriaAniosDT1", "regimenSancionatorioVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 2 años para adecuación de tratamientos preexistentes.", funcionesAsociadas := ["plazoAdecuacionTratamientosAniosDT2", "tratamientoPrevioIncumpleAdecuacionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Reconocimiento de buenas prácticas por implementación anticipada.", funcionesAsociadas := ["reconocimientoBuenasPracticasDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 2 años para adecuación de transferencias internacionales previas.", funcionesAsociadas := ["plazoAdecuacionTransferenciaIntlAniosDT4", "transferenciaPreviaAdecuadaEnPlazoDT4"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lopdp_b1_renuncia_derechos_siempre_invalida_art24 :
    estipulacionRenunciaDerechosNulaArt24 true = false := by
  rfl

theorem thm_lopdp_b1_derechos_irrenunciables_y_exigibles_dg7 :
    ∀ (vacatio : Bool), derechosTitularExigiblesDG7 true vacatio = true := by
  intro vacatio
  cases vacatio <;> rfl

theorem thm_lopdp_b1_datos_crediticios_caducan_a_los_5_anios_art28 :
    ∀ (a : Anios) (fin : Bool),
      a.valor ≥ 5 → comunicacionDatoCrediticioValidaArt28 a fin = false := by
  intro a fin ha
  unfold comunicacionDatoCrediticioValidaArt28 plazoCaducidadDatoCrediticioAniosArt28
  cases fin
  · rfl
  · simp only [Bool.true_and, decide_eq_false_iff_not, Nat.not_lt]
    exact ha

theorem thm_lopdp_b1_portabilidad_prohibida_sobre_datos_inferidos_art17 :
    ∀ (c a v l : Bool),
      portabilidadProcedenteArt17 c a v l true = false := by
  intro c a v l
  rfl

theorem thm_lopdp_b1_mercadotecnia_directa_cesa_sin_excepcion_art16 :
    ∀ (cau mot : Bool) (d : Dias),
      d.valor ≤ 15 →
      oposicionAtendidaCorrectamenteArt16 true cau mot d false = false := by
  intro cau mot d hd
  unfold oposicionAtendidaCorrectamenteArt16 plazoAtencionOposicionDiasArt16
  have hnot : ¬ (d.valor > 15) := by omega
  simp [hnot]

theorem thm_lopdp_b1_muy_grave_siempre_sancion_directa_art66 :
    ∀ (reg inc : Bool),
      determinarViaProcedimientoArt66 .muyGrave reg inc = .procedimientoSancionatorioDirecto := by
  intro reg inc
  rfl

theorem thm_lopdp_b1_cobro_datos_solicitante_prohibido_dg8 :
    ∀ (c : CentavosUSD),
      c.valor > 0 → cobroEntregaDatosSolicitantePermitidoDG8 c = false := by
  intro c hc
  unfold cobroEntregaDatosSolicitantePermitidoDG8
  simp only [decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_lopdp_b1_adolescente_15_puede_consentir_art21 :
    ∀ (e : Anios),
      e.valor ≥ 15 → adolescentePuedeConsentirPorSiArt21 e = true := by
  intro e he
  unfold adolescentePuedeConsentirPorSiArt21 edadConsentimientoAdolescenteAniosArt21
  simp [he]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aplicaLOPDPArt2 true none false = true ∧
    aplicaLOPDPArt2 true (some .datosAnonimizados) false = false ∧
    aplicaLOPDPArt2 true (some .datosAnonimizados) true = true ∧
    aplicaAmbitoTerritorialArt3 false false true false = true ∧
    aplicaAmbitoTerritorialArt3 false false false false = false ∧
    normaSecundariaNoLimitaDerechosArt6 false = true ∧
    normaSecundariaNoLimitaDerechosArt6 true = false ∧
    tratamientoLicitoArt7 .misionInteresPublicoPorLey true true = true ∧
    tratamientoLicitoArt7 .misionInteresPublicoPorLey true false = false ∧
    consentimientoValidoArt8 true true true true true false = true ∧
    consentimientoValidoArt8 true true true true true true = false ∧
    tratamientoPrevioARevocacionLicitoArt8 true true = true ∧
    tratamientoPrevioARevocacionLicitoArt8 false true = false ∧
    interesLegitimoValidoArt9 true true true = true ∧
    interesLegitimoValidoArt9 true false true = false ∧
    deberInformacionCumplidoArt12 false false ⟨29⟩ false true = true ∧
    deberInformacionCumplidoArt12 false false ⟨30⟩ false true = true ∧
    deberInformacionCumplidoArt12 false false ⟨31⟩ false true = false ∧
    oposicionAtendidaCorrectamenteArt16 true true true ⟨14⟩ true = true ∧
    oposicionAtendidaCorrectamenteArt16 true true true ⟨15⟩ true = true ∧
    oposicionAtendidaCorrectamenteArt16 true true true ⟨16⟩ true = false ∧
    portabilidadProcedenteArt17 true false false false false = true ∧
    procedenDerechosARCOPlusArt18 none = true ∧
    procedenDerechosARCOPlusArt18 (some .obligacionLegalOContractual) = false ∧
    suspensionTratamientoProcedeArt19 true false false false = true ∧
    suspensionTratamientoProcedeArt19 false false false false = false ∧
    tratamientoDuranteSuspensionLicitoArt19 true false false = true ∧
    tratamientoDuranteSuspensionLicitoArt19 false false false = false := by
  decide

example :
    tratamientoDatosNNAOAdolescenteArt21 ⟨14⟩ true false true = true ∧
    adolescentePuedeConsentirPorSiArt21 ⟨14⟩ = false ∧
    adolescentePuedeConsentirPorSiArt21 ⟨15⟩ = true ∧
    adolescentePuedeConsentirPorSiArt21 ⟨16⟩ = true ∧
    consultaRegistroNacionalValidaArt22 true true = true ∧
    consultaRegistroNacionalValidaArt22 true false = false ∧
    clasificarCapacidadEjercicioArt24 ⟨14⟩ = .requiereRepresentanteLegal ∧
    clasificarCapacidadEjercicioArt24 ⟨15⟩ = .ejercicioDirectoAdolescente ∧
    clasificarCapacidadEjercicioArt24 ⟨16⟩ = .ejercicioDirectoAdolescente ∧
    clasificarCapacidadEjercicioArt24 ⟨17⟩ = .ejercicioDirectoAdolescente ∧
    clasificarCapacidadEjercicioArt24 ⟨18⟩ = .ejercicioPlenoAdulto ∧
    clasificarCapacidadEjercicioArt24 ⟨19⟩ = .ejercicioPlenoAdulto ∧
    ejercicioDerechosNNAValidoArt24 ⟨12⟩ false = false ∧
    ejercicioDerechosNNAValidoArt24 ⟨15⟩ false = true ∧
    estipulacionRenunciaDerechosNulaArt24 false = true ∧
    accesoDatosFallecidoValidoArt27 true false false = true ∧
    accesoDatosFallecidoValidoArt27 true false true = false ∧
    comunicacionDatoCrediticioValidaArt28 ⟨4⟩ true = true ∧
    comunicacionDatoCrediticioValidaArt28 ⟨5⟩ true = false ∧
    comunicacionDatoCrediticioValidaArt28 ⟨6⟩ true = false ∧
    resolucionDatoCrediticioValidaArt29 ⟨14⟩ true true = true ∧
    resolucionDatoCrediticioValidaArt29 ⟨15⟩ true true = true ∧
    resolucionDatoCrediticioValidaArt29 ⟨16⟩ true true = false ∧
    tratamientoDatosSaludValidoArt31 true true false true true = true ∧
    tratamientoDatosSaludValidoArt31 true true false true false = false ∧
    investigacionSaludSNSValidaArt32 true true false = true ∧
    investigacionSaludSNSValidaArt32 true false false = false ∧
    transferenciaTercerosValidaArt33 true true true = true ∧
    transferenciaTercerosValidaArt33 true false true = false := by
  decide

example :
    encargoTratamientoValidoArt34 true true true = true ∧
    encargoTratamientoValidoArt34 true false true = false ∧
    accesoTerceroServicioValidoArt35 true true true = true ∧
    accesoTerceroServicioValidoArt35 false true true = false ∧
    transferenciaSinConsentimientoLicitaArt36 .fuentesAccesoPublico false = true ∧
    transferenciaSinConsentimientoLicitaArt36 .urgenciaVitalSalud false = false ∧
    sujetoAMecanismoGubernamentalArt38 true false = true ∧
    sujetoAMecanismoGubernamentalArt38 false false = false ∧
    metodologiaAnalisisRiesgosValidaArt40 true true true = true ∧
    metodologiaAnalisisRiesgosValidaArt40 true false true = false ∧
    evaluacionImpactoCumplidaArt42 true false false false false = false ∧
    evaluacionImpactoCumplidaArt42 true false false false true = true ∧
    obligacionesResponsableCumplidasArt47 true true true true = true ∧
    obligacionesResponsableCumplidasArt47 true true false true = false ∧
    requiereDelegadoProteccionDatosArt48 true false false false = true ∧
    requiereDelegadoProteccionDatosArt48 true false false true = false ∧
    desempenoDelegadoValidoArt49 true true true = true ∧
    desempenoDelegadoValidoArt49 true false true = false ∧
    garantiasDelegadoRespetadasArt50 true true false true true = true ∧
    garantiasDelegadoRespetadasArt50 true true true true true = false ∧
    reporteRegistroNacionalCompletoArt51 true true true true = true ∧
    reporteRegistroNacionalCompletoArt51 true true true false = false ∧
    cumplimientoConSellosVoluntariosArt52 true false = false ∧
    cumplimientoConSellosVoluntariosArt52 true true = true ∧
    codigoConductaAprobadoArt53 true true true = true ∧
    codigoConductaAprobadoArt53 true false true = false ∧
    certificacionEntidadValidaArt54 true true true = true ∧
    certificacionEntidadValidaArt54 false true true = false := by
  decide

example :
    transferenciaInternacionalHabilitadaArt55 true = true ∧
    transferenciaInternacionalHabilitadaArt55 false = false ∧
    transferenciaNivelAdecuadoValidaArt56 true true = true ∧
    transferenciaNivelAdecuadoValidaArt56 false true = false ∧
    transferenciaGarantiasAdecuadasValidaArt57 true true true = true ∧
    transferenciaGarantiasAdecuadasValidaArt57 true false true = false ∧
    normasCorporativasVinculantesValidasArt58 true true true = true ∧
    normasCorporativasVinculantesValidasArt58 true true false = false ∧
    transferenciaSubsidiariaAutorizadaArt59 true true = true ∧
    transferenciaSubsidiariaAutorizadaArt59 true false = false ∧
    transferenciaIntlExcepcionalLicitaArt60 .consentimientoExplicitoInformadoRiesgos false = false ∧
    transferenciaIntlExcepcionalLicitaArt60 .consentimientoExplicitoInformadoRiesgos true = true ∧
    transferenciaTrasNoAdecuacionPermitidaArt61 true false = false ∧
    transferenciaTrasNoAdecuacionPermitidaArt61 true true = true ∧
    requerimientoDirectoEnTerminoArt62 ⟨9⟩ true = true ∧
    requerimientoDirectoEnTerminoArt62 ⟨10⟩ true = true ∧
    requerimientoDirectoEnTerminoArt62 ⟨11⟩ true = false ∧
    actuacionesPreviasAPDPProcedentesArt63 true true = true ∧
    actuacionesPreviasAPDPProcedentesArt63 false true = false ∧
    reclamoAdministrativoAPDPProcedenteArt64 true false = true ∧
    reclamoAdministrativoAPDPProcedenteArt64 false false = false ∧
    medidaCorrectivaAPDPValidaArt65 true true = true ∧
    medidaCorrectivaAPDPValidaArt65 true false = false ∧
    determinarViaProcedimientoArt66 .leve false false = .medidasCorrectivasPrevias ∧
    determinarViaProcedimientoArt66 .leve true false = .procedimientoSancionatorioDirecto ∧
    determinarViaProcedimientoArt66 .grave false true = .procedimientoSancionatorioDirecto ∧
    calificarInfraccionLeveResponsableArt67 .noTramitarOExtemporaneoPeticion = .leve ∧
    calificarInfraccionGraveResponsableArt68 .usoParaFinesDistintos = .grave ∧
    calificarInfraccionLeveEncargadoArt69 .noColaborarConResponsable = .leve ∧
    calificarInfraccionGraveEncargadoArt70 .noNotificarBrechaAlResponsable = .grave ∧
    medidasCautelaresAPDPProcedentesArt74 true = true ∧
    medidasCautelaresAPDPProcedentesArt74 false = false ∧
    actuacionesPreviasCapituloXIIArt75 true true = true ∧
    actuacionesPreviasCapituloXIIArt75 true false = false ∧
    facultadAPDPHabilitadaArt76 .potestadSancionadora true = true ∧
    facultadAPDPHabilitadaArt76 .potestadSancionadora false = false := by
  decide

example :
    superintendenteElegibleYEnPeriodoArt77 true ⟨9⟩ ⟨5⟩ = false ∧
    superintendenteElegibleYEnPeriodoArt77 true ⟨10⟩ ⟨4⟩ = true ∧
    superintendenteElegibleYEnPeriodoArt77 true ⟨10⟩ ⟨5⟩ = true ∧
    superintendenteElegibleYEnPeriodoArt77 true ⟨11⟩ ⟨5⟩ = true ∧
    superintendenteElegibleYEnPeriodoArt77 true ⟨10⟩ ⟨6⟩ = false ∧
    informeAnualEvaluacionDG5 true = true ∧
    informeAnualEvaluacionDG5 false = false ∧
    inscripcionRegistroIncumplidosDG6 true = true ∧
    inscripcionRegistroIncumplidosDG6 false = false ∧
    cobroEntregaDatosSolicitantePermitidoDG8 ⟨0⟩ = true ∧
    cobroEntregaDatosSolicitantePermitidoDG8 ⟨1⟩ = false ∧
    regimenSancionatorioVigenteDT1 ⟨1⟩ = false ∧
    regimenSancionatorioVigenteDT1 ⟨2⟩ = true ∧
    regimenSancionatorioVigenteDT1 ⟨3⟩ = true ∧
    tratamientoPrevioIncumpleAdecuacionDT2 ⟨1⟩ false = false ∧
    tratamientoPrevioIncumpleAdecuacionDT2 ⟨2⟩ false = true ∧
    tratamientoPrevioIncumpleAdecuacionDT2 ⟨3⟩ false = true ∧
    reconocimientoBuenasPracticasDT3 true = true ∧
    reconocimientoBuenasPracticasDT3 false = false ∧
    transferenciaPreviaAdecuadaEnPlazoDT4 ⟨1⟩ false = true ∧
    transferenciaPreviaAdecuadaEnPlazoDT4 ⟨2⟩ false = true ∧
    transferenciaPreviaAdecuadaEnPlazoDT4 ⟨3⟩ false = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOPDP.Bloque01
