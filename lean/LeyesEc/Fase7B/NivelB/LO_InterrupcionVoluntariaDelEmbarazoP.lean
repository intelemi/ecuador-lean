import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_InterrupcionVoluntariaDelEmbarazoP

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica que Regula la Interrupción Voluntaria del Embarazo para Niñas,
Adolescentes y Mujeres en Caso de Violación**
(R.O. 53, Segundo Suplemento, 29-04-2022; 77/77 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 77 unidades oficiales:
  - Título I (Arts. 1–7): objeto, ámbito territorial obligatorio, fines, protección reforzada,
    principios (confidencialidad compatible con denuncia COIP, gratuidad pública, no maleficencia,
    autonomía, progresividad), enfoques y definiciones.
  - Título II (Arts. 8–26): no penalización, derechos y atención integral, estándares de servicio,
    reglas especiales para niñas/adolescentes, discapacidad mental/sensorial, comunas/pueblos/nacionalidades,
    personas privadas de libertad y movilidad humana; plazo de 12 semanas salvo discapacidad mental
    (Art. 18), requisitos alternativos del Art. 19 (denuncia, declaración juramentada o examen médico),
    consentimiento informado (Arts. 20–22), personal de salud y parteras (Art. 23), notificación a Fiscalía
    en 24 horas y derivación (Art. 24), prohibiciones incl. objeción institucional en hospitales
    públicos (Art. 25) y objeción de conciencia del profesional (Art. 26).
  - Título III (Arts. 27–51): obligaciones del Estado, rectoría MSP y coordinación interinstitucional,
    plazos de Fiscalía (24 h), anticoncepción de emergencia (120 h), procedimiento (4 días) y referencia
    (24 h), régimen de objeción de conciencia (Arts. 44–45), recurso urgente (Art. 46) y reparación
    integral mínima de 1 año (Arts. 48–49).
  - Título IV (Arts. 52–60): faltas LOSEP leves/graves y multas sanitarias (1, hasta 4, hasta 10 SBU).
  - Disposiciones Generales (2), Transitorias (6: 60/90/180 días y 6 meses), Reformatorias a LOS/CONA (8)
    y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_InterrupcionVoluntariaDelEmbarazoP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (77/77 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 77
  , fechaVigenciaDesde := 20220429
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
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEstablecimientoSalud where
  | publicoSNS
  | privadoConServicioIVE
  | privadoObjetorInstitucional
  deriving DecidableEq, Repr, BEq

inductive CondicionVulnerabilidadIVE where
  | ningunaAdicional
  | ninaOAdolescente
  | discapacidadMental
  | discapacidadSensorial
  | movilidadHumana
  | privadaDeLibertad
  | comunaPuebloNacionalidad
  deriving DecidableEq, Repr, BEq

structure SolicitanteIVE where
  enTerritorioEcuatoriano : Bool
  embarazoPorViolacion : Bool
  solicitaInterrupcion : Bool
  esMenorDeEdad : Bool
  tieneDiscapacidadMental : Bool
  semanasGestacion : Nat
  deriving DecidableEq, Repr, BEq

inductive RequisitoAdmisibilidadArt19 where
  | denunciaPenal (presentada : Bool)
  | declaracionJuramentada (suscritaPorVictima : Bool) (suscritaPorRepresentante : Bool) (representanteEsAgresor : Bool)
  | examenSaludBajoJuramento (indiciosSerios : Bool)
  deriving DecidableEq, Repr, BEq

structure ConsentimientoInformadoArt20 where
  previo : Bool
  libreSinCoaccionNiDolo : Bool
  personalOAutorizado : Bool
  plenoEInformado : Bool
  ecografiaPrevia : Bool
  reducidoAEscritoConFirmaOHuella : Bool
  deriving DecidableEq, Repr, BEq

inductive RolPersonalSaludArt23 where
  | profesionalIntervencionDirecta
  | parteraAncestralCapacitada
  | personalApoyoOAdministrativo
  deriving DecidableEq, Repr, BEq

inductive ModalidadObjecionConciencia where
  | individual
  | colectiva
  | institucional
  deriving DecidableEq, Repr, BEq

structure ContextoObjecionArt44 where
  manifestadaPorEscrito : Bool
  mismaDecisionPublicoPrivado : Bool
  revocoObjecion : Bool
  peligroVidaOSaludInmediato : Bool
  esAsesoriaOPostAtencion : Bool
  esHospitalEstatal : Bool
  modalidad : ModalidadObjecionConciencia
  cumpleDerivacion : Bool
  deriving DecidableEq, Repr, BEq

inductive ConductaInfraccionSalud where
  | noEntregarInfoOpciones
  | privarAsesoriaYAcompanamiento
  | entregarInfoFalsaOIncompleta
  | omitirRegistroYNotificacionEstadistica
  | obstaculizarConDilacionExcedePlazo (dilacionBurocraticaAjena : Bool)
  | exigirRequisitosNoPrevistos
  | danoPorFaltaDebidaDiligencia
  | negarAtencionEmergenciaOEnCurso
  | omitirNotificacionDelitoFiscalia
  | noEjecutarSiendoNoObjetor
  | objetorNoDerivaInmediatamente
  | emplearMetodoDescartadoConDanoGrave
  | inaplicarCoexistenciaCausales
  | vulnerarSecretoProfesional
  | noGarantizarPersonalNoObjetor
  | obstruccionPremeditadaDirectivo (dilacionPropiaTramite : Bool)
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaLOSEPArt52 where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive SupuestoFaltaLOSEP where
  | omitirInformacionOpciones
  | incumplirAccesoSaludPsicosocialLegal
  | inobservarAtencionEspecializada
  | incumplirCoordinacionInterinstitucional
  | inobservarCapacitacionYSensibilizacion
  deriving DecidableEq, Repr, BEq

inductive CuerpoReformadoIVE where
  | leyOrganicaSalud (articulo : Nat)
  | codigoOrganicoNinezAdolescencia (articulo : Nat)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5ProPersonaYNoMaleficencia : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Ponderación Pro Persona entre los derechos de la víctima y la protección constitucional de la vida desde la concepción"
  , motivoAbstencion :=
      "El balance interpretativo en casos concretos y la determinación de estándares médicos vigentes en el tiempo son estándares abiertos."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional, jueces constitucionales y Corte Constitucional del Ecuador"
  }

def fronteraArt38EvidenciaCientifica : FormalisationBoundary :=
  { unidadId := "art-38"
  , conceptoIndeterminado :=
      "Métodos basados en la evidencia científica y acreditaciones profesionales en guías de práctica clínica"
  , motivoAbstencion :=
      "Los procedimientos clínicos idóneos varían según evolución científica y guías técnicas periódicas del MSP."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional (Ministerio de Salud Pública)"
  }

def fronteraArt49ReparacionProporcional : FormalisationBoundary :=
  { unidadId := "art-49"
  , conceptoIndeterminado :=
      "Medidas de reparación integral proporcionales al daño al proyecto de vida y enfoque diferencial"
  , motivoAbstencion :=
      "El alcance concreto de la reparación se determina caso a caso escuchando a la víctima; solo el piso mínimo de 1 año de atención es determinista."
  , autoridadInterprete :=
      "Jueces competentes y entidades del sistema de protección y salud"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 4
def aplicaLeyTerritorialIVE (s : SolicitanteIVE) : Bool :=
  s.enTerritorioEcuatoriano && s.embarazoPorViolacion && s.solicitaInterrupcion

def requiereProteccionReforzadaArt4 (c : CondicionVulnerabilidadIVE) : Bool :=
  match c with
  | .ningunaAdicional => false
  | _ => true

-- Art. 5 y Art. 27
def costoServicioPublicoArt5 (resideEnEcuador : Bool) (tipo : TipoEstablecimientoSalud) : Bool :=
  resideEnEcuador && (match tipo with | .publicoSNS => true | _ => false)

def procedeRepeticionAgresorArt5 (responsablePenalDeclarado : Bool) : Bool :=
  responsablePenalDeclarado

def tarifaPrivadaValidaArt27 (aplicaTablaMSP : Bool) (esPrivadoQuePresta : Bool) : Bool :=
  esPrivadoQuePresta && aplicaTablaMSP

-- Art. 7 y Art. 20–21
def esConsentimientoValidoArt20 (c : ConsentimientoInformadoArt20) : Bool :=
  c.previo && c.libreSinCoaccionNiDolo && c.personalOAutorizado && c.plenoEInformado

def formularioConsentimientoCompletoArt21 (c : ConsentimientoInformadoArt20) (costoCobrado : CentavosUSD) : Bool :=
  esConsentimientoValidoArt20 c && c.ecografiaPrevia && c.reducidoAEscritoConFirmaOHuella && (costoCobrado.valor == 0)

-- Art. 8 y Art. 17
def esPenalizableAbortoPorViolacionArt8 (s : SolicitanteIVE) : Bool :=
  !(aplicaLeyTerritorialIVE s)

def interpretacionFavorableAdmisibleArt17 (menoscabaDerechosProtegidos : Bool) : Bool :=
  !menoscabaDerechosProtegidos

-- Art. 9, Art. 10, Art. 11
def garantiaAccesoSinObstruccionArt9 (enCentroAcogimiento : Bool) (obstaculoReligiosoOAdmin : Bool) : Bool :=
  if enCentroAcogimiento then !obstaculoReligiosoOAdmin else !obstaculoReligiosoOAdmin

def atencionIntegralCompletaArt10 (consejeria profilaxisVIH anticoncepcion proc psicologia remisionLegal examen evidencia : Bool) : Bool :=
  consejeria && profilaxisVIH && anticoncepcion && proc && psicologia && remisionLegal && examen && evidencia

def servicioCumpleEstandaresArt11 (protocoloCultural insumos disponiblesSinDilacion gratuitoPublico : Bool) : Bool :=
  protocoloCultural && insumos && disponiblesSinDilacion && gratuitoPublico

-- Art. 12, Art. 13, Art. 22
def puedeDenunciarOAccederSinRepresentanteAgresorArt12 (esMenor : Bool) (representanteEsAgresor : Bool) : Bool :=
  if !esMenor then true else !representanteEsAgresor

def autorizacionSustitutivaValidaArt22
    (representanteEsAgresor : Bool)
    (autorizaTrabajadoraSocial : Bool)
    (autorizaMedicoTratante : Bool)
    (autorizaDefensoriaPueblo : Bool) : Bool :=
  if !representanteEsAgresor then true
  else autorizaTrabajadoraSocial && autorizaMedicoTratante && autorizaDefensoriaPueblo

def accesoConSistemaApoyoDiscapacidadArt13 (tieneSistemaApoyo : Bool) (requiereLenguaSenas : Bool) (tieneInterprete : Bool) : Bool :=
  tieneSistemaApoyo && (!requiereLenguaSenas || tieneInterprete)

-- Art. 14, Art. 15, Art. 16
def garantiaInterculturalArt14 (traducidaKichwaShuar : Bool) (respetaParteraCapacitada : Bool) : Bool :=
  traducidaKichwaShuar && respetaParteraCapacitada

def derivacionPrivadaLibertadArt15 (privadaLibertad : Bool) (derivacionInmediataSNS : Bool) : Bool :=
  if privadaLibertad then derivacionInmediataSNS else true

def prohibidoCondicionarPorEstatusMigratorioArt16 (exigeDocumentoMigratorio : Bool) (devuelvePaisOrigen : Bool) : Bool :=
  exigeDocumentoMigratorio || devuelvePaisOrigen

-- Art. 18 (12 semanas de gestación, excepción discapacidad mental)
def plazoMaximoSemanasArt18 : Nat := 12

def dentroPlazoGestacionalArt18 (s : SolicitanteIVE) (verificadoPorProfesionalSalud : Bool) : Bool :=
  verificadoPorProfesionalSalud &&
  (s.tieneDiscapacidadMental || decide (s.semanasGestacion ≤ plazoMaximoSemanasArt18))

-- Art. 19
def cumpleRequisitoAdmisibilidadArt19 (tieneDiscapacidadMental : Bool) (req : RequisitoAdmisibilidadArt19) : Bool :=
  match req with
  | .denunciaPenal presentada =>
      if tieneDiscapacidadMental then true else presentada
  | .declaracionJuramentada porVictima porRep repEsAgresor =>
      porVictima || (porRep && !repEsAgresor)
  | .examenSaludBajoJuramento indicios => indicios

def habilitadoParaIVE
    (s : SolicitanteIVE)
    (verificadoProfesional : Bool)
    (req : RequisitoAdmisibilidadArt19)
    (consentimiento : ConsentimientoInformadoArt20)
    (costoFormulario : CentavosUSD)
    (examenesYProfilaxis : Bool) : Bool :=
  aplicaLeyTerritorialIVE s &&
  dentroPlazoGestacionalArt18 s verificadoProfesional &&
  cumpleRequisitoAdmisibilidadArt19 s.tieneDiscapacidadMental req &&
  formularioConsentimientoCompletoArt21 consentimiento costoFormulario &&
  examenesYProfilaxis

-- Art. 23
def puedeEjecutarProcedimientoArt23 (rol : RolPersonalSaludArt23) (capacitadoYNormado : Bool) : Bool :=
  match rol with
  | .profesionalIntervencionDirecta => capacitadoYNormado
  | .parteraAncestralCapacitada => capacitadoYNormado
  | .personalApoyoOAdministrativo => false

-- Art. 24 y Art. 43 (Notificación a Fiscalía en 24 horas)
def plazoNotificacionFiscaliaHorasArt24 : Horas := ⟨24⟩

def notificacionFiscaliaEnPlazoArt24 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoNotificacionFiscaliaHorasArt24.valor)

def contenidoNotificacionFiscaliaArt43 (copiaEnExpediente : Bool) (constaDiscapacidadOMenor : Bool) (aplicaEspecial : Bool) : Bool :=
  copiaEnExpediente && (!aplicaEspecial || constaDiscapacidadOMenor)

def deberDerivacionObjetorArt24 (esUnicoProfesionalZonaRemota : Bool) (esObjetor : Bool) (derivaSinDilacionConFecha : Bool) : Bool :=
  if esUnicoProfesionalZonaRemota && esObjetor then derivaSinDilacionConFecha else true

-- Art. 25, Art. 26, Art. 44, Art. 45 (Objeción de conciencia y prohibiciones)
def procedeObjecionInstitucionalArt25 (tipo : TipoEstablecimientoSalud) : Bool :=
  match tipo with
  | .publicoSNS => false
  | .privadoConServicioIVE => true
  | .privadoObjetorInstitucional => true

def objecionProcedenteArt44 (ctx : ContextoObjecionArt44) : Bool :=
  if ctx.peligroVidaOSaludInmediato then false
  else if ctx.esAsesoriaOPostAtencion then false
  else if ctx.esHospitalEstatal && ctx.modalidad == .institucional then false
  else if ctx.revocoObjecion then false
  else ctx.manifestadaPorEscrito && ctx.mismaDecisionPublicoPrivado && ctx.cumpleDerivacion

def secretoProfesionalAplicaArt45 (esInfoConsultaMedica : Bool) (requeridaParaInvestigacionDelito : Bool) : Bool :=
  esInfoConsultaMedica && !requeridaParaInvestigacionDelito

-- Art. 28, Art. 29, Art. 30
def rectoriaAutoridadSanitariaArt28 (esMinisterioSalud : Bool) : Bool :=
  esMinisterioSalud

def aplicaSectorPrivadoArt29_30 (ofreceServicioIVE : Bool) (objetorInstitucional : Bool) : Bool :=
  ofreceServicioIVE && !objetorInstitucional

-- Art. 31 (Derivación desde Fiscalía en 24 horas)
def plazoDerivacionFiscaliaHorasArt31 : Horas := ⟨24⟩

def derivacionFiscaliaEnPlazoArt31 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoDerivacionFiscaliaHorasArt31.valor)

-- Art. 32, 33, 34, 35, 36, 37 (Competencias interinstitucionales)
def patrocinioDefensoriaPublicaArt32 (solicitaVictima : Bool) (denunciaInfanticidio : Bool) (tutelaObjecion : Bool) : Bool :=
  solicitaVictima || denunciaInfanticidio || tutelaObjecion

def actuacionJuntaCantonalNNAArt33 (emiteMedidasInmediatas : Bool) (tramitaConfirmacionJudicial : Bool) : Bool :=
  emiteMedidasInmediatas && tramitaConfirmacionJudicial

def actuacionAutoridadSNIPEVMArt34 (informaOpciones : Bool) (articulaSalud : Bool) (denunciaFiscalia : Bool) : Bool :=
  informaOpciones && articulaSalud && denunciaFiscalia

def competenciaDefensoriaPuebloArt35 (medidaObligatoria : Bool) (tutelaAccesoOObjecionOVida : Bool) : Bool :=
  medidaObligatoria && tutelaAccesoOObjecionOVida

def atencionMIESArt36 (acogimientoAdaptado : Bool) (derivacionSinDilaciones : Bool) : Bool :=
  acogimientoAdaptado && derivacionSinDilaciones

def protocoloEducacionArt37 (deteccionDocente : Bool) (derivacionSinDilaciones : Bool) : Bool :=
  deteccionDocente && derivacionSinDilaciones

-- Art. 39 (Anticoncepción de emergencia: máximo 120 horas)
def plazoAnticoncepcionEmergenciaHorasArt39 : Horas := ⟨120⟩

def anticoncepcionEmergenciaEnPlazoArt39 (horasDesdeViolacion : Horas) : Bool :=
  decide (horasDesdeViolacion.valor ≤ plazoAnticoncepcionEmergenciaHorasArt39.valor)

-- Art. 40 y Art. 42
def informacionCumpleCriteriosArt40 (completa imparcial oportuna basadaEnEvidencia : Bool) : Bool :=
  completa && imparcial && oportuna && basadaEnEvidencia

def acompanamientoPostArt42 (asesoriaAnticoncepcion seguimiento orientacionSocialJudicial : Bool) : Bool :=
  asesoriaAnticoncepcion && seguimiento && orientacionSocialJudicial

-- Art. 41 (Plazo de ejecución 4 días; referencia por falta de capacidad resolutiva 24 horas)
def plazoInterrupcionDiasArt41 : Dias := ⟨4⟩
def plazoReferenciaHorasArt41 : Horas := ⟨24⟩

def procedimientoEnPlazoArt41 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ plazoInterrupcionDiasArt41.valor)

def referenciaEnPlazoArt41 (tieneCapacidadResolutiva : Bool) (horasHastaReferencia : Horas) (costoTrasladadoVictima : CentavosUSD) : Bool :=
  if tieneCapacidadResolutiva then costoTrasladadoVictima.valor == 0
  else decide (horasHastaReferencia.valor ≤ plazoReferenciaHorasArt41.valor) && costoTrasladadoVictima.valor == 0

-- Art. 46, Art. 47, Art. 48, Art. 49
def procedeRecursoUrgenteArt46 (denegadoAcceso : Bool) (incumplidoProcedimiento : Bool) : Bool :=
  denegadoAcceso || incumplidoProcedimiento

def concurrenciaResponsabilidadesArt47 (sancionAdmin : Bool) (responsabilidadCivilOPenal : Bool) : Bool :=
  sancionAdmin || responsabilidadCivilOPenal

def alcanceReparacionArt48 (investigacionPenal : Bool) (serviciosPsicosocialesLegales : Bool) : Bool :=
  investigacionPenal && serviciosPsicosocialesLegales

def plazoMinimoAtencionReparacionAniosArt49 : Anios := ⟨1⟩

def cumpleAtencionMinimaReparacionArt49 (aniosAtencion : Anios) : Bool :=
  decide (plazoMinimoAtencionReparacionAniosArt49.valor ≤ aniosAtencion.valor)

-- Art. 52–60 (Infracciones LOSEP y multas en el ámbito de salud)
def clasificarFaltaLOSEPArt53_54 (s : SupuestoFaltaLOSEP) : GravedadFaltaLOSEPArt52 :=
  match s with
  | .omitirInformacionOpciones => .leve
  | .incumplirAccesoSaludPsicosocialLegal => .leve
  | .inobservarAtencionEspecializada => .grave
  | .incumplirCoordinacionInterinstitucional => .grave
  | .inobservarCapacitacionYSensibilizacion => .grave

def multaLeveSaludSBUArt56 : SBU := ⟨1⟩
def topeMultaMediaSaludSBUArt57 : SBU := ⟨4⟩
def topeMultaGraveSaludSBUArt58 : SBU := ⟨10⟩
def topeMultaDirectivoSaludSBUArt59 : SBU := ⟨10⟩

def multaSBUInfraccionSaludArt56_59 (c : ConductaInfraccionSalud) (multaSolicitada : SBU) : SBU :=
  match c with
  | .noEntregarInfoOpciones => multaLeveSaludSBUArt56
  | .privarAsesoriaYAcompanamiento => multaLeveSaludSBUArt56
  | .entregarInfoFalsaOIncompleta => multaLeveSaludSBUArt56
  | .omitirRegistroYNotificacionEstadistica => multaLeveSaludSBUArt56
  | .obstaculizarConDilacionExcedePlazo true => ⟨0⟩
  | .obstaculizarConDilacionExcedePlazo false => ⟨min multaSolicitada.cantidad topeMultaMediaSaludSBUArt57.cantidad⟩
  | .exigirRequisitosNoPrevistos => ⟨min multaSolicitada.cantidad topeMultaMediaSaludSBUArt57.cantidad⟩
  | .danoPorFaltaDebidaDiligencia => ⟨min multaSolicitada.cantidad topeMultaMediaSaludSBUArt57.cantidad⟩
  | .negarAtencionEmergenciaOEnCurso => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .omitirNotificacionDelitoFiscalia => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .noEjecutarSiendoNoObjetor => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .objetorNoDerivaInmediatamente => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .emplearMetodoDescartadoConDanoGrave => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .inaplicarCoexistenciaCausales => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .vulnerarSecretoProfesional => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .noGarantizarPersonalNoObjetor => ⟨min multaSolicitada.cantidad topeMultaGraveSaludSBUArt58.cantidad⟩
  | .obstruccionPremeditadaDirectivo true => ⟨0⟩
  | .obstruccionPremeditadaDirectivo false => ⟨min multaSolicitada.cantidad topeMultaDirectivoSaludSBUArt59.cantidad⟩

def accesoIndependienteDeProcedimientoArt60 (procedimientoAdminActivo : Bool) (accesoPermitido : Bool) : Bool :=
  if procedimientoAdminActivo then accesoPermitido else accesoPermitido

-- Disposiciones Generales, Transitorias, Reformatorias y Final
def garantiaPresupuestariaDG2 (finanzasYPlanificacionAseguran : Bool) : Bool :=
  finanzasYPlanificacionAseguran

def plazoReglamentoDT1 : Dias := ⟨60⟩
def plazoAdecuacionDT2 : Dias := ⟨90⟩
def plazoActualizacionGuiaDT3 : Dias := ⟨90⟩
def plazoNormasTecnicasDT4 : Dias := ⟨180⟩
def plazoDesarrolloPoliticaDT5 : Dias := ⟨90⟩
def plazoImplementacionPoliticaDT5 : Meses := ⟨6⟩
def plazoFormularioNotificacionDT6 : Dias := ⟨60⟩

def reglamentoEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDT1.valor)

def adecuacionInternaEnPlazoDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoAdecuacionDT2.valor)

def actualizacionGuiaEnPlazoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoActualizacionGuiaDT3.valor)

def normasTecnicasEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormasTecnicasDT4.valor)

def politicaReforzadaDesarrolladaEnPlazoDT5 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoDesarrolloPoliticaDT5.valor)

def politicaReforzadaImplementadaEnPlazoDT5 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoImplementacionPoliticaDT5.valor)

def formularioNotificacionEnPlazoDT6 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoFormularioNotificacionDT6.valor)

def reformaEnCuerpoIVE (c : CuerpoReformadoIVE) : Bool :=
  match c with
  | .leyOrganicaSalud art => art == 6 || art == 7 || art == 22 || art == 29 || art == 32
  | .codigoOrganicoNinezAdolescencia art => art == 27 || art == 30

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 77/77
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular el aborto consentido en caso de violación sin menoscabar protección desde la concepción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial nacional y amparo obligatorio para toda persona gestante embarazada por violación en Ecuador."
    , funcionesAsociadas := ["SolicitanteIVE", "aplicaLeyTerritorialIVE"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines declarativos de la Ley (dignidad, requisitos, obligaciones del SNS, prevención de revictimización y redes de apoyo)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Atención especial y protección reforzada para niñas, discapacidad, movilidad humana, privadas de libertad y pueblos."
    , funcionesAsociadas := ["CondicionVulnerabilidadIVE", "requiereProteccionReforzadaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Principios rectores: gratuidad en sector público, repetición contra agresor y estándar abierto Pro Persona."
    , funcionesAsociadas := ["costoServicioPublicoArt5", "procedeRepeticionAgresorArt5", "fronteraArt5ProPersonaYNoMaleficencia"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Enfoques de derechos humanos, género, intergeneracional, movilidad humana, interculturalidad, discapacidad e interseccionalidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Definiciones legales: consentimiento informado, estereotipos, IVE, víctima Art. 171 COIP, personal de salud, revictimización y sistema de apoyo."
    , funcionesAsociadas := ["ConsentimientoInformadoArt20", "RolPersonalSaludArt23"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "No penalización de niñas, adolescentes y mujeres embarazadas por violación que accedan al aborto consentido."
    , funcionesAsociadas := ["esPenalizableAbortoPorViolacionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Catálogo de derechos garantizados y prohibición de obstrucción administrativa o religiosa en centros de acogimiento."
    , funcionesAsociadas := ["garantiaAccesoSinObstruccionArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Contenido obligatorio de la atención integral pre y post procedimiento (consejería, profilaxis VIH, anticoncepción, examen y evidencia)."
    , funcionesAsociadas := ["atencionIntegralCompletaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Estándares de aceptabilidad, disponibilidad, accesibilidad, gratuidad pública, calidad y celeridad."
    , funcionesAsociadas := ["servicioCumpleEstandaresArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Autonomía progresiva de niñas y adolescentes y exclusión de autorización o acompañamiento del agresor."
    , funcionesAsociadas := ["puedeDenunciarOAccederSinRepresentanteAgresorArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Sistemas de apoyo para discapacidad mental e intérprete en lengua de señas para discapacidad sensorial."
    , funcionesAsociadas := ["accesoConSistemaApoyoDiscapacidadArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Aceptabilidad cultural, traducción al kichwa/shuar y lenguas ancestrales, e inclusión de parteras capacitadas."
    , funcionesAsociadas := ["garantiaInterculturalArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Atención urgente y derivación inmediata al SNS de personas gestantes privadas de la libertad."
    , funcionesAsociadas := ["derivacionPrivadaLibertadArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Ciudadanía universal, prohibición de devolución y de exigir documentos migratorios para acceder a IVE."
    , funcionesAsociadas := ["prohibidoCondicionarPorEstatusMigratorioArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Regla de interpretación prohibiendo cualquier hermenéutica en detrimento de las personas protegidas."
    , funcionesAsociadas := ["interpretacionFavorableAdmisibleArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Plazo máximo de 12 semanas de gestación verificadas por profesional de salud, derrotado en caso de discapacidad mental."
    , funcionesAsociadas := ["plazoMaximoSemanasArt18", "dentroPlazoGestacionalArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Requisitos alternativos de admisibilidad (denuncia salvo discapacidad mental, declaración juramentada o examen médico)."
    , funcionesAsociadas := ["RequisitoAdmisibilidadArt19", "cumpleRequisitoAdmisibilidadArt19", "habilitadoParaIVE"] }
  , { unidadId := "art-20"
    , categoria := .definicion
    , resumen := "Elementos esenciales de validez del consentimiento informado (previo, libre, personal, pleno e informado)."
    , funcionesAsociadas := ["ConsentimientoInformadoArt20", "esConsentimientoValidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Ecografía previa, explicación completa, formulario gratuito y reducción a escrito con firma o huella."
    , funcionesAsociadas := ["formularioConsentimientoCompletoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_derrotable
    , resumen := "Reglas especiales de consentimiento, formatos accesibles y autorización sustitutiva si el representante legal es agresor."
    , funcionesAsociadas := ["autorizacionSustitutivaValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .definicion
    , resumen := "Distinción entre personal de salud general y el habilitado para intervenir directamente (incl. parteras capacitadas)."
    , funcionesAsociadas := ["RolPersonalSaludArt23", "puedeEjecutarProcedimientoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Deberes del personal de salud, notificación a Fiscalía en 24 horas y derivación sin dilación en zonas remotas."
    , funcionesAsociadas := ["plazoNotificacionFiscaliaHorasArt24", "notificacionFiscaliaEnPlazoArt24", "deberDerivacionObjetorArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Prohibiciones al personal de salud, incluyendo prohibición de objeción institucional en hospitales estatales."
    , funcionesAsociadas := ["procedeObjecionInstitucionalArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Derechos del profesional que interviene directamente, incluyendo objeción personal, colectiva o institucional privada."
    , funcionesAsociadas := ["ModalidadObjecionConciencia", "procedeObjecionInstitucionalArt25"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Obligaciones del Estado, gratuidad pública, tarifa única privada, registro estadístico y protección de nacidos vivos."
    , funcionesAsociadas := ["tarifaPrivadaValidaArt27", "costoServicioPublicoArt5"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Atribución de rectoría exclusiva a la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["rectoriaAutoridadSanitariaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_mixta
    , resumen := "Articulación interinstitucional y aplicación al sector privado que haya decidido prestar el servicio."
    , funcionesAsociadas := ["aplicaSectorPrivadoArt29_30"] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Responsabilidades del ente rector de salud y supervisión sobre establecimientos privados no objetores."
    , funcionesAsociadas := ["aplicaSectorPrivadoArt29_30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Deberes de Fiscalía General del Estado y derivación al SNS en un plazo máximo de 24 horas."
    , funcionesAsociadas := ["plazoDerivacionFiscaliaHorasArt31", "derivacionFiscaliaEnPlazoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_mixta
    , resumen := "Competencia de Defensoría Pública para patrocinar a víctimas, denunciantes y profesionales objetores."
    , funcionesAsociadas := ["patrocinioDefensoriaPublicaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Deberes de Juntas Cantonales NNA: medidas de protección inmediatas, confirmación judicial y denuncia."
    , funcionesAsociadas := ["actuacionJuntaCantonalNNAArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Deberes de Juntas Cantonales, Tenientes Políticos y Comisarios Nacionales en el sistema contra la violencia."
    , funcionesAsociadas := ["actuacionAutoridadSNIPEVMArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Competencias de la Defensoría del Pueblo para tutelar acceso a IVE, objeción de conciencia y vida de nacidos vivos."
    , funcionesAsociadas := ["competenciaDefensoriaPuebloArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del MIES sobre casas de acogimiento, adopción y derivación pronta al SNS."
    , funcionesAsociadas := ["atencionMIESArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Responsabilidades de la autoridad nacional de educación para detección docente y derivación sin dilaciones."
    , funcionesAsociadas := ["protocoloEducacionArt37"] }
  , { unidadId := "art-38"
    , categoria := .estandar_abierto
        { unidadId := "art-38"
        , conceptoIndeterminado := "Métodos basados en evidencia científica recogidos en guías clínicas y acreditaciones"
        , motivoAbstencion := "Estándar técnico-médico evolutivo determinado por guías clínicas vigentes del MSP."
        , autoridadInterprete := "Autoridad Sanitaria Nacional (MSP)" }
    , resumen := "Métodos seguros basados en evidencia científica y guías de práctica clínica vigentes."
    , funcionesAsociadas := ["fronteraArt38EvidenciaCientifica"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Provisión de anticoncepción de emergencia hasta un máximo de 120 horas después de ocurrida la violación."
    , funcionesAsociadas := ["plazoAnticoncepcionEmergenciaHorasArt39", "anticoncepcionEmergenciaEnPlazoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Derecho a información completa, precisa, imparcial y oportuna basada en evidencia científica."
    , funcionesAsociadas := ["informacionCumpleCriteriosArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 4 días para ejecutar la interrupción y 24 horas para referir sin costo si falta capacidad resolutiva."
    , funcionesAsociadas := ["plazoInterrupcionDiasArt41", "plazoReferenciaHorasArt41", "procedimientoEnPlazoArt41", "referenciaEnPlazoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Asesoría en anticoncepción y acompañamiento social, psicológico y judicial posterior al procedimiento."
    , funcionesAsociadas := ["acompanamientoPostArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Notificación obligatoria del establecimiento a Fiscalía con copia en expediente y constancia de discapacidad o minoría de edad."
    , funcionesAsociadas := ["contenidoNotificacionFiscaliaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_derrotable
    , resumen := "Objeción de conciencia (directa o indirecta) derrotada en peligro inmediato de vida/salud, asesoría/post-atención y hospitales estatales."
    , funcionesAsociadas := ["ContextoObjecionArt44", "objecionProcedenteArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Formalidad escrita y alcance unificado público/privado de la objeción y revocatoria, y alcance del secreto profesional."
    , funcionesAsociadas := ["objecionProcedenteArt44", "secretoProfesionalAplicaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Recurso sencillo y rápido por denegación o incumplimiento, tramitación urgente e interpretación más favorable."
    , funcionesAsociadas := ["procedeRecursoUrgenteArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad sancionatoria administrativa por ausencia, denegación u obstrucción independiente de la civil y penal."
    , funcionesAsociadas := ["concurrenciaResponsabilidadesArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_mixta
    , resumen := "Reparación integral en sentido amplio: investigación penal, atención psicosocial/legal y reparación por denegación."
    , funcionesAsociadas := ["alcanceReparacionArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_mixta
    , resumen := "Criterios de reparación integral y piso mínimo determinista de 1 año de atención psicológica, social y legal."
    , funcionesAsociadas := ["plazoMinimoAtencionReparacionAniosArt49", "cumpleAtencionMinimaReparacionArt49", "fronteraArt49ReparacionProporcional"] }
  , { unidadId := "art-50"
    , categoria := .no_operativa
    , resumen := "Mandato programático de promoción y erradicación de violencia en grupos en situación de vulnerabilidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51"
    , categoria := .no_operativa
    , resumen := "Mandato programático de campañas de prevención, capacitación y sensibilización."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52"
    , categoria := .definicion
    , resumen := "Categorización de infracciones de servidores públicos en leves y graves bajo LOSEP por autoridad nominadora."
    , funcionesAsociadas := ["GravedadFaltaLOSEPArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Tipificación de faltas leves sancionables conforme a la LOSEP."
    , funcionesAsociadas := ["clasificarFaltaLOSEPArt53_54"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Tipificación de faltas graves sancionables conforme a la LOSEP."
    , funcionesAsociadas := ["clasificarFaltaLOSEPArt53_54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Integración de infracciones sanitarias con la Ley Orgánica de Salud."
    , funcionesAsociadas := ["ConductaInfraccionSalud", "multaSBUInfraccionSaludArt56_59"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Multa de 1 SBU al servidor de salud por omitir información, privar asesoría, falsear datos o no registrar."
    , funcionesAsociadas := ["multaLeveSaludSBUArt56", "multaSBUInfraccionSaludArt56_59"] }
  , { unidadId := "art-57"
    , categoria := .regla_derrotable
    , resumen := "Multa de hasta 4 SBU al personal de salud por dilación premeditada, requisitos extra o daño por negligencia, excluyendo dilación ajena."
    , funcionesAsociadas := ["topeMultaMediaSaludSBUArt57", "multaSBUInfraccionSaludArt56_59"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Multa de hasta 10 SBU al personal de salud por 8 infracciones graves (emergencia, notificación, no derivación, métodos descartados)."
    , funcionesAsociadas := ["topeMultaGraveSaludSBUArt58", "multaSBUInfraccionSaludArt56_59"] }
  , { unidadId := "art-59"
    , categoria := .regla_derrotable
    , resumen := "Multa de hasta 10 SBU a directivos de establecimientos de salud, excluyendo dilaciones propias de trámites administrativos."
    , funcionesAsociadas := ["topeMultaDirectivoSaludSBUArt59", "multaSBUInfraccionSaludArt56_59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Remisión procesal a la LOS y prohibición de condicionar el acceso a IVE a la resolución del procedimiento administrativo."
    , funcionesAsociadas := ["accesoIndependienteDeProcedimientoArt60"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Aplicación subsidiaria de la Ley Orgánica de Salud en lo no previsto."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Garantía de presupuesto suficiente y erogación oportuna por Economía/Finanzas y Planificación."
    , funcionesAsociadas := ["garantiaPresupuestariaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para expedición del reglamento presidencial conforme Sentencia 34-19-IN/21."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para adecuación de normativa interna en sectores público y privado."
    , funcionesAsociadas := ["plazoAdecuacionDT2", "adecuacionInternaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para actualizar normativa y Guía de Práctica Clínica con gratuidad de medicamentos públicos."
    , funcionesAsociadas := ["plazoActualizacionGuiaDT3", "actualizacionGuiaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para expedir acuerdos, resoluciones y normas técnicas."
    , funcionesAsociadas := ["plazoNormasTecnicasDT4", "normasTecnicasEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para diseñar y máximo 6 meses para implementar la política de protección reforzada."
    , funcionesAsociadas := ["plazoDesarrolloPoliticaDT5", "plazoImplementacionPoliticaDT5", "politicaReforzadaDesarrolladaEnPlazoDT5", "politicaReforzadaImplementadaEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para elaborar el formulario único MSP–Fiscalía de notificación del delito."
    , funcionesAsociadas := ["plazoFormularioNotificacionDT6", "formularioNotificacionEnPlazoDT6"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Incorpora numerales 36 y 37 al Art. 6 de la Ley Orgánica de Salud sobre planes y gratuidad IVE."
    , funcionesAsociadas := ["CuerpoReformadoIVE", "reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Incorpora literal al Art. 7 de la Ley Orgánica de Salud garantizando proceso seguro y digno de IVE."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Sustituye literal h) del Art. 7 de la LOS sobre consentimiento informado autónomo para IVE."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 22 de la LOS imponiendo atención prioritaria y sangre segura sin exigencia económica ni trámite previo."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Actualiza remisión en Art. 29 de la LOS al Art. 150 del Código Orgánico Integral Penal."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Incorpora deber de información completa sobre IVE en el Art. 32 de la Ley Orgánica de Salud."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Incorpora numerales 11 y 12 al Art. 27 del CONA sobre acceso universal e información en salud sexual."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Incorpora numeral 14 al Art. 30 del CONA garantizando acceso según interés superior y autonomía progresiva."
    , funcionesAsociadas := ["reformaEnCuerpoIVE"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_discapacidad_mental_exenta_tope_12_semanas_art18 :
    ∀ (s : SolicitanteIVE),
      s.tieneDiscapacidadMental = true →
      dentroPlazoGestacionalArt18 s true = true := by
  intro s hDisc
  unfold dentroPlazoGestacionalArt18
  simp [hDisc]

theorem thm_discapacidad_mental_exenta_denuncia_art19 :
    ∀ (b : Bool),
      cumpleRequisitoAdmisibilidadArt19 true (.denunciaPenal b) = true := by
  intro b
  rfl

theorem thm_peligro_vida_anula_objecion_art44 :
    ∀ (ctx : ContextoObjecionArt44),
      ctx.peligroVidaOSaludInmediato = true →
      objecionProcedenteArt44 ctx = false := by
  intro ctx hPeligro
  unfold objecionProcedenteArt44
  simp [hPeligro]

theorem thm_hospital_estatal_no_objecion_institucional_art25_44 :
    ∀ (ctx : ContextoObjecionArt44),
      ctx.esHospitalEstatal = true →
      ctx.modalidad = .institucional →
      objecionProcedenteArt44 ctx = false ∧
      procedeObjecionInstitucionalArt25 .publicoSNS = false := by
  intro ctx hEst hMod
  constructor
  · unfold objecionProcedenteArt44
    have hEq : (ctx.modalidad == .institucional) = true := by rw [hMod]; rfl
    by_cases h1 : ctx.peligroVidaOSaludInmediato = true
    · simp [h1]
    · by_cases h2 : ctx.esAsesoriaOPostAtencion = true
      · simp [h1, h2]
      · simp [h1, h2, hEst, hEq]
  · rfl

theorem thm_asesoria_y_post_atencion_no_objetables_art44 :
    ∀ (ctx : ContextoObjecionArt44),
      ctx.esAsesoriaOPostAtencion = true →
      objecionProcedenteArt44 ctx = false := by
  intro ctx hAses
  unfold objecionProcedenteArt44
  by_cases h1 : ctx.peligroVidaOSaludInmediato = true
  · simp [h1]
  · simp [h1, hAses]

theorem thm_representante_agresor_no_habilita_declaracion_art19 :
    ∀ (porRep : Bool),
      cumpleRequisitoAdmisibilidadArt19 false (.declaracionJuramentada false porRep true) = false := by
  intro porRep
  cases porRep <;> rfl

theorem thm_multa_salud_acotada_art56_59 :
    ∀ (c : ConductaInfraccionSalud) (m : SBU),
      (multaSBUInfraccionSaludArt56_59 c m).cantidad ≤ 10 := by
  intro c m
  cases c with
  | obstaculizarConDilacionExcedePlazo b =>
      cases b <;> unfold multaSBUInfraccionSaludArt56_59 topeMultaMediaSaludSBUArt57 <;> simp <;> omega
  | obstruccionPremeditadaDirectivo b =>
      cases b <;> unfold multaSBUInfraccionSaludArt56_59 topeMultaDirectivoSaludSBUArt59 <;> simp <;> omega
  | _ =>
      unfold multaSBUInfraccionSaludArt56_59 multaLeveSaludSBUArt56 topeMultaMediaSaludSBUArt57 topeMultaGraveSaludSBUArt58
      simp <;> omega

theorem thm_habilitacion_ive_exige_consentimiento_valido :
    ∀ (s : SolicitanteIVE) (v : Bool) (req : RequisitoAdmisibilidadArt19)
      (cons : ConsentimientoInformadoArt20) (costo : CentavosUSD) (ex : Bool),
      habilitadoParaIVE s v req cons costo ex = true →
      esConsentimientoValidoArt20 cons = true ∧ costo.valor = 0 := by
  intro s v req cons costo ex h
  unfold habilitadoParaIVE formularioConsentimientoCompletoArt21 at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.2.1.1.1, h.1.2.2⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 8, 17
    aplicaLeyTerritorialIVE ⟨true, true, true, false, false, 10⟩ = true ∧
    requiereProteccionReforzadaArt4 .ninaOAdolescente = true ∧
    requiereProteccionReforzadaArt4 .ningunaAdicional = false ∧
    costoServicioPublicoArt5 true .publicoSNS = true ∧
    procedeRepeticionAgresorArt5 true = true ∧
    tarifaPrivadaValidaArt27 true true = true ∧
    esPenalizableAbortoPorViolacionArt8 ⟨true, true, true, false, false, 10⟩ = false ∧
    interpretacionFavorableAdmisibleArt17 false = true ∧
    -- Art. 9, 10, 11, 12, 13, 14, 15, 16
    garantiaAccesoSinObstruccionArt9 true false = true ∧
    atencionIntegralCompletaArt10 true true true true true true true true = true ∧
    servicioCumpleEstandaresArt11 true true true true = true ∧
    puedeDenunciarOAccederSinRepresentanteAgresorArt12 true true = false ∧
    autorizacionSustitutivaValidaArt22 true true true true = true ∧
    accesoConSistemaApoyoDiscapacidadArt13 true true true = true ∧
    garantiaInterculturalArt14 true true = true ∧
    derivacionPrivadaLibertadArt15 true true = true ∧
    prohibidoCondicionarPorEstatusMigratorioArt16 true false = true ∧
    -- Art. 18 (frontera exacta 11/12/13 semanas)
    dentroPlazoGestacionalArt18 ⟨true, true, true, false, false, 11⟩ true = true ∧
    dentroPlazoGestacionalArt18 ⟨true, true, true, false, false, 12⟩ true = true ∧
    dentroPlazoGestacionalArt18 ⟨true, true, true, false, false, 13⟩ true = false ∧
    dentroPlazoGestacionalArt18 ⟨true, true, true, false, true, 20⟩ true = true ∧
    -- Art. 19, 20, 21, 23
    habilitadoParaIVE ⟨true, true, true, false, false, 12⟩ true (.denunciaPenal true)
      ⟨true, true, true, true, true, true⟩ ⟨0⟩ true = true ∧
    puedeEjecutarProcedimientoArt23 .parteraAncestralCapacitada true = true ∧
    puedeEjecutarProcedimientoArt23 .personalApoyoOAdministrativo true = false := by
  decide

example :
    -- Art. 24 y Art. 31 (fronteras exactas 23/24/25 horas)
    notificacionFiscaliaEnPlazoArt24 ⟨23⟩ = true ∧
    notificacionFiscaliaEnPlazoArt24 ⟨24⟩ = true ∧
    notificacionFiscaliaEnPlazoArt24 ⟨25⟩ = false ∧
    contenidoNotificacionFiscaliaArt43 true true true = true ∧
    deberDerivacionObjetorArt24 true true true = true ∧
    derivacionFiscaliaEnPlazoArt31 ⟨23⟩ = true ∧
    derivacionFiscaliaEnPlazoArt31 ⟨24⟩ = true ∧
    derivacionFiscaliaEnPlazoArt31 ⟨25⟩ = false ∧
    -- Art. 25, 28, 29, 30, 32–37, 40, 42, 44–48
    rectoriaAutoridadSanitariaArt28 true = true ∧
    aplicaSectorPrivadoArt29_30 true false = true ∧
    patrocinioDefensoriaPublicaArt32 true false false = true ∧
    actuacionJuntaCantonalNNAArt33 true true = true ∧
    actuacionAutoridadSNIPEVMArt34 true true true = true ∧
    competenciaDefensoriaPuebloArt35 true true = true ∧
    atencionMIESArt36 true true = true ∧
    protocoloEducacionArt37 true true = true ∧
    informacionCumpleCriteriosArt40 true true true true = true ∧
    acompanamientoPostArt42 true true true = true ∧
    objecionProcedenteArt44 ⟨true, true, false, false, false, false, .institucional, true⟩ = true ∧
    objecionProcedenteArt44 ⟨true, true, false, false, false, true, .institucional, true⟩ = false ∧
    secretoProfesionalAplicaArt45 true false = true ∧
    procedeRecursoUrgenteArt46 true false = true ∧
    concurrenciaResponsabilidadesArt47 true true = true ∧
    alcanceReparacionArt48 true true = true ∧
    -- Art. 39 (119/120/121 horas)
    anticoncepcionEmergenciaEnPlazoArt39 ⟨119⟩ = true ∧
    anticoncepcionEmergenciaEnPlazoArt39 ⟨120⟩ = true ∧
    anticoncepcionEmergenciaEnPlazoArt39 ⟨121⟩ = false ∧
    -- Art. 41 (3/4/5 días; 23/24/25 horas)
    procedimientoEnPlazoArt41 ⟨3⟩ = true ∧
    procedimientoEnPlazoArt41 ⟨4⟩ = true ∧
    procedimientoEnPlazoArt41 ⟨5⟩ = false ∧
    referenciaEnPlazoArt41 false ⟨23⟩ ⟨0⟩ = true ∧
    referenciaEnPlazoArt41 false ⟨24⟩ ⟨0⟩ = true ∧
    referenciaEnPlazoArt41 false ⟨25⟩ ⟨0⟩ = false ∧
    -- Art. 49 (0/1/2 años)
    cumpleAtencionMinimaReparacionArt49 ⟨0⟩ = false ∧
    cumpleAtencionMinimaReparacionArt49 ⟨1⟩ = true ∧
    cumpleAtencionMinimaReparacionArt49 ⟨2⟩ = true := by
  decide

example :
    -- Art. 52–60 (SBU 1, 3/4/5, 9/10/11)
    clasificarFaltaLOSEPArt53_54 .omitirInformacionOpciones = .leve ∧
    clasificarFaltaLOSEPArt53_54 .inobservarAtencionEspecializada = .grave ∧
    multaSBUInfraccionSaludArt56_59 .noEntregarInfoOpciones ⟨5⟩ = ⟨1⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstaculizarConDilacionExcedePlazo false) ⟨3⟩ = ⟨3⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstaculizarConDilacionExcedePlazo false) ⟨4⟩ = ⟨4⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstaculizarConDilacionExcedePlazo false) ⟨5⟩ = ⟨4⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstaculizarConDilacionExcedePlazo true) ⟨4⟩ = ⟨0⟩ ∧
    multaSBUInfraccionSaludArt56_59 .negarAtencionEmergenciaOEnCurso ⟨9⟩ = ⟨9⟩ ∧
    multaSBUInfraccionSaludArt56_59 .negarAtencionEmergenciaOEnCurso ⟨10⟩ = ⟨10⟩ ∧
    multaSBUInfraccionSaludArt56_59 .negarAtencionEmergenciaOEnCurso ⟨11⟩ = ⟨10⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstruccionPremeditadaDirectivo false) ⟨9⟩ = ⟨9⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstruccionPremeditadaDirectivo false) ⟨10⟩ = ⟨10⟩ ∧
    multaSBUInfraccionSaludArt56_59 (.obstruccionPremeditadaDirectivo false) ⟨11⟩ = ⟨10⟩ ∧
    accesoIndependienteDeProcedimientoArt60 true true = true ∧
    -- Disposiciones Generales, Transitorias, Reformatorias, Final
    garantiaPresupuestariaDG2 true = true ∧
    reglamentoEnPlazoDT1 ⟨59⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨60⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨61⟩ = false ∧
    adecuacionInternaEnPlazoDT2 ⟨89⟩ = true ∧
    adecuacionInternaEnPlazoDT2 ⟨90⟩ = true ∧
    adecuacionInternaEnPlazoDT2 ⟨91⟩ = false ∧
    actualizacionGuiaEnPlazoDT3 ⟨89⟩ = true ∧
    actualizacionGuiaEnPlazoDT3 ⟨90⟩ = true ∧
    actualizacionGuiaEnPlazoDT3 ⟨91⟩ = false ∧
    normasTecnicasEnPlazoDT4 ⟨179⟩ = true ∧
    normasTecnicasEnPlazoDT4 ⟨180⟩ = true ∧
    normasTecnicasEnPlazoDT4 ⟨181⟩ = false ∧
    politicaReforzadaDesarrolladaEnPlazoDT5 ⟨89⟩ = true ∧
    politicaReforzadaDesarrolladaEnPlazoDT5 ⟨90⟩ = true ∧
    politicaReforzadaDesarrolladaEnPlazoDT5 ⟨91⟩ = false ∧
    politicaReforzadaImplementadaEnPlazoDT5 ⟨5⟩ = true ∧
    politicaReforzadaImplementadaEnPlazoDT5 ⟨6⟩ = true ∧
    politicaReforzadaImplementadaEnPlazoDT5 ⟨7⟩ = false ∧
    formularioNotificacionEnPlazoDT6 ⟨59⟩ = true ∧
    formularioNotificacionEnPlazoDT6 ⟨60⟩ = true ∧
    formularioNotificacionEnPlazoDT6 ⟨61⟩ = false ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 6) = true ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 7) = true ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 22) = true ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 29) = true ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 32) = true ∧
    reformaEnCuerpoIVE (.leyOrganicaSalud 5) = false ∧
    reformaEnCuerpoIVE (.codigoOrganicoNinezAdolescencia 27) = true ∧
    reformaEnCuerpoIVE (.codigoOrganicoNinezAdolescencia 30) = true ∧
    reformaEnCuerpoIVE (.codigoOrganicoNinezAdolescencia 28) = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_InterrupcionVoluntariaDelEmbarazoP
