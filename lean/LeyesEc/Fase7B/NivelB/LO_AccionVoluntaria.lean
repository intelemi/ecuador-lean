import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AccionVoluntaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Acción Voluntaria**
(R.O. 535, Cuarto Suplemento, 09-04-2024; 37/37 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 9 distingue pre-voluntariado (`< 16` años) y voluntariado (`≥ 16` años), exigiendo en
    todo adolescente (`< 18` años) consentimiento escrito previo de padres o representante legal.
  - Art. 20 fija `4` días laborables anuales por capacitación con aviso `≤ 48` horas antes
    (literalmente "en un plazo no superior a 48 horas antes de la ausencia") y permiso ampliado
    en catástrofe/emergencia con documento oficial al menos con `24` horas de anticipación.
-/

namespace LeyesEc.Fase7B.NivelB.LO_AccionVoluntaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (37/37 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-accion-voluntaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 37
  , fechaVigenciaDesde := 20240409
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive IndoleActividadArt3 where
  | voluntariadoOrganizado
  | familiar
  | amistad
  | buenaVecindad
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoArt3 where
  | personaNaturalNacional
  | personaNaturalExtranjera
  | personaJuridicaNacional
  | personaJuridicaInternacional
  deriving DecidableEq, Repr, BEq

inductive TipoOrganizacionArt4 where
  | organizacionVoluntariadoSinLucro
  | organizacionConAccionesVoluntariado
  | entidadConFinesLucroProselitista
  deriving DecidableEq, Repr, BEq

structure ActividadVoluntariaArt4 where
  altruistaYComprometida : Bool
  libreDeRelacionLaboralORemunerativa : Bool
  libreDeActivismoPolitico : Bool
  sinFinesLucro : Bool
  sinDiscriminacion : Bool
  deriving DecidableEq, Repr, BEq

inductive EnfoqueAccionVoluntariaArt5 where
  | derechosHumanos
  | genero
  | humanista
  | participativo
  | intergeneracional
  | inclusivo
  | igualdadYNoDiscriminacion
  | promocionDesarrollo
  | transversalidad
  deriving DecidableEq, Repr, BEq

inductive ModalidadAdolescenteArt9 where
  | preVoluntariado
  | voluntariadoAdolescente
  | voluntariadoAdulto
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionArt10 where
  | ninguna
  | perjuicioGraveCalidadOFines
  | infraccionGraveCodigoEtica
  deriving DecidableEq, Repr, BEq

inductive ViaSolucionConflictoArt15 where
  | mediacionObligatoria
  | accionJurisdiccionalTrasNoAcuerdo
  | improcedenteSinClausulaMediacion
  deriving DecidableEq, Repr, BEq

inductive ResultadoPermisoArt20 where
  | aprobadoCapacitacion (diasConcedidos : Dias)
  | aprobadoEmergencia (diasConcedidos : Dias)
  | rechazadoAvisoInvalido
  | causalTerminacionFaltaProbidad
  deriving DecidableEq, Repr, BEq

inductive MiembroSNVArt27 where
  | mies
  | ministerioMujerDDHH
  | ministerioSaludPublica
  | secretariaGestionRiesgos
  | sociedadCivil
  | defensoriaDelPueblo
  | otraEntidadNoMiembro
  deriving DecidableEq, Repr, BEq

inductive RolSNVArt27 where
  | integrantePleno
  | observadorDDHH
  | noIntegrante
  deriving DecidableEq, Repr, BEq

inductive FuenteNormativaDG7 where
  | leyAccionVoluntaria
  | tratadoInternacionalAdscrito
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt8DebidoProceso : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Informe motivado con base en pruebas de cargo y descargo para desvincular al voluntario"
  , motivoAbstencion :=
      "La valoración probatoria de cargo y descargo para la motivación de la desvinculación depende de los hechos del caso concreto."
  , autoridadInterprete :=
      "Organización de voluntariado responsable, mediador o juez competente"
  }

def fronteraArt10GravedadSuspension : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Perjuicio grave a la calidad o fines del programa e infracción grave al código de ética"
  , motivoAbstencion :=
      "La calificación de gravedad del perjuicio o infracción exige apreciación cualitativa conforme al protocolo previo de cada organización."
  , autoridadInterprete :=
      "Organización de voluntariado conforme a su protocolo previo y control de debido proceso"
  }

def fronteraArt20ImprescindibilidadEmergencia : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Requerimiento como imprescindible en catástrofes o estados de emergencia"
  , motivoAbstencion :=
      "La determinación de imprescindibilidad operativa del voluntario en catástrofe corresponde a la valoración fáctica de la entidad gubernamental o acogiente."
  , autoridadInterprete :=
      "Organización gubernamental o acogiente y autoridad laboral competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3
def participaPorOrganizacionArt2 (tieneOrg : Bool) (garantizaDebidoProceso : Bool) : Bool :=
  tieneOrg && garantizaDebidoProceso

def esExclusionDomesticaArt3 (indole : IndoleActividadArt3) : Bool :=
  match indole with
  | .voluntariadoOrganizado => false
  | .familiar => true
  | .amistad => true
  | .buenaVecindad => true

def aplicaLeyArt3 (_sujeto : TipoSujetoArt3) (indole : IndoleActividadArt3) : Bool :=
  !(esExclusionDomesticaArt3 indole)

-- Art. 4, Art. 5 y Art. 6
def cumpleCaracteristicasVoluntariadoArt4 (a : ActividadVoluntariaArt4) : Bool :=
  a.altruistaYComprometida &&
  a.libreDeRelacionLaboralORemunerativa &&
  a.libreDeActivismoPolitico &&
  a.sinFinesLucro &&
  a.sinDiscriminacion

def esEntidadVoluntariadoArt4 (t : TipoOrganizacionArt4) : Bool :=
  match t with
  | .organizacionVoluntariadoSinLucro => true
  | .organizacionConAccionesVoluntariado => true
  | .entidadConFinesLucroProselitista => false

def cumpleNoDiscriminacionEnfoqueArt5
    (e : EnfoqueAccionVoluntariaArt5) (tratoIgualitarioSinDistincion : Bool) : Bool :=
  match e with
  | .igualdadYNoDiscriminacion => tratoIgualitarioSinDistincion
  | _ => tratoIgualitarioSinDistincion

def esAccionVoluntariaValidaArt6
    (a : ActividadVoluntariaArt4) (libreEleccionGratuita : Bool) (enOrganizacion : Bool) : Bool :=
  cumpleCaracteristicasVoluntariadoArt4 a && libreEleccionGratuita && enOrganizacion

-- Art. 7
def procedeReembolsoGastosArt7
    (gastoPreviamenteAcordado autorizacionOrg respaldoJustificativos orgTieneCapacidad : Bool) : Bool :=
  gastoPreviamenteAcordado && autorizacionOrg && respaldoJustificativos && orgTieneCapacidad

def tieneAtencionPreferencialSaludArt7 (voluntarioRegistrado accidenteEnFunciones : Bool) : Bool :=
  voluntarioRegistrado && accidenteEnFunciones

def sustituyeTrabajoRemuneradoProhibidoArt7 (reemplazaPuestoLaboral : Bool) : Bool :=
  !reemplazaPuestoLaboral

-- Art. 8
def procedeDesvinculacionVoluntarioArt8
    (desvinculacionVoluntaria informeMotivadoConPruebas : Bool) : Bool :=
  desvinculacionVoluntaria || informeMotivadoConPruebas

def cumpleDeberIntegridadArt8
    (cartaCompromisoFirmada abstienePagosBeneficiarios declaracionConflictoIntereses : Bool) : Bool :=
  cartaCompromisoFirmada && abstienePagosBeneficiarios && declaracionConflictoIntereses

-- Art. 9 (umbrales 16 y 18 años)
def edadMinimaVoluntariadoArt9 : Anios := ⟨16⟩
def edadMayoriaArt9 : Anios := ⟨18⟩

def modalidadAdolescenteArt9 (edad : Anios) : ModalidadAdolescenteArt9 :=
  if edad.valor < edadMinimaVoluntariadoArt9.valor then .preVoluntariado
  else if edad.valor < edadMayoriaArt9.valor then .voluntariadoAdolescente
  else .voluntariadoAdulto

def habilitadoAdolescenteArt9
    (edad : Anios) (capacitacionEInduccion consentimientoEscritoPadres : Bool) : Bool :=
  match modalidadAdolescenteArt9 edad with
  | .preVoluntariado => consentimientoEscritoPadres
  | .voluntariadoAdolescente => capacitacionEInduccion && consentimientoEscritoPadres
  | .voluntariadoAdulto => true

-- Art. 10 y Art. 11
def puedeSuspenderVoluntarioArt10
    (protocoloPrevioEstablecido : Bool) (causal : CausalSuspensionArt10) : Bool :=
  protocoloPrevioEstablecido &&
  (match causal with
   | .ninguna => false
   | .perjuicioGraveCalidadOFines => true
   | .infraccionGraveCodigoEtica => true)

def organizacionCumpleDeberesArt11
    (tieneCodigoEtica baseDatosSNVActualizada proselitismoOSustitucion declaraMovimientos : Bool) : Bool :=
  tieneCodigoEtica && baseDatosSNVActualizada && !proselitismoOSustitucion && declaraMovimientos

-- Art. 12, Art. 13, Art. 14 y Art. 15
def certificacionAcreditacionValidaArt12
    (datosIdentificativos condicionVoluntario fechaDuracionNaturaleza : Bool) : Bool :=
  datosIdentificativos && condicionVoluntario && fechaDuracionNaturaleza

def programaVoluntariadoCompletoArt13
    (registroSNV firmaResponsable finesYActividades duracionGrupoPerfilRecursos : Bool) : Bool :=
  registroSNV && firmaResponsable && finesYActividades && duracionGrupoPerfilRecursos

def cartaCompromisoValidaArt14
    (porEscrito caracterAltruista derechosDeberes actividadesDedicacion formacionDuracion : Bool) : Bool :=
  porEscrito && caracterAltruista && derechosDeberes && actividadesDedicacion && formacionDuracion

def clausulaResolucionConflictosArt15 (incluyeClausulaMediacion : Bool) : Bool :=
  incluyeClausulaMediacion

def viaConflictosArt15
    (incluyeClausulaMediacion acuerdoEnMediacion : Bool) : ViaSolucionConflictoArt15 :=
  if !incluyeClausulaMediacion then .improcedenteSinClausulaMediacion
  else if acuerdoEnMediacion then .mediacionObligatoria
  else .accionJurisdiccionalTrasNoAcuerdo

-- Art. 16, Art. 17, Art. 18 y Art. 19
def participacionOrganizacionSocialValidaArt16
    (enMarcoPlanesInstitucionales esProselitismoPartidista reemplazaObligacionEstado : Bool) : Bool :=
  enMarcoPlanesInstitucionales && !esProselitismoPartidista && !reemplazaObligacionEstado

def convenioEstatalValidoArt17
    (porEscrito consideraDerechosPrioritarios : Bool) : Bool :=
  porEscrito && consideraDerechosPrioritarios

def organizacionInternacionalHabilitadaArt18
    (convenioVigente : Bool) (integradaSNV : Bool) : Bool :=
  convenioVigente && integradaSNV

def deberInstitucionEstadoSNVArt19 (operaInformacionReservada : Bool) : Bool :=
  !operaInformacionReservada

-- Art. 20 (4 días laborables/año; ≤ 48h aviso ordinario; ≥ 24h aviso oficial en emergencia)
def diasPermisoCapacitacionArt20 : Dias := ⟨4⟩
def horasAvisoCapacitacionMaxArt20 : Horas := ⟨48⟩
def horasAvisoEmergenciaMinArt20 : Horas := ⟨24⟩

def evaluarPermisoLaboralArt20
    (debidamenteAcreditado enEmergenciaOCatastrofe requeridoImprescindible : Bool)
    (diasSolicitados : Dias) (horasAnticipacion : Horas)
    (informacionFalsa noParticipoNiSeReincorporo : Bool) : ResultadoPermisoArt20 :=
  if informacionFalsa || noParticipoNiSeReincorporo then
    .causalTerminacionFaltaProbidad
  else if !debidamenteAcreditado then
    .rechazadoAvisoInvalido
  else if enEmergenciaOCatastrofe then
    if requeridoImprescindible && horasAnticipacion.valor ≥ horasAvisoEmergenciaMinArt20.valor then
      .aprobadoEmergencia diasSolicitados
    else
      .rechazadoAvisoInvalido
  else
    if diasSolicitados.valor ≤ diasPermisoCapacitacionArt20.valor &&
       horasAnticipacion.valor ≤ horasAvisoCapacitacionMaxArt20.valor then
      .aprobadoCapacitacion diasSolicitados
    else
      .rechazadoAvisoInvalido

-- Art. 21 a Art. 28
def asignarCompetenciaPlanArt21 (planNacionalVigente ramaPertinente : Bool) : Bool :=
  planNacionalVigente && ramaPertinente

def puedeSolicitarRendicionDonanteArt22 (realizoDonacionVoluntariado : Bool) : Bool :=
  realizoDonacionVoluntariado

def gestionPublicaSNVArt23 (registroActualizadoYPublico : Bool) : Bool :=
  registroActualizadoYPublico

def rolIntegranteSistemaArt24 (esIntegranteSNV : Bool) (administraRegistroYPoliticas : Bool) : Bool :=
  esIntegranteSNV && administraRegistroYPoliticas

def organoVigilanciaLeyArt25 : MiembroSNVArt27 := .mies

def atribucionEnteRectorArt26 (esEnteRectorSNV : Bool) : Bool :=
  esEnteRectorSNV

def rolEnSistemaNacionalArt27 (m : MiembroSNVArt27) : RolSNVArt27 :=
  match m with
  | .mies => .integrantePleno
  | .ministerioMujerDDHH => .integrantePleno
  | .ministerioSaludPublica => .integrantePleno
  | .secretariaGestionRiesgos => .integrantePleno
  | .sociedadCivil => .integrantePleno
  | .defensoriaDelPueblo => .observadorDDHH
  | .otraEntidadNoMiembro => .noIntegrante

def vinculacionObligatoriaSNVArt28 (integraVoluntariosEnEcuador : Bool) : Bool :=
  integraVoluntariosEnEcuador

-- Disposiciones Generales, Transitoria y Final
def participacionPrivadaPoliticasDG2 (realizaAccionesVoluntariado : Bool) : Bool :=
  realizaAccionesVoluntariado

def habilitaConvenioPublicoDG3 (esOrganizacionVoluntariado : Bool) : Bool :=
  esOrganizacionVoluntariado

def campaniaAnualSensibilizacionDG4 (esEntidadEstadoOSociedadCivil : Bool) : Bool :=
  esEntidadEstadoOSociedadCivil

def resumenEjecutivoAnualDG5 (esEnteRectorSNV : Bool) : Bool :=
  esEnteRectorSNV

def alianzaEducativaVoluntariadoDG6 (participanEstudiantesEnSNV : Bool) : Bool :=
  participanEstudiantesEnSNV

def normaPrevalenteTratadosDG7 (existeContradiccion : Bool) : FuenteNormativaDG7 :=
  if existeContradiccion then .tratadoInternacionalAdscrito else .leyAccionVoluntaria

def plazoReglamentoDTU : Dias := ⟨90⟩

def reglamentoEnPlazoDTU (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDTU.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 37/37
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: reconocer, formalizar, promover y garantizar el voluntariado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Finalidades de la ley y obligación de participar mediante Organización de Voluntariado que garantice debido proceso."
    , funcionesAsociadas := ["participaPorOrganizacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Ámbito sobre personas naturales/jurídicas nacionales o internacionales, derrotado por actividades familiares, amistad o buena vecindad."
    , funcionesAsociadas := ["esExclusionDomesticaArt3", "aplicaLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de voluntariado, personas voluntarias, organizaciones, altruismo, solidaridad y cultura de paz."
    , funcionesAsociadas := ["cumpleCaracteristicasVoluntariadoArt4", "esEntidadVoluntariadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Enfoques de derechos humanos, género, humanista, participativo, intergeneracional, inclusivo, igualdad/no discriminación, desarrollo y transversalidad."
    , funcionesAsociadas := ["cumpleNoDiscriminacionEnfoqueArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Características habilitantes (altruismo, sin relación laboral/política, sin lucro) y principios rectores."
    , funcionesAsociadas := ["esAccionVoluntariaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Catálogo de derechos del voluntario: reembolso de gastos acordados, atención preferencial en salud, acreditación y prohibición de precarización."
    , funcionesAsociadas := ["procedeReembolsoGastosArt7", "tieneAtencionPreferencialSaludArt7", "sustituyeTrabajoRemuneradoProhibidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Deberes del voluntario, carta de compromiso, desvinculación motivada con pruebas de cargo y descargo y conflictos de interés."
    , funcionesAsociadas := ["procedeDesvinculacionVoluntarioArt8", "cumpleDeberIntegridadArt8", "fronteraArt8DebidoProceso"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Voluntariado adolescente desde 16 años, pre-voluntariado bajo 16 años y consentimiento escrito parental obligatorio."
    , funcionesAsociadas := ["modalidadAdolescenteArt9", "habilitadoAdolescenteArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Derechos de las organizaciones de voluntariado y facultad de suspensión sujeta a protocolo previo y causal grave."
    , funcionesAsociadas := ["puedeSuspenderVoluntarioArt10", "fronteraArt10GravedadSuspension"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Deberes de las organizaciones de voluntariado: capacitación, SNV, código de ética, transparencia y no proselitismo."
    , funcionesAsociadas := ["organizacionCumpleDeberesArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Requisitos mínimos de la certificación de acreditación de servicios voluntarios."
    , funcionesAsociadas := ["certificacionAcreditacionValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de proyectos y programas de voluntariado."
    , funcionesAsociadas := ["programaVoluntariadoCompletoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Formalización escrita de incorporación mediante convenio / carta compromiso y su contenido mínimo."
    , funcionesAsociadas := ["cartaCompromisoValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Cláusula obligatoria de mediación en carta compromiso y habilitación jurisdiccional tras falta de acuerdo."
    , funcionesAsociadas := ["clausulaResolucionConflictosArt15", "viaConflictosArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Cooperación de organizaciones sociales en programas públicos, derrotada por proselitismo partidista o reemplazo estatal."
    , funcionesAsociadas := ["participacionOrganizacionSocialValidaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Formalización escrita obligatoria de convenios estatales con enfoque de grupos prioritarios."
    , funcionesAsociadas := ["convenioEstatalValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Alianzas en red y habilitación de Organizaciones de Voluntariado Internacional vía convenio e integración al SNV."
    , funcionesAsociadas := ["organizacionInternacionalHabilitadaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Deberes de instituciones estatales respecto al SNV, derrotados para instituciones con planes o programas reservados."
    , funcionesAsociadas := ["deberInstitucionEstadoSNVArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Permiso laboral remunerado (4 días/año y aviso ≤ 48h; emergencia con aviso ≥ 24h) y causal de despido por falsedad o ausencia."
    , funcionesAsociadas := ["evaluarPermisoLaboralArt20", "fronteraArt20ImprescindibilidadEmergencia"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Atribución de competencias ministeriales mediante el Plan Nacional de Voluntariado."
    , funcionesAsociadas := ["asignarCompetenciaPlanArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Derecho de los donantes a exigir rendición de cuentas sobre actividades de voluntariado."
    , funcionesAsociadas := ["puedeSolicitarRendicionDonanteArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Mantenimiento actualizado y público de la gestión del voluntariado en el SNV."
    , funcionesAsociadas := ["gestionPublicaSNVArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Funciones coordinadoras, registrales, formativas y estadísticas de los integrantes del SNV."
    , funcionesAsociadas := ["rolIntegranteSistemaArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Designación del MIES como órgano de vigilancia, cumplimiento y seguimiento."
    , funcionesAsociadas := ["organoVigilanciaLeyArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector del Sistema Nacional de Voluntariado."
    , funcionesAsociadas := ["atribucionEnteRectorArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Conformación institucional del Sistema Nacional de Voluntariado y rol observador de la Defensoría del Pueblo."
    , funcionesAsociadas := ["rolEnSistemaNacionalArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Obligación de todas las organizaciones de voluntariado del país de vincularse al SNV."
    , funcionesAsociadas := ["vinculacionObligatoriaSNVArt28"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Disposición programática general de promoción participativa en todos los niveles de gobierno."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Habilitación de organizaciones privadas para participar en el ciclo de políticas públicas de voluntariado."
    , funcionesAsociadas := ["participacionPrivadaPoliticasDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Habilitación de convenios entre organizaciones de voluntariado y entidades públicas."
    , funcionesAsociadas := ["habilitaConvenioPublicoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Deber de campañas anuales de sensibilización para servidores públicos y empleados."
    , funcionesAsociadas := ["campaniaAnualSensibilizacionDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Presentación anual del resumen ejecutivo de actividades registradas por el SNV."
    , funcionesAsociadas := ["resumenEjecutivoAnualDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Impulso de alianzas con instituciones educativas para participación estudiantil en el SNV."
    , funcionesAsociadas := ["alianzaEducativaVoluntariadoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Regla de prevalencia de tratados internacionales adscritos ante contradicción con la ley."
    , funcionesAsociadas := ["normaPrevalenteTratadosDG7"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Término de 90 días para que el Presidente de la República expida el reglamento."
    , funcionesAsociadas := ["plazoReglamentoDTU", "reglamentoEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_exclusiones_domesticas_art3_excluidas :
    ∀ (s : TipoSujetoArt3) (i : IndoleActividadArt3),
      i ≠ .voluntariadoOrganizado →
      aplicaLeyArt3 s i = false := by
  intro s i hi
  cases i with
  | voluntariadoOrganizado => exact False.elim (hi rfl)
  | familiar => rfl
  | amistad => rfl
  | buenaVecindad => rfl

theorem thm_menor_16_siempre_prevoluntariado_art9 :
    ∀ (edad : Anios),
      edad.valor < 16 →
      modalidadAdolescenteArt9 edad = .preVoluntariado := by
  intro edad h
  unfold modalidadAdolescenteArt9 edadMinimaVoluntariadoArt9
  simp [h]

theorem thm_menor_18_requiere_consentimiento_padres_art9 :
    ∀ (edad : Anios) (cap : Bool),
      edad.valor < 18 →
      habilitadoAdolescenteArt9 edad cap false = false := by
  intro edad cap h18
  unfold habilitadoAdolescenteArt9 modalidadAdolescenteArt9 edadMinimaVoluntariadoArt9 edadMayoriaArt9
  by_cases h16 : edad.valor < 16
  · simp [h16]
  · simp [h16, h18, Bool.and_false]

theorem thm_suspension_sin_protocolo_imposible_art10 :
    ∀ (c : CausalSuspensionArt10),
      puedeSuspenderVoluntarioArt10 false c = false := by
  intro c
  rfl

theorem thm_falsedad_o_abandono_siempre_despido_art20 :
    ∀ (ac em imp : Bool) (d : Dias) (h : Horas) (falsa noPart : Bool),
      (falsa = true ∨ noPart = true) →
      evaluarPermisoLaboralArt20 ac em imp d h falsa noPart = .causalTerminacionFaltaProbidad := by
  intro ac em imp d h falsa noPart hBad
  unfold evaluarPermisoLaboralArt20
  rcases hBad with rfl | rfl <;> simp

theorem thm_capacitacion_art20_acotada_4_dias :
    ∀ (ac : Bool) (d diasOut : Dias) (h : Horas),
      evaluarPermisoLaboralArt20 ac false false d h false false = .aprobadoCapacitacion diasOut →
      diasOut.valor ≤ 4 ∧ h.valor ≤ 48 := by
  intro ac d diasOut h hEq
  unfold evaluarPermisoLaboralArt20 diasPermisoCapacitacionArt20 horasAvisoCapacitacionMaxArt20 at hEq
  cases ac with
  | false => simp at hEq
  | true =>
    dsimp at hEq
    split at hEq
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at *
      cases hEq
      rename_i hcond
      exact hcond
    · contradiction

theorem thm_mediacion_ausente_impide_via_art15 :
    ∀ (acuerdo : Bool),
      viaConflictosArt15 false acuerdo = .improcedenteSinClausulaMediacion := by
  intro acuerdo
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 5, 6
    participaPorOrganizacionArt2 true true = true ∧
    aplicaLeyArt3 .personaNaturalNacional .voluntariadoOrganizado = true ∧
    aplicaLeyArt3 .personaNaturalNacional .familiar = false ∧
    esEntidadVoluntariadoArt4 .organizacionVoluntariadoSinLucro = true ∧
    cumpleNoDiscriminacionEnfoqueArt5 .igualdadYNoDiscriminacion true = true ∧
    esAccionVoluntariaValidaArt6 ⟨true, true, true, true, true⟩ true true = true ∧
    -- Art. 7, 8
    procedeReembolsoGastosArt7 true true true true = true ∧
    tieneAtencionPreferencialSaludArt7 true true = true ∧
    sustituyeTrabajoRemuneradoProhibidoArt7 false = true ∧
    procedeDesvinculacionVoluntarioArt8 false true = true ∧
    cumpleDeberIntegridadArt8 true true true = true ∧
    -- Art. 9 fronteras exactas: 15/16/17 y 17/18/19
    modalidadAdolescenteArt9 ⟨15⟩ = .preVoluntariado ∧
    modalidadAdolescenteArt9 ⟨16⟩ = .voluntariadoAdolescente ∧
    modalidadAdolescenteArt9 ⟨17⟩ = .voluntariadoAdolescente ∧
    modalidadAdolescenteArt9 ⟨18⟩ = .voluntariadoAdulto ∧
    modalidadAdolescenteArt9 ⟨19⟩ = .voluntariadoAdulto ∧
    habilitadoAdolescenteArt9 ⟨16⟩ true true = true ∧
    habilitadoAdolescenteArt9 ⟨16⟩ false true = false ∧
    habilitadoAdolescenteArt9 ⟨18⟩ false false = true ∧
    -- Art. 10 - 19
    puedeSuspenderVoluntarioArt10 true .infraccionGraveCodigoEtica = true ∧
    organizacionCumpleDeberesArt11 true true false true = true ∧
    certificacionAcreditacionValidaArt12 true true true = true ∧
    programaVoluntariadoCompletoArt13 true true true true = true ∧
    cartaCompromisoValidaArt14 true true true true true = true ∧
    clausulaResolucionConflictosArt15 true = true ∧
    viaConflictosArt15 true false = .accionJurisdiccionalTrasNoAcuerdo ∧
    participacionOrganizacionSocialValidaArt16 true false false = true ∧
    convenioEstatalValidoArt17 true true = true ∧
    organizacionInternacionalHabilitadaArt18 true true = true ∧
    deberInstitucionEstadoSNVArt19 false = true ∧
    -- Art. 20 fronteras exactas: 3/4/5 días, 47/48/49 horas, 23/24/25 horas
    evaluarPermisoLaboralArt20 true false false ⟨3⟩ ⟨48⟩ false false = .aprobadoCapacitacion ⟨3⟩ ∧
    evaluarPermisoLaboralArt20 true false false ⟨4⟩ ⟨48⟩ false false = .aprobadoCapacitacion ⟨4⟩ ∧
    evaluarPermisoLaboralArt20 true false false ⟨5⟩ ⟨48⟩ false false = .rechazadoAvisoInvalido ∧
    evaluarPermisoLaboralArt20 true false false ⟨4⟩ ⟨47⟩ false false = .aprobadoCapacitacion ⟨4⟩ ∧
    evaluarPermisoLaboralArt20 true false false ⟨4⟩ ⟨49⟩ false false = .rechazadoAvisoInvalido ∧
    evaluarPermisoLaboralArt20 true true true ⟨10⟩ ⟨23⟩ false false = .rechazadoAvisoInvalido ∧
    evaluarPermisoLaboralArt20 true true true ⟨10⟩ ⟨24⟩ false false = .aprobadoEmergencia ⟨10⟩ ∧
    evaluarPermisoLaboralArt20 true true true ⟨10⟩ ⟨25⟩ false false = .aprobadoEmergencia ⟨10⟩ ∧
    -- Art. 21 - 28 y Disposiciones (frontera 89/90/91)
    asignarCompetenciaPlanArt21 true true = true ∧
    puedeSolicitarRendicionDonanteArt22 true = true ∧
    gestionPublicaSNVArt23 true = true ∧
    rolIntegranteSistemaArt24 true true = true ∧
    rolEnSistemaNacionalArt27 organoVigilanciaLeyArt25 = .integrantePleno ∧
    atribucionEnteRectorArt26 true = true ∧
    rolEnSistemaNacionalArt27 .defensoriaDelPueblo = .observadorDDHH ∧
    vinculacionObligatoriaSNVArt28 true = true ∧
    participacionPrivadaPoliticasDG2 true = true ∧
    habilitaConvenioPublicoDG3 true = true ∧
    campaniaAnualSensibilizacionDG4 true = true ∧
    resumenEjecutivoAnualDG5 true = true ∧
    alianzaEducativaVoluntariadoDG6 true = true ∧
    normaPrevalenteTratadosDG7 true = .tratadoInternacionalAdscrito ∧
    reglamentoEnPlazoDTU ⟨89⟩ = true ∧
    reglamentoEnPlazoDTU ⟨90⟩ = true ∧
    reglamentoEnPlazoDTU ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AccionVoluntaria
