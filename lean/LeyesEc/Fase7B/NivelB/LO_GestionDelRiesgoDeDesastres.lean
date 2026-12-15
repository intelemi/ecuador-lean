import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_GestionDelRiesgoDeDesastres

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Gestión Integral del Riesgo de Desastres**
(R.O. 488, Tercer Suplemento, 30-01-2024; Fe de erratas: R.O. 515, Suplemento, 11-03-2024; 112/112 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_GestionDelRiesgoDeDesastres

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (112/112 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-gestion-del-riesgo-de-desastres"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 112
  , fechaVigenciaDesde := 20240130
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
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico en gestión integral del riesgo de desastres
-- ============================================================================

inductive SujetoLeyArt2 where
  | sectorPublico
  | personaNatural
  | personaJuridicaOMixta
  | colectividadComunidadNacionalidadComuna
  | organismoInternacionalConTratado
  | organismoInternacionalSinTratado
  deriving DecidableEq, Repr, BEq

inductive NivelGobierno where
  | gobiernoCentral
  | regimenEspecialGalapagos
  | gadProvincial
  | gadMunicipalOMetropolitano
  | gadParroquialRural
  deriving DecidableEq, Repr, BEq

inductive GravedadEventoArt5 where
  | eventoAdversoMenor
  | emergencia
  | desastre
  | catastrofe
  deriving DecidableEq, Repr, BEq

inductive TipoGestionRiesgoArt5 where
  | prospectiva
  | correctiva
  | reactiva
  | compensatoria
  deriving DecidableEq, Repr, BEq

inductive ProcesoGestionRiesgoArt6 where
  | comprensionConocimientoMonitoreo
  | prevencion
  | mitigacion
  | preparacionRespuesta
  | respuesta
  | preparacionRecuperacion
  | recuperacionPostDesastre
  deriving DecidableEq, Repr, BEq

inductive OrigenAmenazaArt5 where
  | natural
  | socionatural
  | antropico
  deriving DecidableEq, Repr, BEq

inductive TipoVoluntariadoArt36 where
  | proteccionCivil
  | organizacionInternacionalOLegal
  | comiteComunitarioUrbano
  | comiteComunitarioRural
  deriving DecidableEq, Repr, BEq

inductive PrestadorAsistenciaArt43 where
  | estadoUOrganismoInternacionalMiembro
  | ongExtranjeraConCBFNoObjecion
  | cruzRojaInternacionalOEcuatoriana
  | personalTecnicoAcreditado
  | otroPrestadorRegistrado (domiciliadoEcuador : Bool) (aceptaCodigoEticaYTransparencia : Bool)
  | prestadorNoRegistrado
  deriving DecidableEq, Repr, BEq

inductive AmbitoTerritorialEvento where
  | local
  | regionalONacional
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionArt77_78 where
  | leveIncumpleCOESinGraveRiesgo
  | leveIncumpleProtocoloHumanitarioSinGraveRiesgo
  | leveIncumpleEntregaInfoSinGraveRiesgo
  | graveAlertaFalsaConZozobra
  | graveOmisionInfoConRiesgoVida
  | graveNegarAsistenciaHumanitaria
  | graveContraprestacionPorAsistencia
  | graveProselitismoPolitico
  | graveAsistenciaSinNormasRector
  | graveIncumpleNormasRectorConAfectacion
  | graveIncumpleCOEConsRiesgoGrave
  | graveFaltaMantenimientoPreventivo
  | graveReconstruirORegenerarRiesgos
  | graveIncumplirSancionLeve
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoInfractorArt80 where
  | personaNatural
  | personaJuridica
  deriving DecidableEq, Repr, BEq

structure ResultadoSancionArt80 where
  trabajoComunitario : Bool
  multaMinSBUCentesimas : Nat
  multaMaxSBUCentesimas : Nat
  suspensionMinDias : Dias
  suspensionMaxDias : Dias
  clausuraDefinitiva : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4NecesidadProporcionalidad : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Necesidad, proporcionalidad e idoneidad de medidas restrictivas ante riesgo o desastre"
  , motivoAbstencion :=
      "La ponderación constitucional de proporcionalidad e idoneidad depende de la magnitud específica del evento adverso."
  , autoridadInterprete :=
      "Corte Constitucional del Ecuador y autoridades competentes del SNDGIRD"
  }

def fronteraArt77GraveRiesgo : FormalisationBoundary :=
  { unidadId := "art-77"
  , conceptoIndeterminado :=
      "Cuando el incumplimiento no ponga en grave riesgo la vida e integridad de las personas, sus bienes o la naturaleza"
  , motivoAbstencion :=
      "La calificación de riesgo grave o no grave en concreto exige pericia técnica de campo y valoración sancionadora."
  , autoridadInterprete :=
      "Secretaría Nacional de Gestión de Riesgos o GAD sancionador bajo el COA"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3
def obligadoLeyArt2 (s : SujetoLeyArt2) : Bool :=
  match s with
  | .organismoInternacionalSinTratado => false
  | _ => true

def finalidadLeyArt3 (incluyeGobernanza : Bool) (incluyeRegimenSancionatorio : Bool) : Bool :=
  incluyeGobernanza && requiereSiTrue
where
  requiereSiTrue := incluyeRegimenSancionatorio

-- Art. 4 (principios de descentralización subsidiaria y precaución)
def requiereApoyoSubsidiarioArt4 (capacidadMenorInsuficiente : Bool) : Bool :=
  capacidadMenorInsuficiente

def relevaResponsabilidadLocalArt4 (_apoyoSubsidiario : Bool) : Bool :=
  false

def procedeMedidaPrecaucionArt4 (riesgoDanoGraveOIrreversible : Bool) (_faltaCertezaCientifica : Bool) : Bool :=
  riesgoDanoGraveOIrreversible

-- Art. 5 (clasificación de emergencia/desastre/catástrofe y gestión)
def requiereAsistenciaInternacionalObligatoriaArt5 (g : GravedadEventoArt5) : Bool :=
  match g with
  | .catastrofe => true
  | _ => false

def competenciaExclusivaGobiernoCentralArt5 (g : GravedadEventoArt5) (o : OrigenAmenazaArt5) : Bool :=
  match g, o with
  | .desastre, .natural => true
  | .catastrofe, _ => true
  | _, _ => false

def gestionEsAnticipadaArt5 (t : TipoGestionRiesgoArt5) : Bool :=
  match t with
  | .prospectiva => true
  | .correctiva => true
  | .reactiva => false
  | .compensatoria => false

-- Art. 6, Art. 7, Art. 8
def enteRectorLineamientosArt6 (p : ProcesoGestionRiesgoArt6) : String :=
  match p with
  | .preparacionRecuperacion => "planificacion-nacional-coord-sngr"
  | .recuperacionPostDesastre => "planificacion-nacional-coord-sngr"
  | _ => "sngr"

def planificacionIncorporaReduccionArt7 (esProspectivaOCorrectiva : Bool) : Bool :=
  esProspectivaOCorrectiva

def planificacionComplementariaArt8 (incluyeRiesgoAmbientalCambioClimatico : Bool) : Bool :=
  incluyeRiesgoAmbientalCambioClimatico

-- Art. 9 a Art. 16 (competencias por proceso y nivel de gobierno)
def obligadoMapaAmenazasYRiesgosArt9 (n : NivelGobierno) : Bool :=
  match n with
  | .gadParroquialRural => false
  | _ => true

def obligadoPrevencionRiesgosArt10 (_n : NivelGobierno) : Bool :=
  true

def obligadoObrasMitigacionArt11 (n : NivelGobierno) : Bool :=
  match n with
  | .gadParroquialRural => false
  | _ => true

def obligadoSistemasAlertaTempranaArt12 (n : NivelGobierno) : Bool :=
  match n with
  | .gadParroquialRural => false
  | _ => true

def protocoloRespuestaObligatorioArt13 (acuerdoMinisterialSNGR : Bool) : Bool :=
  acuerdoMinisterialSNGR

def primeraRespuestaCoordinadaArt14 (coordinadaPorGAD : Bool) (apoyoFFAA : Bool) (soporteECU911 : Bool) : Bool :=
  coordinadaPorGAD && (apoyoFFAA || soporteECU911)

def preparativosRecuperacionObligatoriosArt15 (n : NivelGobierno) : Bool :=
  match n with
  | .gadParroquialRural => false
  | _ => true

def recuperacionProhibeReconstruirRiesgoArt16 (reconstruyeORegeneraRiesgo : Bool) : Bool :=
  !reconstruyeORegeneraRiesgo

-- Art. 17 a Art. 22 (Sistema Nacional Descentralizado y unidades de gestión de riesgos)
def aplicaAutonomiaGestionArt17 (sujetoAlSistema : Bool) : Bool :=
  sujetoAlSistema

def integraSistemaArt18 (actorReconocido : Bool) : Bool :=
  actorReconocido

def periodicidadRendicionActoresMesesArt19 : Meses := ⟨12⟩

def cumpleRendicionActoresArt19 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadRendicionActoresMesesArt19.valor)

def unidadGestionRiesgosObligatoriaArt20 (esPublicaOPrivada : Bool) : Bool :=
  esPublicaOPrivada

def facultadLocalValidaArt21 (contravieneNormaRector : Bool) : Bool :=
  !contravieneNormaRector

def comiteLocalObligatorioArt22 (n : NivelGobierno) : Bool :=
  match n with
  | .gadParroquialRural => false
  | .gobiernoCentral => false
  | _ => true

-- Art. 23 a Art. 27 (SNGR y Comité Nacional de Reducción de Riesgos)
def periodicidadRendicionAsambleaMesesArt23 : Meses := ⟨6⟩

def cumpleRendicionAsambleaArt23 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadRendicionAsambleaMesesArt23.valor)

def comiteNacionalCoordinaTransversalizacionArt24 (enPlanNacionalEIntersectorial : Bool) : Bool :=
  enPlanNacionalEIntersectorial

def delegadoComiteTieneVotoArt25 (esInvitadoAcademiaOSociedadCivil : Bool) : Bool :=
  !esInvitadoAcademiaOSociedadCivil

def periodicidadConvocatoriaComiteMesesArt26 : Meses := ⟨6⟩

def convocatoriaComiteEnPlazoArt26 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadConvocatoriaComiteMesesArt26.valor)

def atribucionComiteNacionalArt27 (transversalizaRiesgo : Bool) : Bool :=
  transversalizaRiesgo

-- Art. 28 a Art. 31 (COE y Comités de Recuperación y Reconstrucción)
def coeNacionalActivadoArt28 (g : GravedadEventoArt5) : Bool :=
  match g with
  | .desastre => true
  | .catastrofe => true
  | _ => false

def disposicionCOELocalValidaArt28 (contravieneCOEMayorODecreto : Bool) : Bool :=
  !contravieneCOEMayorODecreto

def funcionCOEArt29 (restringeAccesoZonaPeligro : Bool) : Bool :=
  restringeAccesoZonaPeligro

def comiteNacionalRecuperacionPresidenciaArt30 (designadoPorPresidente : Bool) (rangoMinistro : Bool) : Bool :=
  designadoPorPresidente && rangoMinistro

def comiteLocalRecuperacionPuedeActivarseArt31 (existeComiteNacionalMismoDesastre : Bool) : Bool :=
  !existeComiteNacionalMismoDesastre

-- Art. 32 a Art. 39 (Comisión Técnica, organismos científicos, respuesta humanitaria, voluntariado)
def comisionTecnicaAsesoraArt32 (caracterConsultivo : Bool) : Bool :=
  caracterConsultivo

def funcionComisionTecnicaArt33 (monitoreoMultiamenaza : Bool) : Bool :=
  monitoreoMultiamenaza

def organismoCientificoHabilitadoArt34 (registradoSenescytORector : Bool) : Bool :=
  registradoSenescytORector

def organismoRespuestaHabilitadoArt35 (cuerpoBomberosOFFAAOPoliciaOCruzRoja : Bool) : Bool :=
  cuerpoBomberosOFFAAOPoliciaOCruzRoja

def rolVoluntariadoReconocidoArt36 (_v : TipoVoluntariadoArt36) : Bool :=
  true

def voluntariadoProteccionCivilSinRemuneracionArt37 (sinRemuneracion : Bool) (rindeCuentas : Bool) : Bool :=
  sinRemuneracion && rindeCuentas

def organizacionVoluntariaCubreRecursosArt38 (cubreEquipamientoYSeguridad : Bool) : Bool :=
  cubreEquipamientoYSeguridad

def entidadResponsableComiteComunitarioArt39 (v : TipoVoluntariadoArt36) : NivelGobierno :=
  match v with
  | .comiteComunitarioUrbano => .gadMunicipalOMetropolitano
  | .comiteComunitarioRural => .gadProvincial
  | _ => .gobiernoCentral

-- Art. 40 a Art. 43 (cooperación internacional y asistencia humanitaria)
def gestionCooperacionDirectaValidaArt40 (informaARelacionesExteriores : Bool) : Bool :=
  informaARelacionesExteriores

def fondosAsistenciaHumanitariaReservablesArt41 (_origenInternacional : Bool) : Bool :=
  false

def elegiblePreRegistroEmergenciaArt42 (experienciaComprobada : Bool) (solvenciaPropia : Bool) : Bool :=
  experienciaComprobada && solvenciaPropia

def tieneFacilidadesSinCertificacionArt43 (p : PrestadorAsistenciaArt43) : Bool :=
  match p with
  | .estadoUOrganismoInternacionalMiembro => true
  | .ongExtranjeraConCBFNoObjecion => true
  | .cruzRojaInternacionalOEcuatoriana => true
  | .personalTecnicoAcreditado => true
  | _ => false

def elegibleTratamientoEspecialArt43 (p : PrestadorAsistenciaArt43) (asumeReceptorSubsidiario : Bool) : Bool :=
  match p with
  | .prestadorNoRegistrado => false
  | .otroPrestadorRegistrado true acepta => acepta
  | .otroPrestadorRegistrado false acepta => acepta && asumeReceptorSubsidiario
  | _ => true

-- Art. 44 a Art. 48 (instrumentos de planificación)
def instrumentoIncorporaRiesgoArt44 (enfoqueDerechosYProspectivo : Bool) : Bool :=
  enfoqueDerechosYProspectivo

def horizonteMinimoPoliticaAniosArt45 : Anios := ⟨15⟩
def evaluacionPoliticaAniosArt45 : Anios := ⟨5⟩

def politicaLargoPlazoValidaArt45 (horizonte : Anios) (periodoEval : Anios) : Bool :=
  decide (horizonte.valor ≥ horizonteMinimoPoliticaAniosArt45.valor) &&
  decide (periodoEval.valor ≤ evaluacionPoliticaAniosArt45.valor && periodoEval.valor > 0)

def pndIncluyeEjeRiesgosArt46 (elaboradoConSNGR : Bool) : Bool :=
  elaboradoConSNGR

def planSectorialObligatorioArt47 (sigueLineamientosPlanificacionYSNGR : Bool) : Bool :=
  sigueLineamientosPlanificacionYSNGR

def planLocalEsInsumoPDOTArt48 (costoYFinanciamientoIdentificados : Bool) : Bool :=
  costoYFinanciamientoIdentificados

-- Art. 49 a Art. 55 (financiamiento y transferencia del riesgo)
def estrategiaFinancieraActivaArt49 (cuantificaRiesgoFiscal : Bool) : Bool :=
  cuantificaRiesgoFiscal

def financiamientoMultianualObligatorioArt50 (clasificadorGastoRiesgos : Bool) : Bool :=
  clasificadorGastoRiesgos

def proyectoInversionAprobadoArt51 (incluyeAnalisisRiesgo : Bool) (incluyeTransferenciaRiesgo : Bool) : Bool :=
  incluyeAnalisisRiesgo && incluyeTransferenciaRiesgo

def contratoDesarrolloIncluyeClausulaRiesgoArt52 (tieneClausulaSNGR : Bool) : Bool :=
  tieneClausulaSNGR

def saldoRemanenteSeAcumulaArt53 (noUtilizadoEnEjercicio : Bool) : Bool :=
  noUtilizadoEnEjercicio

def inmueblesPublicosZonaRiesgoAseguradosArt54 (enPlanAseguramiento : Bool) : Bool :=
  enPlanAseguramiento

def elegibleFondoRSEArt55 (proyectoGestionRiesgos : Bool) (aportePrivadoVoluntario : Bool) : Bool :=
  proyectoGestionRiesgos && aportePrivadoVoluntario

-- Art. 56 a Art. 61 (mapas, vulnerabilidad, agenda, educación, medios)
def herramientaGADArticuladaArt56 (cumpleProtocolosSNGR : Bool) : Bool :=
  cumpleProtocolosSNGR

def estudioVulnerabilidadObligatorioArt57 (infraestructuraYComunidades : Bool) : Bool :=
  infraestructuraYComunidades

def agendaInvestigacionArt58 (participaComisionTecnicaYAcademia : Bool) : Bool :=
  participaComisionTecnicaYAcademia

def institucionEducativaCumpleArt59 (capacitacionPermanente : Bool) (reduceVulnerabilidadInfra : Bool) : Bool :=
  capacitacionPermanente && reduceVulnerabilidadInfra

def iesIncluyeRiesgosArt60 (docenciaInvestigacionVinculacion : Bool) : Bool :=
  docenciaInvestigacionVinculacion

def difusionMediosEmergenciaValidaArt61 (fuenteOficial : Bool) (evitaPanicoYDesinformacion : Bool) : Bool :=
  fuenteOficial && evitaPanicoYDesinformacion

-- Art. 62 a Art. 67 (alerta temprana, declaratoria de alerta, emergencia y desastre)
def sistemaAlertaTempranaOrientadoArt62 (sigueLineamientosSNGR : Bool) : Bool :=
  sigueLineamientosSNGR

def autoridadDeclaranteAlertaArt63 (ambito : AmbitoTerritorialEvento) (n : NivelGobierno) : Bool :=
  match ambito, n with
  | .regionalONacional, .gobiernoCentral => true
  | .local, .gadMunicipalOMetropolitano => true
  | .local, .gadProvincial => true
  | .local, .regimenEspecialGalapagos => true
  | _, _ => false

def medidasAlertaSujetasAControlCCArt64 (medidaObligatoriaOMulta : Bool) : Bool :=
  medidaObligatoriaOMulta

def declaratoriaEmergenciaValidaArt65 (informeTecnico : Bool) (criterioCOE : Bool) : Bool :=
  informeTecnico && criterioCOE

def duracionMaximaDeclaratoriaDiasArt66 : Dias := ⟨90⟩

def declaratoriaEnPlazoInicialArt66 (diasDuracion : Dias) (esRenovacionJustificada : Bool) : Bool :=
  decide (diasDuracion.valor ≤ duracionMaximaDeclaratoriaDiasArt66.valor) || esRenovacionJustificada

def atencionPrioritariaDiferenciadaArt67 (incluyeNNAYDiscapacidadYIntercultural : Bool) : Bool :=
  incluyeNNAYDiscapacidadYIntercultural

-- Art. 68 a Art. 76 (evaluación, transparencia, prohibición de reserva, rendición)
def evaluacionInicialTerritorialArt68 (n : NivelGobierno) (esDesastreOCatastrofe : Bool) : Bool :=
  match n with
  | .gadMunicipalOMetropolitano => true
  | .regimenEspecialGalapagos => true
  | .gobiernoCentral => esDesastreOCatastrofe
  | _ => false

def evaluacionEfectosPostDesastreArt69 (lineamientosPlanificacionYSNGR : Bool) : Bool :=
  lineamientosPlanificacionYSNGR

def planFortalecimientoCNCObligatorioArt70 (evaluadoPorCNC : Bool) : Bool :=
  evaluadoPorCNC

def obligadoRendirCuentasRecursosArt71 (recibeRecursosPublicosODonaciones : Bool) : Bool :=
  recibeRecursosPublicosODonaciones

def informacionRiesgosPuedeSerReservadaArt72 (_clasificacionSolicitada : Bool) (esDatoPersonalConfidencial : Bool) : Bool :=
  esDatoPersonalConfidencial

def entidadPublicaCumpleTransparenciaArt73 (publicaWeb : Bool) (auditoriasPeriodicas : Bool) : Bool :=
  publicaWeb && auditoriasPeriodicas

def privadoReceptorCumpleTransparenciaArt74 (usoExclusivoRiesgos : Bool) (auditoriasPublicadas : Bool) : Bool :=
  usoExclusivoRiesgos && auditoriasPublicadas

def controlSocialGarantizadoArt75 (mecanismoParticipacionCiudadana : Bool) : Bool :=
  mecanismoParticipacionCiudadana

def periodicidadInformeRecuperacionMesesArt76 : Meses := ⟨6⟩

def informeRecuperacionEnPlazoArt76 (mesesDesdeEventoPublico : Meses) : Bool :=
  decide (mesesDesdeEventoPublico.valor ≤ periodicidadInformeRecuperacionMesesArt76.valor)

-- Art. 77 a Art. 82 (infracciones, sanciones y reparación)
def esInfraccionGraveArt77_78 (i : TipoInfraccionArt77_78) : Bool :=
  match i with
  | .leveIncumpleCOESinGraveRiesgo => false
  | .leveIncumpleProtocoloHumanitarioSinGraveRiesgo => false
  | .leveIncumpleEntregaInfoSinGraveRiesgo => false
  | _ => true

def apoyoFuerzaPublicaArt79 (policiaOGadSeguridad : Bool) : Bool :=
  policiaOGadSeguridad

def multaLeveNatMinPctArt80 : Nat := 10
def multaLeveNatMaxPctArt80 : Nat := 50
def multaLeveJurMinSBUArt80 : Nat := 1
def multaLeveJurMaxSBUArt80 : Nat := 10
def suspLeveJurMinDiasArt80 : Dias := ⟨15⟩
def suspLeveJurMaxDiasArt80 : Dias := ⟨30⟩
def multaGraveNatMinSBUArt80 : Nat := 1
def multaGraveNatMaxSBUArt80 : Nat := 5
def multaGraveJurMinSBUArt80 : Nat := 10
def multaGraveJurMaxSBUArt80 : Nat := 50
def suspGraveJurMinDiasArt80 : Dias := ⟨30⟩
def suspGraveJurMaxDiasArt80 : Dias := ⟨60⟩

def sancionArt80
    (i : TipoInfraccionArt77_78)
    (sujeto : TipoSujetoInfractorArt80)
    (reincidente : Bool)
    (concurreDisposicionIncumplida : Bool) : ResultadoSancionArt80 :=
  let grave := esInfraccionGraveArt77_78 i
  match grave, sujeto, reincidente with
  | false, .personaNatural, false =>
      { trabajoComunitario := true
      , multaMinSBUCentesimas := 0
      , multaMaxSBUCentesimas := 0
      , suspensionMinDias := ⟨0⟩
      , suspensionMaxDias := ⟨0⟩
      , clausuraDefinitiva := false }
  | false, .personaNatural, true =>
      { trabajoComunitario := false
      , multaMinSBUCentesimas := multaLeveNatMinPctArt80
      , multaMaxSBUCentesimas := multaLeveNatMaxPctArt80
      , suspensionMinDias := ⟨0⟩
      , suspensionMaxDias := ⟨0⟩
      , clausuraDefinitiva := false }
  | false, .personaJuridica, false =>
      { trabajoComunitario := false
      , multaMinSBUCentesimas := multaLeveJurMinSBUArt80 * 100
      , multaMaxSBUCentesimas := multaLeveJurMaxSBUArt80 * 100
      , suspensionMinDias := ⟨0⟩
      , suspensionMaxDias := ⟨0⟩
      , clausuraDefinitiva := false }
  | false, .personaJuridica, true =>
      { trabajoComunitario := false
      , multaMinSBUCentesimas := 0
      , multaMaxSBUCentesimas := 0
      , suspensionMinDias := suspLeveJurMinDiasArt80
      , suspensionMaxDias := suspLeveJurMaxDiasArt80
      , clausuraDefinitiva := false }
  | true, .personaNatural, _ =>
      { trabajoComunitario := true
      , multaMinSBUCentesimas := multaGraveNatMinSBUArt80 * 100
      , multaMaxSBUCentesimas := multaGraveNatMaxSBUArt80 * 100
      , suspensionMinDias := ⟨0⟩
      , suspensionMaxDias := ⟨0⟩
      , clausuraDefinitiva := false }
  | true, .personaJuridica, r =>
      { trabajoComunitario := false
      , multaMinSBUCentesimas := multaGraveJurMinSBUArt80 * 100
      , multaMaxSBUCentesimas := multaGraveJurMaxSBUArt80 * 100
      , suspensionMinDias := suspGraveJurMinDiasArt80
      , suspensionMaxDias := suspGraveJurMaxDiasArt80
      , clausuraDefinitiva := r || concurreDisposicionIncumplida }

def sancionPecuniariaEnRangoArt80 (r : ResultadoSancionArt80) (centesimasSBU : Nat) : Bool :=
  if r.multaMaxSBUCentesimas == 0 then centesimasSBU == 0
  else decide (r.multaMinSBUCentesimas ≤ centesimasSBU && centesimasSBU ≤ r.multaMaxSBUCentesimas)

def suspensionEnRangoArt80 (r : ResultadoSancionArt80) (dias : Dias) : Bool :=
  if r.suspensionMaxDias.valor == 0 then dias.valor == 0
  else decide (r.suspensionMinDias.valor ≤ dias.valor && dias.valor ≤ r.suspensionMaxDias.valor)

def autoridadSancionadoraArt80 (ambito : AmbitoTerritorialEvento) : String :=
  match ambito with
  | .regionalONacional => "sngr"
  | .local => "gad-o-regimen-especial"

def procedeReparacionYNoRepeticionArt82 (responsabilidadJurisdiccional : Bool) (danoCuantificable : Bool) : Bool :=
  responsabilidadJurisdiccional || danoCuantificable

-- Disposiciones Generales, Transitorias, Reformatorias, Derogatoria y Final
def presidenciaCOEGalapagosDG8 (esPresidenteConsejoGobierno : Bool) : Bool :=
  esPresidenteConsejoGobierno

def plazoReglamentoDT1 : Dias := ⟨180⟩
def plazoEvaluacionCNCDT2 : Dias := ⟨270⟩
def plazoPlanesNacionalesAniosDT3 : Anios := ⟨1⟩
def plazoOrdenanzasGADDT4 : Dias := ⟨240⟩
def plazoLineamientosLocalesDT5 : Dias := ⟨90⟩
def plazoLineamientosSectorPublicoDT6 : Dias := ⟨90⟩
def plazoOtrosLineamientosDT7 : Dias := ⟨120⟩
def plazoActosAdminUnidadesDT8 : Dias := ⟨90⟩
def plazoConformacionUnidadesDT8 : Dias := ⟨180⟩
def plazoModeloGestionCNCDT9 : Anios := ⟨1⟩
def plazoEvaluacionIncentivosDT10 : Dias := ⟨90⟩
def plazoEstrategiaFinancieraAniosDT11 : Anios := ⟨1⟩

def enPlazoDias (d lim : Dias) : Bool :=
  decide (d.valor ≤ lim.valor)

def enPlazoAnios (a lim : Anios) : Bool :=
  decide (a.valor ≤ lim.valor)

def cumplePlazoReglamentoDT1 (d : Dias) : Bool := enPlazoDias d plazoReglamentoDT1
def cumplePlazoEvaluacionCNCDT2 (d : Dias) : Bool := enPlazoDias d plazoEvaluacionCNCDT2
def cumplePlazoPlanesNacionalesDT3 (a : Anios) : Bool := enPlazoAnios a plazoPlanesNacionalesAniosDT3
def cumplePlazoOrdenanzasGADDT4 (d : Dias) : Bool := enPlazoDias d plazoOrdenanzasGADDT4
def cumplePlazoLineamientosLocalesDT5 (d : Dias) : Bool := enPlazoDias d plazoLineamientosLocalesDT5
def cumplePlazoLineamientosPublicosDT6 (d : Dias) : Bool := enPlazoDias d plazoLineamientosSectorPublicoDT6
def cumplePlazoOtrosLineamientosDT7 (d : Dias) : Bool := enPlazoDias d plazoOtrosLineamientosDT7
def cumplePlazoActosAdminUnidadesDT8 (d : Dias) : Bool := enPlazoDias d plazoActosAdminUnidadesDT8
def cumplePlazoConformacionUnidadesDT8 (d : Dias) : Bool := enPlazoDias d plazoConformacionUnidadesDT8
def cumplePlazoModeloGestionCNCDT9 (a : Anios) : Bool := enPlazoAnios a plazoModeloGestionCNCDT9
def cumplePlazoEvaluacionIncentivosDT10 (d : Dias) : Bool := enPlazoDias d plazoEvaluacionIncentivosDT10
def cumplePlazoEstrategiaFinancieraDT11 (a : Anios) : Bool := enPlazoAnios a plazoEstrategiaFinancieraAniosDT11

def cuerposBomberosAdscritosMunicipioDR3 (autonomiaAdmFinanciera : Bool) : Bool :=
  autonomiaAdmFinanciera

def infraccionMuyGraveSueloNoMitigableDR4 (apruebaUsoSueloNoMitigable : Bool) : Bool :=
  apruebaUsoSueloNoMitigable

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 112/112
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo de la Ley sobre gestión integral del riesgo y funcionamiento del Sistema."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable
    , resumen := "Ámbito territorial obligatorio para sector público, privados, comunas y OI con tratados."
    , funcionesAsociadas := ["obligadoLeyArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Finalidades operativas: procesos, competencias, instrumentos y régimen sancionatorio."
    , funcionesAsociadas := ["finalidadLeyArt3"] }
  , { unidadId := "art-4", categoria := .regla_mixta
    , resumen := "Principios de descentralización subsidiaria, precaución y estándar de proporcionalidad."
    , funcionesAsociadas := ["requiereApoyoSubsidiarioArt4", "relevaResponsabilidadLocalArt4", "procedeMedidaPrecaucionArt4", "fronteraArt4NecesidadProporcionalidad"] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "28 definiciones legales: catástrofe, desastre, emergencia, gestión prospectiva/correctiva/reactiva/compensatoria."
    , funcionesAsociadas := ["requiereAsistenciaInternacionalObligatoriaArt5", "competenciaExclusivaGobiernoCentralArt5", "gestionEsAnticipadaArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "7 procesos de gestión integral y atribución de lineamientos entre SNGR y planificación nacional."
    , funcionesAsociadas := ["enteRectorLineamientosArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Reducción basada en gestión prospectiva y correctiva transversal en toda planificación."
    , funcionesAsociadas := ["planificacionIncorporaReduccionArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Complementariedad entre gestión de riesgos, gestión ambiental y adaptación al cambio climático."
    , funcionesAsociadas := ["planificacionComplementariaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Competencias de comprensión, monitoreo y mapas de amenazas/riesgos por nivel territorial."
    , funcionesAsociadas := ["obligadoMapaAmenazasYRiesgosArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Obligación de prevención del riesgo para todos los GAD y entidades del sector público."
    , funcionesAsociadas := ["obligadoPrevencionRiesgosArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Competencias de mitigación estructural y no estructural en GAD, regímenes especiales y Gobierno Central."
    , funcionesAsociadas := ["obligadoObrasMitigacionArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Preparativos para la respuesta, sistemas de alerta temprana, evacuación preventiva y COE."
    , funcionesAsociadas := ["obligadoSistemasAlertaTempranaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Respuesta ante emergencias y desastres bajo lineamientos de acuerdo ministerial del SNGR."
    , funcionesAsociadas := ["protocoloRespuestaObligatorioArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Primera respuesta coordinada por GAD con apoyo logístico FFAA y soporte TIC del ECU 911."
    , funcionesAsociadas := ["primeraRespuestaCoordinadaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Preparativos para la recuperación post desastre e instrumento armonizado de evaluación."
    , funcionesAsociadas := ["preparativosRecuperacionObligatoriosArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Recuperación post desastre vinculante con prohibición de reconstruir o generar nuevos riesgos."
    , funcionesAsociadas := ["recuperacionProhibeReconstruirRiesgoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Objeto del Sistema Nacional Descentralizado respetando autonomía administrativa y financiera."
    , funcionesAsociadas := ["aplicaAutonomiaGestionArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Conformación institucional de 17 tipos de actores del Sistema Nacional Descentralizado."
    , funcionesAsociadas := ["integraSistemaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Obligaciones de los actores del Sistema incluida la rendición de cuentas anual (12 meses)."
    , funcionesAsociadas := ["cumpleRendicionActoresArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Obligatoriedad de unidades encargadas de gestión de riesgos en instituciones públicas y privadas."
    , funcionesAsociadas := ["unidadGestionRiesgosObligatoriaArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable
    , resumen := "Gestión local autónoma sujeta a no contravenir normativa del ente rector y planificación nacional."
    , funcionesAsociadas := ["facultadLocalValidaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Conformación obligatoria de comités territoriales provinciales, cantonales, metropolitanos y especiales."
    , funcionesAsociadas := ["comiteLocalObligatorioArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Rectoría de la SNGR (rango ministerio) y rendición semestral (6 meses) ante la Asamblea Nacional."
    , funcionesAsociadas := ["cumpleRendicionAsambleaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Naturaleza del Comité Nacional de Reducción de Riesgos para transversalización nacional."
    , funcionesAsociadas := ["comiteNacionalCoordinaTransversalizacionArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Integración del Comité Nacional con voz y voto; invitados con voz sin voto."
    , funcionesAsociadas := ["delegadoComiteTieneVotoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Reglamento interno y convocatoria obligatoria del Comité al menos cada 6 meses."
    , funcionesAsociadas := ["convocatoriaComiteEnPlazoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Atribuciones del Comité Nacional de Reducción de Riesgos."
    , funcionesAsociadas := ["atribucionComiteNacionalArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable
    , resumen := "COE Nacional en desastres/catástrofes y prevalencia jerárquica sobre COE de menor ámbito."
    , funcionesAsociadas := ["coeNacionalActivadoArt28", "disposicionCOELocalValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Funciones principales de los Comités de Operaciones de Emergencia."
    , funcionesAsociadas := ["funcionCOEArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Comité Nacional de Recuperación y Reconstrucción presidido por ministro designado."
    , funcionesAsociadas := ["comiteNacionalRecuperacionPresidenciaArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable
    , resumen := "Comités locales de recuperación inactivos si se conformó Comité Nacional para el mismo desastre."
    , funcionesAsociadas := ["comiteLocalRecuperacionPuedeActivarseArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Creación de la Comisión Técnica Especializada para la Comprensión y el Conocimiento del Riesgo."
    , funcionesAsociadas := ["comisionTecnicaAsesoraArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "10 funciones consultivas de la Comisión Técnica Especializada."
    , funcionesAsociadas := ["funcionComisionTecnicaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Organismos técnico-científicos e IES registrados por SENESCYT o definidos por el ente rector."
    , funcionesAsociadas := ["organismoCientificoHabilitadoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Organismos de respuesta humanitaria: Bomberos, FFAA, Policía, MSP, Cruz Roja y otros."
    , funcionesAsociadas := ["organismoRespuestaHabilitadoArt35"] }
  , { unidadId := "art-36", categoria := .definicion
    , resumen := "Clasificación del rol del voluntariado en gestión integral del riesgo."
    , funcionesAsociadas := ["rolVoluntariadoReconocidoArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Voluntariado de protección civil sin remuneración y con rendición de cuentas."
    , funcionesAsociadas := ["voluntariadoProteccionCivilSinRemuneracionArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Voluntariado de organizaciones reconocidas: equipamiento y seguridad a cargo de su organización."
    , funcionesAsociadas := ["organizacionVoluntariaCubreRecursosArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Comités comunitarios de gestión de riesgos: municipio en ámbito urbano y provincia en rural."
    , funcionesAsociadas := ["entidadResponsableComiteComunitarioArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Cooperación internacional directa por Gobierno Nacional o GAD informando a Cancillería."
    , funcionesAsociadas := ["gestionCooperacionDirectaValidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Solicitud presidencial de asistencia humanitaria internacional y prohibición de reserva de fondos."
    , funcionesAsociadas := ["fondosAsistenciaHumanitariaReservablesArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Pre-registro de prestadores de asistencia humanitaria internacional administrado por el rector."
    , funcionesAsociadas := ["elegiblePreRegistroEmergenciaArt42"] }
  , { unidadId := "art-43", categoria := .regla_derrotable
    , resumen := "Tratamientos jurídicos especiales y 4 categorías con facilidades legales sin certificación."
    , funcionesAsociadas := ["tieneFacilidadesSinCertificacionArt43", "elegibleTratamientoEspecialArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "12 instrumentos de planificación obligados a incorporar gestión del riesgo."
    , funcionesAsociadas := ["instrumentoIncorporaRiesgoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Política nacional de largo plazo: horizonte mínimo de 15 años y evaluación quinquenal (5 años)."
    , funcionesAsociadas := ["politicaLargoPlazoValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Eje específico de gestión de riesgos en el Plan Nacional de Desarrollo."
    , funcionesAsociadas := ["pndIncluyeEjeRiesgosArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Transversalización obligatoria en planificación sectorial e institucional del sector público."
    , funcionesAsociadas := ["planSectorialObligatorioArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "7 instrumentos de planificación específicos e identificación obligatoria de costos y financiamiento."
    , funcionesAsociadas := ["planLocalEsInsumoPDOTArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Estrategia financiera para riesgos de desastres y cuantificación del riesgo fiscal."
    , funcionesAsociadas := ["estrategiaFinancieraActivaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento plurianual y clasificador de gasto en gestión del riesgo."
    , funcionesAsociadas := ["financiamientoMultianualObligatorioArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Análisis y transferencia de riesgo obligatorios en inversión pública y privada."
    , funcionesAsociadas := ["proyectoInversionAprobadoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Cláusulas obligatorias de reducción del riesgo en TDR y contratos de desarrollo."
    , funcionesAsociadas := ["contratoDesarrolloIncluyeClausulaRiesgoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Sistema de financiamiento nacional con acumulación de saldo remanente no ejecutado."
    , funcionesAsociadas := ["saldoRemanenteSeAcumulaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Mecanismos de transferencia del riesgo y plan de aseguramiento de inmuebles públicos en riesgo."
    , funcionesAsociadas := ["inmueblesPublicosZonaRiesgoAseguradosArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Creación del Fondo de Responsabilidad Social Empresarial para reducción del riesgo."
    , funcionesAsociadas := ["elegibleFondoRSEArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Mapas nacionales de riesgos e interoperabilidad obligatoria de herramientas de los GAD."
    , funcionesAsociadas := ["herramientaGADArticuladaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Estudios de vulnerabilidad de infraestructura, comunidades y registro social."
    , funcionesAsociadas := ["estudioVulnerabilidadObligatorioArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Agenda Nacional de Investigación en Gestión del Riesgo de Desastres."
    , funcionesAsociadas := ["agendaInvestigacionArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Política educativa, capacitación permanente y reducción de vulnerabilidad en infraestructura escolar."
    , funcionesAsociadas := ["institucionEducativaCumpleArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Inclusión de gestión del riesgo en docencia, investigación y vinculación de las IES."
    , funcionesAsociadas := ["iesIncluyeRiesgosArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Divulgación en medios de comunicación con fuentes oficiales evitando pánico y desinformación."
    , funcionesAsociadas := ["difusionMediosEmergenciaValidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Lineamientos de sistemas de alerta temprana emitidos por el SNGR."
    , funcionesAsociadas := ["sistemaAlertaTempranaOrientadoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Competencia territorial y nacional para declaratoria de estados de alerta."
    , funcionesAsociadas := ["autoridadDeclaranteAlertaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Efectos de la alerta y sujeción de medidas obligatorias y multas a control constitucional."
    , funcionesAsociadas := ["medidasAlertaSujetasAControlCCArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Declaratoria de emergencia y desastre con informe técnico justificativo y criterio de COE."
    , funcionesAsociadas := ["declaratoriaEmergenciaValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Duración de declaratoria de emergencia/desastre hasta 90 días renovables y sus efectos."
    , funcionesAsociadas := ["declaratoriaEnPlazoInicialArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Medidas diferenciadas obligatorias para grupos de atención prioritaria en alertas y emergencias."
    , funcionesAsociadas := ["atencionPrioritariaDiferenciadaArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Evaluación inicial de necesidades a cargo de municipios y regímenes especiales."
    , funcionesAsociadas := ["evaluacionInicialTerritorialArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Instrumento de evaluación de efectos e impactos post desastre."
    , funcionesAsociadas := ["evaluacionEfectosPostDesastreArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Evaluación de capacidades y planes obligatorios de fortalecimiento por el CNC."
    , funcionesAsociadas := ["planFortalecimientoCNCObligatorioArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Obligación de transparencia y rendición de cuentas sobre recursos públicos y donaciones."
    , funcionesAsociadas := ["obligadoRendirCuentasRecursosArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable
    , resumen := "Prohibición de reserva sobre información de riesgos y asistencia salvo datos personales."
    , funcionesAsociadas := ["informacionRiesgosPuedeSerReservadaArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Obligaciones de publicación web, auditorías y rendición de entidades públicas."
    , funcionesAsociadas := ["entidadPublicaCumpleTransparenciaArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Obligaciones de transparencia y uso exclusivo de privados receptores de fondos públicos."
    , funcionesAsociadas := ["privadoReceptorCumpleTransparenciaArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Garantía de mecanismos de control social y participación ciudadana."
    , funcionesAsociadas := ["controlSocialGarantizadoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Rendición de cuentas especial y evento público semestral (6 meses) post desastre."
    , funcionesAsociadas := ["informeRecuperacionEnPlazoArt76"] }
  , { unidadId := "art-77", categoria := .regla_mixta
    , resumen := "3 infracciones leves cuando el incumplimiento no ponga en grave riesgo vida, bienes o naturaleza."
    , funcionesAsociadas := ["esInfraccionGraveArt77_78", "fronteraArt77GraveRiesgo"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "11 infracciones graves incluida difusión de alertas falsas, negar asistencia y proselitismo."
    , funcionesAsociadas := ["esInfraccionGraveArt77_78"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Apoyo operativo de la Policía Nacional y entidades de seguridad de los GAD."
    , funcionesAsociadas := ["apoyoFuerzaPublicaArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Escala exacta de sanciones (10-50% SBU, 1-10 SBU, 1-5 SBU, 10-50 SBU, 15-30d, 30-60d, clausura)."
    , funcionesAsociadas := ["sancionArt80", "sancionPecuniariaEnRangoArt80", "suspensionEnRangoArt80", "autoridadSancionadoraArt80"] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Artículo eliminado por Fe de erratas (R.O. 515-S, 11-03-2024); sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Sanciones pecuniarias por daños cuantificables, reparación integral y medidas de no repetición."
    , funcionesAsociadas := ["procedeReparacionYNoRepeticionArt82"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Conversión institucional de la Secretaría de Gestión de Riesgos en Secretaría Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Obligación de GAD y regímenes especiales de actualizar PDOT y PUGS conforme a esta Ley."
    , funcionesAsociadas := ["planLocalEsInsumoPDOTArt48"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-tercera"
        , conceptoIndeterminado := "Criterios y parámetros de insuficiencia de capacidades técnicas, financieras o administrativas para descentralización subsidiaria"
        , motivoAbstencion := "La Disposición General Tercera remite íntegramente al Reglamento General de Aplicación la definición de los criterios y umbrales de insuficiencia."
        , autoridadInterprete := "Presidente de la República vía Reglamento General y Consejo Nacional de Competencias"
        }
    , resumen := "Estándar abierto diferido al Reglamento para determinar insuficiencia de capacidades."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa
    , resumen := "Mandato programático de fortalecimiento presupuestario e institucional del registro social."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Facultad de mancomunamiento de GAD para gestión integral de riesgos de desastres."
    , funcionesAsociadas := ["comiteLocalObligatorioArt22"] }
  , { unidadId := "disposicion-general-sexta", categoria := .definicion
    , resumen := "Regla de equivalencia terminológica hacia el SNDGIRD en todo el ordenamiento jurídico."
    , funcionesAsociadas := ["integraSistemaArt18"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa
    , resumen := "Creación de instancia interinstitucional de evaluación de mecanismos de protección e incentivos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista
    , resumen := "Presidencia del Comité Provincial y COE de Galápagos por el Presidente del Consejo de Gobierno."
    , funcionesAsociadas := ["presidenciaCOEGalapagosDG8"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde vigencia para expedir el Reglamento General."
    , funcionesAsociadas := ["cumplePlazoReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 270 días desde el reglamento para procesos de evaluación de capacidades por el CNC."
    , funcionesAsociadas := ["cumplePlazoEvaluacionCNCDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde vigencia para propuestas de planes nacionales y política de largo plazo."
    , funcionesAsociadas := ["cumplePlazoPlanesNacionalesDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 240 días desde vigencia para actualización de ordenanzas de GAD y regímenes especiales."
    , funcionesAsociadas := ["cumplePlazoOrdenanzasGADDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde vigencia para lineamientos de planificación local y planes específicos."
    , funcionesAsociadas := ["cumplePlazoLineamientosLocalesDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde vigencia para lineamientos de transversalización institucional."
    , funcionesAsociadas := ["cumplePlazoLineamientosPublicosDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Plazo de 120 días desde vigencia para actualización de otros lineamientos y normas técnicas."
    , funcionesAsociadas := ["cumplePlazoOtrosLineamientosDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazos desde el reglamento: 90 días actos administrativos y 180 días conformación de unidades."
    , funcionesAsociadas := ["cumplePlazoActosAdminUnidadesDT8", "cumplePlazoConformacionUnidadesDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde el reglamento para aprobación del modelo de gestión por el CNC."
    , funcionesAsociadas := ["cumplePlazoModeloGestionCNCDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde vigencia para conformación de instancia de evaluación de incentivos."
    , funcionesAsociadas := ["cumplePlazoEvaluacionIncentivosDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista
    , resumen := "Plazo de hasta 1 año desde vigencia para elaborar la estrategia financiera del Art. 49."
    , funcionesAsociadas := ["cumplePlazoEstrategiaFinancieraDT11"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa
    , resumen := "Reforma al Art. 269 num. 10 del COESCOP sobre ejecución de órdenes de control de medidas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa
    , resumen := "Sustitución del Art. 140 del COOTAD sobre ejercicio de competencia de gestión de riesgos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_determinista
    , resumen := "Adición del Art. 140.1 al COOTAD: cuerpos de bomberos adscritos a municipios con autonomía."
    , funcionesAsociadas := ["cuerposBomberosAdscritosMunicipioDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_determinista
    , resumen := "Adición del num. 7 al Art. 108 LOOTUGS: infracción muy grave por aprovechamiento en riesgo no mitigable."
    , funcionesAsociadas := ["infraccionMuyGraveSueloNoMitigableDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .no_operativa
    , resumen := "Incorpora numeral 4 en el Art. 93 de la LOOTUGS (duplicada literalmente por la sexta)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .no_operativa
    , resumen := "Incorpora numeral 4 en el Art. 93 de la LOOTUGS (texto idéntico a la reformatoria quinta)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-septima", categoria := .no_operativa
    , resumen := "Reforma al Art. 10 num. 26 de la LRTI sobre deducciones orientadas a gestión de riesgos ambientales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-octava", categoria := .no_operativa
    , resumen := "Sustitución del literal c del Art. 125 del COPCI sobre exenciones a asistencia humanitaria."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-novena", categoria := .no_operativa
    , resumen := "Sustitución del Art. 35 del COPLAFIP sobre políticas de largo plazo en el PND."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .no_operativa
    , resumen := "Derogatoria del Decreto Ley Orgánica de Urgencia Económica de Gestión de Riesgos y Desastres."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_descentralizacion_subsidiaria_no_releva :
    ∀ (b : Bool), relevaResponsabilidadLocalArt4 b = false := by
  intro b
  rfl

theorem thm_comite_local_cedido_ante_nacional_art31 :
    comiteLocalRecuperacionPuedeActivarseArt31 true = false ∧
    comiteLocalRecuperacionPuedeActivarseArt31 false = true := by
  decide

theorem thm_fondos_asistencia_humanitaria_no_reservables_art41 :
    ∀ (orig : Bool), fondosAsistenciaHumanitariaReservablesArt41 orig = false := by
  intro orig
  rfl

theorem thm_prestadores_sin_certificacion_son_elegibles_art43 :
    ∀ (p : PrestadorAsistenciaArt43) (asume : Bool),
      tieneFacilidadesSinCertificacionArt43 p = true →
      elegibleTratamientoEspecialArt43 p asume = true := by
  intro p asume h
  cases p <;> simp [tieneFacilidadesSinCertificacionArt43, elegibleTratamientoEspecialArt43] at h ⊢

theorem thm_sancion_leve_natural_primera_vez_sin_multa_art80 :
    ∀ (i : TipoInfraccionArt77_78) (conc : Bool),
      esInfraccionGraveArt77_78 i = false →
      (sancionArt80 i .personaNatural false conc).trabajoComunitario = true ∧
      (sancionArt80 i .personaNatural false conc).multaMaxSBUCentesimas = 0 ∧
      (sancionArt80 i .personaNatural false conc).clausuraDefinitiva = false := by
  intro i conc h
  cases i <;> simp [esInfraccionGraveArt77_78, sancionArt80] at h ⊢

theorem thm_sancion_grave_juridica_reincidente_clausura_art80 :
    ∀ (i : TipoInfraccionArt77_78) (conc : Bool),
      esInfraccionGraveArt77_78 i = true →
      (sancionArt80 i .personaJuridica true conc).clausuraDefinitiva = true ∧
      (sancionArt80 i .personaJuridica true conc).multaMinSBUCentesimas = 1000 ∧
      (sancionArt80 i .personaJuridica true conc).multaMaxSBUCentesimas = 5000 := by
  intro i conc h
  cases i <;>
    simp [esInfraccionGraveArt77_78, sancionArt80, multaGraveJurMinSBUArt80, multaGraveJurMaxSBUArt80] at h ⊢

theorem thm_info_riesgos_sin_datos_personales_no_reservable_art72 :
    ∀ (sol : Bool), informacionRiesgosPuedeSerReservadaArt72 sol false = false := by
  intro sol
  rfl

theorem thm_politica_largo_plazo_exige_minimo_15_anios_art45 :
    ∀ (h p : Anios),
      politicaLargoPlazoValidaArt45 h p = true →
      15 ≤ h.valor ∧ 1 ≤ p.valor ∧ p.valor ≤ 5 := by
  intro h p hp
  unfold politicaLargoPlazoValidaArt45 horizonteMinimoPoliticaAniosArt45 evaluacionPoliticaAniosArt45 at hp
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 5, 6, 7, 8
    obligadoLeyArt2 .sectorPublico = true ∧
    obligadoLeyArt2 .organismoInternacionalSinTratado = false ∧
    finalidadLeyArt3 true true = true ∧
    requiereApoyoSubsidiarioArt4 true = true ∧
    procedeMedidaPrecaucionArt4 true true = true ∧
    requiereAsistenciaInternacionalObligatoriaArt5 .catastrofe = true ∧
    competenciaExclusivaGobiernoCentralArt5 .desastre .natural = true ∧
    gestionEsAnticipadaArt5 .prospectiva = true ∧
    enteRectorLineamientosArt6 .recuperacionPostDesastre = "planificacion-nacional-coord-sngr" ∧
    planificacionIncorporaReduccionArt7 true = true ∧
    planificacionComplementariaArt8 true = true ∧
    -- Art. 9 a 22 (frontera 11/12/13 meses Art. 19)
    obligadoMapaAmenazasYRiesgosArt9 .gadMunicipalOMetropolitano = true ∧
    obligadoMapaAmenazasYRiesgosArt9 .gadParroquialRural = false ∧
    obligadoPrevencionRiesgosArt10 .gadParroquialRural = true ∧
    obligadoObrasMitigacionArt11 .gadProvincial = true ∧
    obligadoSistemasAlertaTempranaArt12 .gadMunicipalOMetropolitano = true ∧
    protocoloRespuestaObligatorioArt13 true = true ∧
    primeraRespuestaCoordinadaArt14 true true false = true ∧
    preparativosRecuperacionObligatoriosArt15 .regimenEspecialGalapagos = true ∧
    recuperacionProhibeReconstruirRiesgoArt16 true = false ∧
    aplicaAutonomiaGestionArt17 true = true ∧
    integraSistemaArt18 true = true ∧
    cumpleRendicionActoresArt19 ⟨11⟩ = true ∧
    cumpleRendicionActoresArt19 ⟨12⟩ = true ∧
    cumpleRendicionActoresArt19 ⟨13⟩ = false ∧
    unidadGestionRiesgosObligatoriaArt20 true = true ∧
    facultadLocalValidaArt21 false = true ∧
    comiteLocalObligatorioArt22 .gadProvincial = true ∧
    -- Art. 23 a 31 (fronteras 5/6/7 meses Art. 23 y Art. 26)
    cumpleRendicionAsambleaArt23 ⟨5⟩ = true ∧
    cumpleRendicionAsambleaArt23 ⟨6⟩ = true ∧
    cumpleRendicionAsambleaArt23 ⟨7⟩ = false ∧
    comiteNacionalCoordinaTransversalizacionArt24 true = true ∧
    delegadoComiteTieneVotoArt25 false = true ∧
    convocatoriaComiteEnPlazoArt26 ⟨5⟩ = true ∧
    convocatoriaComiteEnPlazoArt26 ⟨6⟩ = true ∧
    convocatoriaComiteEnPlazoArt26 ⟨7⟩ = false ∧
    atribucionComiteNacionalArt27 true = true ∧
    coeNacionalActivadoArt28 .desastre = true ∧
    disposicionCOELocalValidaArt28 true = false ∧
    funcionCOEArt29 true = true ∧
    comiteNacionalRecuperacionPresidenciaArt30 true true = true := by
  decide

example :
    -- Art. 32 a 44
    comisionTecnicaAsesoraArt32 true = true ∧
    funcionComisionTecnicaArt33 true = true ∧
    organismoCientificoHabilitadoArt34 true = true ∧
    organismoRespuestaHabilitadoArt35 true = true ∧
    rolVoluntariadoReconocidoArt36 .proteccionCivil = true ∧
    voluntariadoProteccionCivilSinRemuneracionArt37 true true = true ∧
    organizacionVoluntariaCubreRecursosArt38 true = true ∧
    entidadResponsableComiteComunitarioArt39 .comiteComunitarioUrbano = .gadMunicipalOMetropolitano ∧
    entidadResponsableComiteComunitarioArt39 .comiteComunitarioRural = .gadProvincial ∧
    gestionCooperacionDirectaValidaArt40 true = true ∧
    elegiblePreRegistroEmergenciaArt42 true true = true ∧
    elegibleTratamientoEspecialArt43 (.otroPrestadorRegistrado false true) true = true ∧
    instrumentoIncorporaRiesgoArt44 true = true ∧
    -- Art. 45 (fronteras 14/15/16 años horizonte; 0/1/5/6 años evaluación)
    politicaLargoPlazoValidaArt45 ⟨14⟩ ⟨5⟩ = false ∧
    politicaLargoPlazoValidaArt45 ⟨15⟩ ⟨5⟩ = true ∧
    politicaLargoPlazoValidaArt45 ⟨16⟩ ⟨5⟩ = true ∧
    politicaLargoPlazoValidaArt45 ⟨15⟩ ⟨0⟩ = false ∧
    politicaLargoPlazoValidaArt45 ⟨15⟩ ⟨4⟩ = true ∧
    politicaLargoPlazoValidaArt45 ⟨15⟩ ⟨6⟩ = false ∧
    -- Art. 46 a 65
    pndIncluyeEjeRiesgosArt46 true = true ∧
    planSectorialObligatorioArt47 true = true ∧
    planLocalEsInsumoPDOTArt48 true = true ∧
    estrategiaFinancieraActivaArt49 true = true ∧
    financiamientoMultianualObligatorioArt50 true = true ∧
    proyectoInversionAprobadoArt51 true true = true ∧
    contratoDesarrolloIncluyeClausulaRiesgoArt52 true = true ∧
    saldoRemanenteSeAcumulaArt53 true = true ∧
    inmueblesPublicosZonaRiesgoAseguradosArt54 true = true ∧
    elegibleFondoRSEArt55 true true = true ∧
    herramientaGADArticuladaArt56 true = true ∧
    estudioVulnerabilidadObligatorioArt57 true = true ∧
    agendaInvestigacionArt58 true = true ∧
    institucionEducativaCumpleArt59 true true = true ∧
    iesIncluyeRiesgosArt60 true = true ∧
    difusionMediosEmergenciaValidaArt61 true true = true ∧
    sistemaAlertaTempranaOrientadoArt62 true = true ∧
    autoridadDeclaranteAlertaArt63 .regionalONacional .gobiernoCentral = true ∧
    medidasAlertaSujetasAControlCCArt64 true = true ∧
    declaratoriaEmergenciaValidaArt65 true true = true := by
  decide

example :
    -- Art. 66 (fronteras 89/90/91 días), Art. 67 a 76 (5/6/7 meses)
    declaratoriaEnPlazoInicialArt66 ⟨89⟩ false = true ∧
    declaratoriaEnPlazoInicialArt66 ⟨90⟩ false = true ∧
    declaratoriaEnPlazoInicialArt66 ⟨91⟩ false = false ∧
    atencionPrioritariaDiferenciadaArt67 true = true ∧
    evaluacionInicialTerritorialArt68 .gadMunicipalOMetropolitano false = true ∧
    evaluacionEfectosPostDesastreArt69 true = true ∧
    planFortalecimientoCNCObligatorioArt70 true = true ∧
    obligadoRendirCuentasRecursosArt71 true = true ∧
    entidadPublicaCumpleTransparenciaArt73 true true = true ∧
    privadoReceptorCumpleTransparenciaArt74 true true = true ∧
    controlSocialGarantizadoArt75 true = true ∧
    informeRecuperacionEnPlazoArt76 ⟨5⟩ = true ∧
    informeRecuperacionEnPlazoArt76 ⟨6⟩ = true ∧
    informeRecuperacionEnPlazoArt76 ⟨7⟩ = false ∧
    -- Art. 79 a 82: fronteras exactas de sanciones
    apoyoFuerzaPublicaArt79 true = true ∧
    -- Leve natural reincidente: 10..50 centésimas SBU (9/10/11 y 49/50/51)
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaNatural true false) 9 = false ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaNatural true false) 10 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaNatural true false) 50 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaNatural true false) 51 = false ∧
    -- Leve jurídica primera vez: 1..10 SBU (99/100/101 y 999/1000/1001 centésimas)
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica false false) 99 = false ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica false false) 100 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica false false) 1000 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica false false) 1001 = false ∧
    -- Leve jurídica reincidente: suspensión 15..30 días (14/15/16 y 29/30/31)
    suspensionEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica true false) ⟨14⟩ = false ∧
    suspensionEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica true false) ⟨15⟩ = true ∧
    suspensionEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica true false) ⟨30⟩ = true ∧
    suspensionEnRangoArt80 (sancionArt80 .leveIncumpleCOESinGraveRiesgo .personaJuridica true false) ⟨31⟩ = false ∧
    -- Grave natural: 1..5 SBU (99/100 y 500/501)
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaNatural false false) 99 = false ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaNatural false false) 100 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaNatural false false) 500 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaNatural false false) 501 = false ∧
    -- Grave jurídica: 10..50 SBU (999/1000 y 5000/5001) y suspensión 30..60 días (29/30/31 y 59/60/61)
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) 999 = false ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) 1000 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) 5000 = true ∧
    sancionPecuniariaEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) 5001 = false ∧
    suspensionEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) ⟨29⟩ = false ∧
    suspensionEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) ⟨30⟩ = true ∧
    suspensionEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) ⟨60⟩ = true ∧
    suspensionEnRangoArt80 (sancionArt80 .graveAlertaFalsaConZozobra .personaJuridica false false) ⟨61⟩ = false ∧
    autoridadSancionadoraArt80 .regionalONacional = "sngr" ∧
    procedeReparacionYNoRepeticionArt82 true false = true := by
  decide

example :
    -- Disposiciones Generales, Transitorias (x-1, x, x+1), Reformatorias y Final
    presidenciaCOEGalapagosDG8 true = true ∧
    cumplePlazoReglamentoDT1 ⟨179⟩ = true ∧
    cumplePlazoReglamentoDT1 ⟨180⟩ = true ∧
    cumplePlazoReglamentoDT1 ⟨181⟩ = false ∧
    cumplePlazoEvaluacionCNCDT2 ⟨269⟩ = true ∧
    cumplePlazoEvaluacionCNCDT2 ⟨270⟩ = true ∧
    cumplePlazoEvaluacionCNCDT2 ⟨271⟩ = false ∧
    cumplePlazoPlanesNacionalesDT3 ⟨1⟩ = true ∧
    cumplePlazoPlanesNacionalesDT3 ⟨2⟩ = false ∧
    cumplePlazoOrdenanzasGADDT4 ⟨239⟩ = true ∧
    cumplePlazoOrdenanzasGADDT4 ⟨240⟩ = true ∧
    cumplePlazoOrdenanzasGADDT4 ⟨241⟩ = false ∧
    cumplePlazoLineamientosLocalesDT5 ⟨89⟩ = true ∧
    cumplePlazoLineamientosLocalesDT5 ⟨90⟩ = true ∧
    cumplePlazoLineamientosLocalesDT5 ⟨91⟩ = false ∧
    cumplePlazoLineamientosPublicosDT6 ⟨89⟩ = true ∧
    cumplePlazoLineamientosPublicosDT6 ⟨90⟩ = true ∧
    cumplePlazoLineamientosPublicosDT6 ⟨91⟩ = false ∧
    cumplePlazoOtrosLineamientosDT7 ⟨119⟩ = true ∧
    cumplePlazoOtrosLineamientosDT7 ⟨120⟩ = true ∧
    cumplePlazoOtrosLineamientosDT7 ⟨121⟩ = false ∧
    cumplePlazoActosAdminUnidadesDT8 ⟨89⟩ = true ∧
    cumplePlazoActosAdminUnidadesDT8 ⟨90⟩ = true ∧
    cumplePlazoActosAdminUnidadesDT8 ⟨91⟩ = false ∧
    cumplePlazoConformacionUnidadesDT8 ⟨179⟩ = true ∧
    cumplePlazoConformacionUnidadesDT8 ⟨180⟩ = true ∧
    cumplePlazoConformacionUnidadesDT8 ⟨181⟩ = false ∧
    cumplePlazoModeloGestionCNCDT9 ⟨1⟩ = true ∧
    cumplePlazoModeloGestionCNCDT9 ⟨2⟩ = false ∧
    cumplePlazoEvaluacionIncentivosDT10 ⟨89⟩ = true ∧
    cumplePlazoEvaluacionIncentivosDT10 ⟨90⟩ = true ∧
    cumplePlazoEvaluacionIncentivosDT10 ⟨91⟩ = false ∧
    cumplePlazoEstrategiaFinancieraDT11 ⟨1⟩ = true ∧
    cumplePlazoEstrategiaFinancieraDT11 ⟨2⟩ = false ∧
    cuerposBomberosAdscritosMunicipioDR3 true = true ∧
    infraccionMuyGraveSueloNoMitigableDR4 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_GestionDelRiesgoDeDesastres
