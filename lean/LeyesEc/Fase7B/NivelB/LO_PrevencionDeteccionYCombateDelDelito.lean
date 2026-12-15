import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_PrevencionDeteccionYCombateDelDelito

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Prevención, Detección y Combate del Delito de Lavado de Activos y de la Financiación de Otros Delitos**
(R.O. 610, Cuarto Suplemento, 29-07-2024; última reforma 11-02-2026; 118/118 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_PrevencionDeteccionYCombateDelDelito

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (118/118 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 118
  , fechaVigenciaDesde := 20240729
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
  , "art-17-2"
  , "art-17-3"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-23-1"
  , "art-23-2"
  , "art-23-3"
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
  , "art-48-1"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-55-innum-1"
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
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "art-91"
  , "art-92"
  , "art-93"
  , "art-94"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico ALA/CFT/FPADM
-- ============================================================================

inductive ConceptoGlosarioArt4 where
  | activoVirtual
  | actoTerrorista
  | bancoPantalla
  | beneficiarioFinal
  | contraparte
  | debidaDiligencia
  | debidaDiligenciaReforzada
  | declaracionFalsa
  | enfoqueBasadoRiesgos
  | personaExpuestaPoliticamente
  | proveedorServiciosActivosVirtuales
  | reporteOperacionSospechosa
  | sancionesFinancierasDirigidas
  | instrumentoNegociablePortador
  deriving DecidableEq, Repr, BEq

inductive MiembroCONCLAFT where
  | delegadoPresidenteRepublica
  | directorGeneralUAFE
  | ministroInterior
  | fiscalGeneralEstado
  | procuradorGeneralEstado
  | directorGeneralSRI
  | directorSENAE
  | presidenteJPRF
  | directorGeneralCIES
  | invitadoConVozSinVoto
  deriving DecidableEq, Repr, BEq

inductive CargoAnalisisArt17_2 where
  | maximaAutoridadGobiernoCentral
  | viceministro
  | subsecretario
  | directorEjecutiva
  | subdirectorEjecutiva
  | otroServidor
  deriving DecidableEq, Repr, BEq

inductive CategoriaSujetoObligado where
  | financiero
  | noFinanciero
  | proveedorActivosVirtuales
  deriving DecidableEq, Repr, BEq

inductive SectorFinancieroArt27 where
  | bancoOCorporacionPublica
  | bancoPrivadoMultipleOEspecializado
  | almacenCasaCambioHipotecaria
  | administradoraTarjetasCredito
  | transporteDinero
  | cooperativaAhorroCreditoSEPS
  | cajaMutualistaSEPS
  | aseguradoraReaseguradoraVida
  | entidadNoFinancieraCreditoSobreLimiteJPRF
  | participanteSistemaNacionalPagos
  | arrendamientoFinancieroLeasing
  | remesadoraSTDV
  | bolsaOCasaValores
  | administradoraFondosFideicomisos
  | factoringRiesgoUAFE
  deriving DecidableEq, Repr, BEq

inductive SectorNoFinancieroArt28 where
  | inmobiliaria
  | construccion
  | vehiculosMaquinariaNavesBlindaje
  | fundacionONG
  | organizacionPoliticaCNE
  | metalesPiedrasPreciosas
  | notario
  | registradorPropiedad
  | registradorMercantil
  | abogadoContadorMandante
  | proveedorSocietarioFideicomiso
  | fiduciarioExpreso
  | clubFutbolProfesionalSerieAoB
  deriving DecidableEq, Repr, BEq

inductive ActoNotarialArt29 where
  | compraventaOPromesaOHipotecaInmueble
  | permutaConInmueble
  | conformacionOReestructuracionSocietaria
  | contratoFiduciario
  | consorcio
  | donacionOCesionDerechos
  | compraventaVehiculoOMaquinaria
  | otroActoNoListado
  deriving DecidableEq, Repr, BEq

inductive NivelRiesgoArt37 where
  | bajo
  | medio
  | alto
  deriving DecidableEq, Repr, BEq

inductive NivelDiligenciaArt41 where
  | simplificada
  | normal
  | reforzada
  deriving DecidableEq, Repr, BEq

inductive ActividadIntensificadaArt50 where
  | juezSistemaJudicial
  | fiscal
  | defensorPublico
  | mandoMilitarOPolicialActivo
  | directorOGuiaJefePenitenciario
  | jefaturaAduanaAeropuertoPuerto
  | dignatarioEleccionPopular
  | contratistaEstado
  | jerarquicoRecursosNoRenovables
  | clubFutbolProfesionalLigaProOFEF
  | actividadOrdinariaSinPrioridad
  deriving DecidableEq, Repr, BEq

inductive CalificacionGAFIArt51 where
  | estandarRegular
  | bajoMonitoreoGAFI
  | altoRiesgoGAFI
  deriving DecidableEq, Repr, BEq

inductive OrganismoSupervisorArt65 where
  | superintendenciaBancos
  | superintendenciaEPS
  | superintendenciaCompaniasVS
  | consejoJudicatura
  | consejoNacionalElectoral
  | tribunalContenciosoElectoral
  | dinarp
  | uafeResidual
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoSupervisadoArt65 where
  | bancoOCasaCambioOTransporteOPagoOPSAV
  | cooperativaOMutualistaOEntidadEPS
  | aseguradoraOBolsaOInmobiliariaOConstructoraOMetales
  | notarioPublico
  | organizacionPolitica
  | registradorPropiedadOMercantil
  | otroSujetoNoFinancieroSinEnte
  deriving DecidableEq, Repr, BEq

inductive EntidadPublicaUCAArt76 where
  | sb | scvs | seps | sri | senae | fge | policiaNacional | cne | cj | dinarp | sercop
  | otraEntidadPublica
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt78 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive RegimenSancionadorArt82 where
  | comfOrganismoControl
  | uafeLeyAntilavado
  | supletorioLeyAntilavado
  | tceOrganizacionPolitica
  deriving DecidableEq, Repr, BEq

inductive CriterioBeneficiarioFinalArt92 where
  | participacionCapitalDirectaOIndirecta
  | controlPorOtrosMedios
  | funcionarioMayorRangoGerencial
  | intervinienteFideicomisoOEstructura
  deriving DecidableEq, Repr, BEq

inductive ModalidadAuditoriaCGE where
  | forensePreventivaVinculante
  | forenseDetectivaIndiciosPenales
  | informaticaRecursosPublicos
  | examenEspecialParaisosFiscales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt17_3Indicios : FormalisationBoundary :=
  { unidadId := "art-17-3"
  , conceptoIndeterminado :=
      "Indicios objetivos, graves y verificables que evidencien una operación sospechosa y proporcionalidad de la inmovilización"
  , motivoAbstencion :=
      "La suficiencia probatoria de los indicios y su proporcionalidad cautelar dependen de valoración técnica de inteligencia y control judicial en 8 días; solo los topes de monto, 72 horas, 8 días y 5 días son deterministas."
  , autoridadInterprete :=
      "UAFE y Juez de la Unidad Especializada para el Juzgamiento de Delitos de Corrupción y Crimen Organizado"
  }

def fronteraArt34AdecuacionPrograma : FormalisationBoundary :=
  { unidadId := "art-34"
  , conceptoIndeterminado :=
      "Programa adecuado a la actividad económica, tamaño, estructura y complejidad de las operaciones"
  , motivoAbstencion :=
      "La suficiencia organizativa y eficacia en auditoría externa de un programa ALA/CFT requiere juicio supervisor sectorial."
  , autoridadInterprete :=
      "Ente supervisor competente y UAFE"
  }

def fronteraArt42Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-42"
  , conceptoIndeterminado :=
      "Medidas de mitigación proporcionales a los riesgos identificados"
  , motivoAbstencion :=
      "La proporcionalidad material entre perfil de riesgo y controles internos depende de evaluación basada en riesgo sectorial."
  , autoridadInterprete :=
      "Sujeto obligado bajo supervisión del ente de control o UAFE"
  }

def fronteraArt49MedidasRazonablesPEP : FormalisationBoundary :=
  { unidadId := "art-49"
  , conceptoIndeterminado :=
      "Medidas razonables para establecer el origen del patrimonio y de los fondos de la PEP"
  , motivoAbstencion :=
      "La razonabilidad de las verificaciones patrimoniales sobre PEP varía según jurisdicción, cargo y riesgo."
  , autoridadInterprete :=
      "Alta gerencia del sujeto obligado y UAFE / supervisor"
  }

def fronteraArt69FrecuenciaEBR : FormalisationBoundary :=
  { unidadId := "art-69"
  , conceptoIndeterminado :=
      "Frecuencia y lineamientos de visitas in situ y extra situ según el perfil de riesgo"
  , motivoAbstencion :=
      "La cadencia de inspecciones depende de la matriz sectorial de riesgo de cada supervisor."
  , autoridadInterprete :=
      "Entidades supervisoras del Art. 65 y UAFE"
  }

def fronteraArt72RecursosSuficientes : FormalisationBoundary :=
  { unidadId := "art-72"
  , conceptoIndeterminado :=
      "Estructura adecuada con recursos suficientes para ejercer vigilancia, control y supervisión"
  , motivoAbstencion :=
      "Estándar organizativo presupuestario sin umbral numérico fijo en la ley."
  , autoridadInterprete :=
      "Entes de supervisión y ente rector de finanzas públicas"
  }

def fronteraArt83Graduacion : FormalisationBoundary :=
  { unidadId := "art-83"
  , conceptoIndeterminado :=
      "Graduación discrecional de la multa dentro de cada banda según gravedad, perjuicio y reincidencia"
  , motivoAbstencion :=
      "La ubicación exacta dentro de los intervalos de SBU (1–10, 11–20, 21–40) se difiere al reglamento y ponderación sancionadora."
  , autoridadInterprete :=
      "UAFE, organismos de control o Tribunal Contencioso Electoral"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3
def esAplicableEnTerritorioNacionalArt3 (enTerritorioEcuatoriano : Bool) : Bool :=
  enTerritorioEcuatoriano

-- Art. 4 (Definiciones y fronteras exactas)
def maxGradoConsanguinidadPEPArt4 : Nat := 4
def maxGradoAfinidadPEPArt4 : Nat := 2

def esFamiliarPEPArt4 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadPEPArt4) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadPEPArt4)

def esBancoPantallaArt4
    (tienePresenciaFisicaReal afiliadoGrupoSupervisionConsolidada : Bool) : Bool :=
  !(tienePresenciaFisicaReal && afiliadoGrupoSupervisionConsolidada)

def tituloAlPortadorValidoArt4 (autorizadoExpresamentePorLey : Bool) : Bool :=
  autorizadoExpresamentePorLey

def esConceptoDefinidoArt4 (c : ConceptoGlosarioArt4) : Bool :=
  match c with
  | .activoVirtual => true
  | .actoTerrorista => true
  | .bancoPantalla => true
  | .beneficiarioFinal => true
  | .contraparte => true
  | .debidaDiligencia => true
  | .debidaDiligenciaReforzada => true
  | .declaracionFalsa => true
  | .enfoqueBasadoRiesgos => true
  | .personaExpuestaPoliticamente => true
  | .proveedorServiciosActivosVirtuales => true
  | .reporteOperacionSospechosa => true
  | .sancionesFinancierasDirigidas => true
  | .instrumentoNegociablePortador => true

-- Art. 5 y Art. 6 (Junta de Política y Regulación Financiera)
def rectorPrevencionFinancieraArt5 (sectorCrediticioSegurosValoresSaludPrepagada : Bool) : Bool :=
  sectorCrediticioSegurosValoresSaludPrepagada

def ejerceAtribucionJPRFArt6
    (disenaPoliticas emiteMedidasResuelveConsultas requiereInformes : Bool) : Bool :=
  disenaPoliticas || emiteMedidasResuelveConsultas || requiereInformes

-- Art. 7, Art. 9, Art. 10, Art. 11, Art. 12, Art. 13, Art. 14, Art. 15 (CONCLAFT)
def naturalezaCONCLAFTArt7 (conformadoEntidadesPublicas : Bool) : Bool :=
  conformadoEntidadesPublicas

def numeroMiembrosCONCLAFTArt9 : Nat := 9

def esMiembroTitularCONCLAFTArt9 (m : MiembroCONCLAFT) : Bool :=
  match m with
  | .invitadoConVozSinVoto => false
  | _ => true

def tieneDerechoVotoCONCLAFTArt9 (m : MiembroCONCLAFT) : Bool :=
  esMiembroTitularCONCLAFTArt9 m

def atribucionCONCLAFTArt10
    (coordinaENR apruebaPlanNacional coordinaSancionesONU : Bool) : Bool :=
  coordinaENR || apruebaPlanNacional || coordinaSancionesONU

def atribucionPresidenteCONCLAFTArt11 (esDelegadoPresidenteRepublica : Bool) : Bool :=
  esDelegadoPresidenteRepublica

def atribucionSecretarioCONCLAFTArt12 (esDirectorGeneralUAFE : Bool) : Bool :=
  esDirectorGeneralUAFE

def minMiembrosExtraordinariaArt13 : Nat := numeroMiembrosCONCLAFTArt9 / 3
def quorumInstalacionCONCLAFTValorArt13 : Nat := (numeroMiembrosCONCLAFTArt9 / 2) + 1

def solicitudExtraordinariaValidaArt13
    (solicitadaPorPresidente : Bool) (miembrosSolicitantes : Nat) : Bool :=
  solicitadaPorPresidente || decide (miembrosSolicitantes ≥ minMiembrosExtraordinariaArt13)

def quorumInstalacionCONCLAFTArt13 (miembrosAsistentes : Nat) : Bool :=
  decide (miembrosAsistentes ≥ quorumInstalacionCONCLAFTValorArt13)

def sesionOrdinariaMensualCumplidaArt13 (sesionesMes : Nat) : Bool :=
  decide (sesionesMes ≥ 1)

def decisionAprobadaCONCLAFTArt14
    (votosAFavor votosEnContra : Nat) (votoDirimentePresidenteAFavor : Bool) : Bool :=
  if votosAFavor > votosEnContra then true
  else if votosAFavor == votosEnContra then votoDirimentePresidenteAFavor
  else false

def comiteEspecializadoValidoArt15 (ejecutaPlanNacional presentaInformesCONCLAFT : Bool) : Bool :=
  ejecutaPlanNacional && presentaInformesCONCLAFT

-- Art. 16, Art. 17, Art. 18, Art. 21 (UAFE)
def naturalezaUAFEArt16
    (autonomiaOperativaAdminFinCoactiva adscritaSistemaInteligencia : Bool) : Bool :=
  autonomiaOperativaAdminFinCoactiva && adscritaSistemaInteligencia

def atribucionUAFEArt17
    (inteligenciaOperativaOEstrategica recepcionROS supervisionResidual sancionarIncumplimiento : Bool) : Bool :=
  inteligenciaOperativaOEstrategica || recepcionROS || supervisionResidual || sancionarIncumplimiento

def uafeDefineFormatoReportesArt18 (medianteResolucion : Bool) : Bool :=
  medianteResolucion

def atribucionDirectorUAFEArt21 (representacionLegal informeAnualAsamblea : Bool) : Bool :=
  representacionLegal || informeAnualAsamblea

-- Art. 17.2 (Análisis financiero/económico a altas autoridades Ejecutiva y familiares)
def maxGradoConsanguinidadAnalisisArt17_2 : Nat := 2
def maxGradoAfinidadAnalisisArt17_2 : Nat := 2

def cargoElegibleAnalisisArt17_2 (c : CargoAnalisisArt17_2) : Bool :=
  match c with
  | .otroServidor => false
  | _ => true

def familiarElegibleAnalisisArt17_2 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadAnalisisArt17_2) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadAnalisisArt17_2)

def procedeAnalisisUAFEArt17_2
    (peticionDeParte : Bool)
    (cargoElegible : Bool)
    (yaAnalizadoMismoPeriodo : Bool) : Bool :=
  peticionDeParte && cargoElegible && !yaAnalizadoMismoPeriodo

-- Art. 17.3 (Inmovilización cautelar inmediata de fondos)
def plazoEjecucionInmovilizacionHorasArt17_3 : Horas := ⟨72⟩
def vigenciaMaximaInmovilizacionDiasArt17_3 : Dias := ⟨8⟩
def plazoTrasladoBCEInmovilizacionDiasArt17_3 : Dias := ⟨5⟩

def montoInmovilizacionAcotadoArt17_3
    (montoTransaccionSospechosa saldoDisponible : CentavosUSD) : CentavosUSD :=
  ⟨min montoTransaccionSospechosa.valor saldoDisponible.valor⟩

def ejecucionEntidadEnPlazoArt17_3 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoEjecucionInmovilizacionHorasArt17_3.valor)

def vigenciaInmovilizacionEnPlazoArt17_3 (diasVigencia : Dias) (ratificadaPorJuez : Bool) : Bool :=
  ratificadaPorJuez || decide (diasVigencia.valor ≤ vigenciaMaximaInmovilizacionDiasArt17_3.valor)

def trasladoBCEEnPlazoArt17_3
    (ratificadaPorJuez instruccionFiscalIniciada : Bool) (diasTranscurridos : Dias) : Bool :=
  ratificadaPorJuez && instruccionFiscalIniciada &&
  decide (diasTranscurridos.valor ≤ plazoTrasladoBCEInmovilizacionDiasArt17_3.valor)

-- Art. 19 (Entrega de información adicional a UAFE: 10 días + prórroga hasta 5 días)
def terminoBaseInfoAdicionalArt19 : Dias := ⟨10⟩
def prorrogaMaximaInfoAdicionalArt19 : Dias := ⟨5⟩

def plazoEfectivoInfoAdicionalArt19 (prorrogaConcedida : Bool) (diasProrroga : Dias) : Dias :=
  if prorrogaConcedida then
    ⟨terminoBaseInfoAdicionalArt19.valor + min diasProrroga.valor prorrogaMaximaInfoAdicionalArt19.valor⟩
  else terminoBaseInfoAdicionalArt19

def entregaInfoAdicionalEnTerminoArt19
    (diasTranscurridos : Dias) (prorrogaConcedida : Bool) (diasProrroga : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ (plazoEfectivoInfoAdicionalArt19 prorrogaConcedida diasProrroga).valor)

-- Art. 22, Art. 23, Art. 23.1, Art. 23.2, Art. 23.3 (Seguridad y reserva de información)
def esInformacionReservadaUAFEArt22 (esROSOBaseDatosUAFE : Bool) : Bool :=
  esROSOBaseDatosUAFE

def deberSecretoPostCeseAniosArt23 : Anios := ⟨10⟩

def vigenteDeberSecretoArt23 (aniosDesdeCese : Anios) : Bool :=
  decide (aniosDesdeCese.valor ≤ deberSecretoPostCeseAniosArt23.valor)

def comparecenciaAnalistaProtegidaArt23_1
    (videoconferenciaDistorsionImagenYVoz contradiccionPorJuezOFiscal : Bool) : Bool :=
  videoconferenciaDistorsionImagenYVoz && contradiccionPorJuezOFiscal

def certificacionCorrespondenciaROIIValidaArt23_2 (emitidaPorMaximaAutoridadUAFE : Bool) : Bool :=
  emitidaPorMaximaAutoridadUAFE

def identidadProtegidaArt23_3 (analistaUAFE oficialCumplimientoOPersonalROS : Bool) : Bool :=
  analistaUAFE || oficialCumplimientoOPersonalROS

-- Art. 24 y Art. 25 (Cooperación nacional e internacional)
def intercambioInformacionPermitidoArt24 (enAmbitoCompetencias finesPrevencionOPersecucion : Bool) : Bool :=
  enAmbitoCompetencias && finesPrevencionOPersecucion

def cooperacionInternacionalProcedeArt25 (existeConvenioRatificado principioReciprocidad : Bool) : Bool :=
  existeConvenioRatificado || principioReciprocidad

-- Art. 26, Art. 27, Art. 28, Art. 31, Art. 32 (Sujetos obligados)
def categoriaSujetoObligadoArt26 (esFinanciero esPSAV : Bool) : CategoriaSujetoObligado :=
  if esFinanciero then .financiero
  else if esPSAV then .proveedorActivosVirtuales
  else .noFinanciero

def esSujetoObligadoFinancieroArt27 (_s : SectorFinancieroArt27) : Bool :=
  true

def esSujetoObligadoNoFinancieroArt28 (s : SectorNoFinancieroArt28) (enTransaccionDesignada : Bool) : Bool :=
  match s with
  | .abogadoContadorMandante => enTransaccionDesignada
  | .proveedorSocietarioFideicomiso => enTransaccionDesignada
  | _ => true

def esProveedorActivosVirtualesArt31
    (intercambioTransferenciaCustodiaOServiciosEmision : Bool) : Bool :=
  intercambioTransferenciaCustodiaOServiciosEmision

def resolucionIncorporacionExclusionValidaArt32
    (resolucionMotivadaUAFE informeAnalisisRiesgos : Bool) : Bool :=
  resolucionMotivadaUAFE && informeAnalisisRiesgos

-- Art. 29 y Art. 30 (Notarios, abogados y contadores)
def umbralIdentificacionPagoNotarialArt29 : DolaresUSD := ⟨10000⟩

def notarioDebeIdentificarFormaPagoArt29 (acto : ActoNotarialArt29) (cuantia : DolaresUSD) : Bool :=
  match acto with
  | .otroActoNoListado => false
  | _ => decide (cuantia.valor ≥ umbralIdentificacionPagoNotarialArt29.valor)

def abogadoContadorDebeReportarArt30
    (actuaEnCalidadMandante sospechaOperacion sujetaSecretoProfesional : Bool) : Bool :=
  actuaEnCalidadMandante && sospechaOperacion && !sujetaSecretoProfesional

-- Art. 33 (Prohibición de uso de efectivo y piedras/metales preciosos >= USD 10.000)
def umbralProhibicionEfectivoArt33 : DolaresUSD := ⟨10000⟩

def pagoEfectivoProhibidoArt33 (montoTransaccion : DolaresUSD) (enEfectivoOMetalesPreciosos : Bool) : Bool :=
  enEfectivoOMetalesPreciosos && decide (montoTransaccion.valor ≥ umbralProhibicionEfectivoArt33.valor)

-- Art. 34, Art. 35, Art. 36, Art. 37, Art. 38, Art. 39, Art. 40 (Programa y metodología EBR)
def programaCumplimientoValidoArt34
    (validadoSupervisor oficialGerencial controlIndependiente : Bool) : Bool :=
  validadoSupervisor && oficialGerencial && controlIndependiente

def aplicaProgramaGrupoArt35 (participacionMayoritaria : Bool) : Bool :=
  participacionMayoritaria

def metodologiaEtapasCompletasArt36
    (identificacion evaluacion monitoreo administracion mitigacion : Bool) : Bool :=
  identificacion && evaluacion && monitoreo && administracion && mitigacion

def metodologiaFactoresCompletaArt37
    (clientes productos geografia canales transaccionalidad listasCSNU : Bool) : Bool :=
  clientes && productos && geografia && canales && transaccionalidad && listasCSNU

def lanzamientoProductoPermitidoArt38 (evaluacionRiesgoPreviaRealizada : Bool) : Bool :=
  evaluacionRiesgoPreviaRealizada

def periodicidadMaximaActualizacionRiesgosAniosArt39 : Anios := ⟨1⟩

def riesgosActualizadosEnPlazoArt39 (aniosDesdeUltimaActualizacion : Anios) : Bool :=
  decide (aniosDesdeUltimaActualizacion.valor ≤ periodicidadMaximaActualizacionRiesgosAniosArt39.valor)

def medidasSimplificadasPermitidasArt40 (riesgo : NivelRiesgoArt37) (existeSospecha : Bool) : Bool :=
  if existeSospecha then false
  else match riesgo with
    | .bajo => true
    | _ => false

-- Art. 41, Art. 42, Art. 43, Art. 44, Art. 45, Art. 46, Art. 47, Art. 48, Art. 48.1 (Debida diligencia)
def nivelDebidaDiligenciaRequeridoArt41 (riesgo : NivelRiesgoArt37) (existeSospecha : Bool) : NivelDiligenciaArt41 :=
  if existeSospecha then .reforzada
  else match riesgo with
    | .bajo => .simplificada
    | .medio => .normal
    | .alto => .reforzada

def gestionRiesgoInstitucionalArt42 (evaluoRiesgos aplicaMitigacionProporcional : Bool) : Bool :=
  evaluoRiesgos && aplicaMitigacionProporcional

def debidaDiligenciaMinimaCompletaArt43
    (identidadCliente representacion beneficiarioFinal propositoOrigen monitoreoContinuo : Bool) : Bool :=
  identidadCliente && representacion && beneficiarioFinal && propositoOrigen && monitoreoContinuo

def debidaDiligenciaPJCompletaArt44
    (nombreYPruebaExistencia potestadesAltaGerencia estructuraAccionariaControl : Bool) : Bool :=
  nombreYPruebaExistencia && potestadesAltaGerencia && estructuraAccionariaControl

def terminoVerificacionPosteriorBaseArt45 : Dias := ⟨5⟩
def prorrogaVerificacionPosteriorArt45 : Dias := ⟨3⟩

def verificacionPosteriorPermitidaArt45
    (esencialNoInterrumpir riesgosBajoControl : Bool) : Bool :=
  esencialNoInterrumpir && riesgosBajoControl

def plazoEfectivoVerificacionArt45 (prorrogaUAFE : Bool) (diasProrroga : Dias) : Dias :=
  if prorrogaUAFE then
    ⟨terminoVerificacionPosteriorBaseArt45.valor + min diasProrroga.valor prorrogaVerificacionPosteriorArt45.valor⟩
  else terminoVerificacionPosteriorBaseArt45

def verificacionEnPlazoArt45
    (diasDesdeRelacion : Dias) (prorrogaUAFE : Bool) (diasProrroga : Dias) : Bool :=
  decide (diasDesdeRelacion.valor ≤ (plazoEfectivoVerificacionArt45 prorrogaUAFE diasProrroga).valor)

def debidaDiligenciaReforzadaValidaArt46
    (monitoreaTransacciones perfilRiesgo origenFondos : Bool) : Bool :=
  monitoreaTransacciones && perfilRiesgo && origenFondos

inductive AccionIncumplimientoDDCArt47 where
  | noIniciarRelacionNiTransaccion
  | terminarRelacionYReportarROS
  | continuarRelacionNormal
  deriving DecidableEq, Repr, BEq

def accionAnteFalloDebidaDiligenciaArt47
    (cumpleDDC relacionYaIniciada : Bool) : AccionIncumplimientoDDCArt47 :=
  if cumpleDDC then .continuarRelacionNormal
  else if relacionYaIniciada then .terminarRelacionYReportarROS
  else .noIniciarRelacionNiTransaccion

def plazoConservacionRegistrosAniosArt48 : Anios := ⟨10⟩

def conservacionRegistrosCumplidaArt48 (aniosConservacion : Anios) : Bool :=
  decide (aniosConservacion.valor ≥ plazoConservacionRegistrosAniosArt48.valor)

def plazoTransferenciaCustodiaBCEArt48_1 : Dias := ⟨5⟩

def transferenciaCustodiaBCEEnPlazoArt48_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoTransferenciaCustodiaBCEArt48_1.valor)

def procedeTransferenciaJudicialArt48_1
    (peticionFiscal audienciaCargos origenLicitoJustificado : Bool) : Bool :=
  peticionFiscal && audienciaCargos && !origenLicitoJustificado

-- Art. 49, Art. 50, Art. 51, Art. 52, Art. 53, Art. 54, Art. 55, Art. 55.1
def debidaDiligenciaPEPValidaArt49
    (esPEPExtranjeraOMayorRiesgo aprobacionAltaGerencia medidasOrigenFondos monitoreoIntensificado : Bool) : Bool :=
  if !esPEPExtranjeraOMayorRiesgo then true
  else aprobacionAltaGerencia && medidasOrigenFondos && monitoreoIntensificado

def negacionServicioSoloPorPEPPermitidaArt49 (_esPEP : Bool) : Bool :=
  false

def requiereDiligenciaIntensificadaArt50 (act : ActividadIntensificadaArt50) : Bool :=
  match act with
  | .actividadOrdinariaSinPrioridad => false
  | _ => true

def diligenciaPaisGAFIArt51 (calif : CalificacionGAFIArt51) : NivelDiligenciaArt41 :=
  match calif with
  | .altoRiesgoGAFI => .reforzada
  | .bajoMonitoreoGAFI => .normal
  | .estandarRegular => .normal

def plazoConservacionTravelRuleAniosArt52 : Anios := ⟨10⟩

def transferenciaCumpleTravelRuleArt52
    (infoOriginador infoBeneficiario numeroReferencia : Bool) (aniosConservacion : Anios) : Bool :=
  infoOriginador && infoBeneficiario && numeroReferencia &&
  decide (aniosConservacion.valor ≥ plazoConservacionTravelRuleAniosArt52.valor)

def dependenciaTerceroPermitidaArt53
    (obtencionInmediata copiasSinDemora terceroReguladoSupervisado evaluoRiesgoPais terceroEnAltoRiesgoGAFI : Bool) : Bool :=
  obtencionInmediata && copiasSinDemora && terceroReguladoSupervisado && evaluoRiesgoPais && !terceroEnAltoRiesgoGAFI

def responsabilidadEximidaPorTerceroArt53 (_dependeDeTercero : Bool) : Bool :=
  false

def tercerizacionProveedorValidaArt54
    (limitadoADDC autorizacionEscritaCliente garantizaConfidencialidad : Bool) : Bool :=
  limitadoADDC && autorizacionEscritaCliente && garantizaConfidencialidad

def monitoreoListasONUArt55 (sujetoAutoridadOConclaft : Bool) : Bool :=
  sujetoAutoridadOConclaft

def plazoHerramientaEstandarUnicoDiasArt55_1 : Dias := ⟨180⟩

def herramientaReporteEnPlazoArt55_1 (diasDesarrollo : Dias) : Bool :=
  decide (diasDesarrollo.valor ≤ plazoHerramientaEstandarUnicoDiasArt55_1.valor)

-- Art. 56, Art. 57, Art. 58, Art. 59 (Reportes a la UAFE)
def terminoActualizacionRegistroUAFEArt56 : Dias := ⟨15⟩

def actualizacionCodigoUAFEEnTerminoArt56 (diasDesdeModificacion : Dias) : Bool :=
  decide (diasDesdeModificacion.valor ≤ terminoActualizacionRegistroUAFEArt56.valor)

def terminoBaseROSArt57 : Dias := ⟨5⟩
def prorrogaMaximaROSArt57 : Dias := ⟨3⟩

def plazoEfectivoROSArt57 (prorrogaUAFE : Bool) (diasProrroga : Dias) : Dias :=
  if prorrogaUAFE then
    ⟨terminoBaseROSArt57.valor + min diasProrroga.valor prorrogaMaximaROSArt57.valor⟩
  else terminoBaseROSArt57

def rosEnTerminoArt57
    (diasDesdeConocimiento : Dias) (prorrogaUAFE : Bool) (diasProrroga : Dias) : Bool :=
  decide (diasDesdeConocimiento.valor ≤ (plazoEfectivoROSArt57 prorrogaUAFE diasProrroga).valor)

def umbralRESUDefectoArt58 : DolaresUSD := ⟨10000⟩
def plazoBaseMensualRESUArt58 : Dias := ⟨15⟩
def prorrogaMaximaRESUArt58 : Dias := ⟨3⟩

def requiereReporteRESUArt58
    (montoIndividual montoAcumuladoMes : DolaresUSD) (umbralSectorialUAFE : Option DolaresUSD) : Bool :=
  let umbral := match umbralSectorialUAFE with
    | some u => min u.valor umbralRESUDefectoArt58.valor
    | none => umbralRESUDefectoArt58.valor
  decide (montoIndividual.valor ≥ umbral || montoAcumuladoMes.valor ≥ umbral)

def plazoEfectivoRESUArt58
    (solicitudEnPlazoInicial prorrogaConcedida : Bool) (diasProrroga : Dias) : Dias :=
  if solicitudEnPlazoInicial && prorrogaConcedida then
    ⟨plazoBaseMensualRESUArt58.valor + min diasProrroga.valor prorrogaMaximaRESUArt58.valor⟩
  else plazoBaseMensualRESUArt58

def resuEnTerminoArt58
    (diaDelMes : Dias) (solicitudEnPlazoInicial prorrogaConcedida : Bool) (diasProrroga : Dias) : Bool :=
  decide (diaDelMes.valor ≥ 1 &&
    diaDelMes.valor ≤ (plazoEfectivoRESUArt58 solicitudEnPlazoInicial prorrogaConcedida diasProrroga).valor)

def terminoReporteNegativoArt59 : Dias := ⟨10⟩

def reporteNegativoEnTerminoArt59 (diasPosterioresFinMes : Dias) : Bool :=
  decide (diasPosterioresFinMes.valor ≥ 1 &&
    diasPosterioresFinMes.valor ≤ terminoReporteNegativoArt59.valor)

-- Art. 60, Art. 61, Art. 62, Art. 63 (Prohibiciones y exención)
def cuentaPermitidaArt60 (esNominativa : Bool) : Bool :=
  esNominativa

def corresponsaliaPermitidaArt61 (esBancoPantalla : Bool) : Bool :=
  !esBancoPantalla

def comunicacionPermitidaArt62 (revelaROSORevisionATercero : Bool) : Bool :=
  !revelaROSORevisionATercero

def exentoResponsabilidadPorReporteArt63 (enCumplimientoDeLey : Bool) : Bool :=
  enCumplimientoDeLey

-- Art. 64 a Art. 76 (Supervisión y Unidades Complementarias Antilavado)
def sujetoHabilitadoSupervisionArt64 (licenciaORegistroVigente sujetoASupervisionEBR : Bool) : Bool :=
  licenciaORegistroVigente && sujetoASupervisionEBR

def supervisorCompetenteArt65 (t : TipoSujetoSupervisadoArt65) : OrganismoSupervisorArt65 :=
  match t with
  | .bancoOCasaCambioOTransporteOPagoOPSAV => .superintendenciaBancos
  | .cooperativaOMutualistaOEntidadEPS => .superintendenciaEPS
  | .aseguradoraOBolsaOInmobiliariaOConstructoraOMetales => .superintendenciaCompaniasVS
  | .notarioPublico => .consejoJudicatura
  | .organizacionPolitica => .consejoNacionalElectoral
  | .registradorPropiedadOMercantil => .dinarp
  | .otroSujetoNoFinancieroSinEnte => .uafeResidual

def autoridadSancionadoraArt66
    (supervisor : OrganismoSupervisorArt65) (esIncumplimientoReportes : Bool) : OrganismoSupervisorArt65 :=
  if esIncumplimientoReportes then .uafeResidual
  else match supervisor with
    | .consejoNacionalElectoral => .tribunalContenciosoElectoral
    | _ => supervisor

def registroBeneficiarioSujetoArt67 (registradoAnteSupervisor : Bool) : Bool :=
  registradoAnteSupervisor

def supervisionEBRCompletaArt68 (riesgoNacional riesgoSectorial perfilSujeto : Bool) : Bool :=
  riesgoNacional && riesgoSectorial && perfilSujeto

def planSupervisionValidoArt69 (inspeccionesInSituExtraSituSegunEBR : Bool) : Bool :=
  inspeccionesInSituExtraSituSegunEBR

def tipoSupervisionGrupoArt70 (masDeUnSupervisor : Bool) : String :=
  if masDeUnSupervisor then "conjunta_y_consolidada" else "consolidada"

def supervisionFocalizadaUAFEArt71 (enfoqueBasadoEnRiesgos : Bool) : Bool :=
  enfoqueBasadoEnRiesgos

def estructuraSupervisorSuficienteArt72 (recursosSuficientesDisponibles : Bool) : Bool :=
  recursosSuficientesDisponibles

def informeTecnicoCumplimientoROSArt73 (espontaneoOASolicitudSupervisor : Bool) : Bool :=
  espontaneoOASolicitudSupervisor

def notificacionInmediataSupervisorUAFEArt74 (operacionIrregularOSospechosa : Bool) : Bool :=
  operacionIrregularOSospechosa

def convenioSupervisorReciprocidadArt75 (reciprocidadYConfidencialidad : Bool) : Bool :=
  reciprocidadYConfidencialidad

def requiereUnidadComplementariaArt76 (e : EntidadPublicaUCAArt76) (solicitadaPorUAFE : Bool) : Bool :=
  match e with
  | .otraEntidadPublica => solicitadaPorUAFE
  | _ => true

-- Art. 77 a Art. 83 (Infracciones y sanciones administrativas)
def sujetoPasivoSancionArt77 (sujetoObligadoOOficialOEmpleado : Bool) : Bool :=
  sujetoObligadoOOficialOEmpleado

def clasificacionInfraccionArt78 (g : GravedadInfraccionArt78) : Nat :=
  match g with
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

def multaLeveMinSBUArt79 : SBU := ⟨1⟩
def multaLeveMaxSBUArt79 : SBU := ⟨10⟩

def rangoMultaLeveArt79 : SBU × SBU := (multaLeveMinSBUArt79, multaLeveMaxSBUArt79)

def multaEnRangoLeveArt79 (m : SBU) : Bool :=
  decide (multaLeveMinSBUArt79.cantidad ≤ m.cantidad && m.cantidad ≤ multaLeveMaxSBUArt79.cantidad)

def multaGraveMinSBUArt80 : SBU := ⟨11⟩
def multaGraveMaxSBUArt80 : SBU := ⟨20⟩
def ventanaReiteracionLeveAniosArt80 : Anios := ⟨1⟩

def agravaReincidenciaLeveArt80 (reiteraMismaLeve : Bool) (aniosTranscurridos : Anios) : GravedadInfraccionArt78 :=
  if reiteraMismaLeve && decide (aniosTranscurridos.valor ≤ ventanaReiteracionLeveAniosArt80.valor) then
    .grave
  else .leve

def multaEnRangoGraveArt80 (m : SBU) : Bool :=
  decide (multaGraveMinSBUArt80.cantidad ≤ m.cantidad && m.cantidad ≤ multaGraveMaxSBUArt80.cantidad)

def multaMuyGraveMinSBUArt81 : SBU := ⟨21⟩
def multaMuyGraveMaxSBUArt81 : SBU := ⟨40⟩
def terminoCorreccionValidacionArt81 : Dias := ⟨3⟩

def correccionValidacionEnTerminoArt81 (diasCorreccion : Dias) : Bool :=
  decide (diasCorreccion.valor ≤ terminoCorreccionValidacionArt81.valor)

def multaEnRangoMuyGraveArt81 (m : SBU) : Bool :=
  decide (multaMuyGraveMinSBUArt81.cantidad ≤ m.cantidad && m.cantidad ≤ multaMuyGraveMaxSBUArt81.cantidad)

def multaEnRangoPorGravedad (g : GravedadInfraccionArt78) (m : SBU) : Bool :=
  match g with
  | .leve => multaEnRangoLeveArt79 m
  | .grave => multaEnRangoGraveArt80 m
  | .muyGrave => multaEnRangoMuyGraveArt81 m

def regimenYSancionadorArt82
    (supervisor : OrganismoSupervisorArt65)
    (relacionadoRegistroOReporte : Bool)
    (existeSancionEspecificaCOMF : Bool) : RegimenSancionadorArt82 :=
  if relacionadoRegistroOReporte then .uafeLeyAntilavado
  else match supervisor with
    | .consejoNacionalElectoral => .tceOrganizacionPolitica
    | .superintendenciaBancos => if existeSancionEspecificaCOMF then .comfOrganismoControl else .supletorioLeyAntilavado
    | .superintendenciaCompaniasVS => if existeSancionEspecificaCOMF then .comfOrganismoControl else .supletorioLeyAntilavado
    | .superintendenciaEPS => if existeSancionEspecificaCOMF then .comfOrganismoControl else .supletorioLeyAntilavado
    | _ => .uafeLeyAntilavado

def graduacionSancionArt83 (gravedad perjuicio reincidencia : Nat) : Nat :=
  gravedad + perjuicio + reincidencia

-- Art. 84 a Art. 90 (Transporte transfronterizo de bienes y dinero en efectivo)
def umbralDeclaracionAduaneraArt84 : DolaresUSD := ⟨10000⟩

def requiereDeclaracionAduaneraArt84 (valorTransportado : DolaresUSD) : Bool :=
  decide (valorTransportado.valor ≥ umbralDeclaracionAduaneraArt84.valor)

def autoridadControlFronterizoArt85 (esSENAEPoliciaOMigracion : Bool) : Bool :=
  esSENAEPoliciaOMigracion

def procedeRequerimientoOrigenFronteraArt86 (declaracionFalsaOAusente : Bool) : Bool :=
  declaracionFalsaOAusente

def tasaMultaAduaneraPrimeraArt87 : PuntosBase := ⟨3000⟩
def tasaMultaAduaneraReincidenciaArt88 : PuntosBase := ⟨5000⟩

def multaAduaneraPrimeraVezArt87 (valorNoDeclaradoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorNoDeclaradoCentavos.valor tasaMultaAduaneraPrimeraArt87⟩

def multaAduaneraReincidenciaArt88 (valorNoDeclaradoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorNoDeclaradoCentavos.valor tasaMultaAduaneraReincidenciaArt88⟩

def multaAduaneraArt87_88 (valorNoDeclaradoCentavos : CentavosUSD) (reincidente : Bool) : CentavosUSD :=
  if reincidente then multaAduaneraReincidenciaArt88 valorNoDeclaradoCentavos
  else multaAduaneraPrimeraVezArt87 valorNoDeclaradoCentavos

def notificacionSENAEA_FGEArt89 (sospechaVinculoIlicito : Bool) : Bool :=
  sospechaVinculoIlicito

def reporteSENAEA_UAFEArt90 (declaracionOIncidente : Bool) : Bool :=
  declaracionOIncidente

-- Art. 91 a Art. 94 (Beneficiario final)
def debeRegistrarBeneficiarioFinalSRIArt91 (esPersonaJuridica : Bool) : Bool :=
  esPersonaJuridica

def umbralCapitalBeneficiarioFinalArt92 : PuntosBase := ⟨1000⟩

def esBeneficiarioFinalPorCapitalArt92 (participacionBps : PuntosBase) : Bool :=
  decide (participacionBps.valor ≥ umbralCapitalBeneficiarioFinalArt92.valor)

def criterioBeneficiarioFinalArt92
    (esFideicomiso : Bool)
    (participacionBps : PuntosBase)
    (controlPorOtrosMedios : Bool) : CriterioBeneficiarioFinalArt92 :=
  if esFideicomiso then .intervinienteFideicomisoOEstructura
  else if esBeneficiarioFinalPorCapitalArt92 participacionBps then .participacionCapitalDirectaOIndirecta
  else if controlPorOtrosMedios then .controlPorOtrosMedios
  else .funcionarioMayorRangoGerencial

def terminoRectificacionBeneficiarioArt93 : Dias := ⟨10⟩
def prorrogaMaximaRectificacionArt93 : Dias := ⟨5⟩

def plazoEfectivoRectificacionArt93 (ampliado : Bool) (diasAmpliacion : Dias) : Dias :=
  if ampliado then
    ⟨terminoRectificacionBeneficiarioArt93.valor + min diasAmpliacion.valor prorrogaMaximaRectificacionArt93.valor⟩
  else terminoRectificacionBeneficiarioArt93

def rectificacionBeneficiarioEnTerminoArt93
    (diasTranscurridos : Dias) (ampliado : Bool) (diasAmpliacion : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ (plazoEfectivoRectificacionArt93 ampliado diasAmpliacion).valor)

def sriComparteBeneficiarioFinalArt94 (solicitanteEsUAFEOAutoridadCompetente : Bool) : Bool :=
  solicitanteEsUAFEOAutoridadCompetente

-- Disposiciones Generales, Transitorias, Reformatorias, Derogatoria y Final
def creacionOficinaTecnicaValidaDG2 (informePertinenciaUAFE informeFavorableMEF : Bool) : Bool :=
  informePertinenciaUAFE && informeFavorableMEF

def obligacionEntregaInfoJuntasDG3 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

def plazoReglamentoGeneralMesesDT1 : Meses := ⟨6⟩

def reglamentoGeneralEnPlazoDT1 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoReglamentoGeneralMesesDT1.valor)

def continuaReportandoDT2 (reportabaAntes nuevaResolucionUAFE : Bool) : Bool :=
  reportabaAntes && !nuevaResolucionUAFE

def plazoFormularioAduaneroDT3 : Dias := ⟨90⟩

def formularioAduaneroEnTerminoDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoFormularioAduaneroDT3.valor)

def plazoSistemaNotarialCJDT4 : Dias := ⟨120⟩

def sistemaNotarialCJEnPlazoDT4 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoSistemaNotarialCJDT4.valor)

def plazoCreacionUCAAniosDT5 : Anios := ⟨1⟩

def creacionUCAAntilavadoEnPlazoDT5 (aniosDesdeRO : Anios) : Bool :=
  decide (aniosDesdeRO.valor ≤ plazoCreacionUCAAniosDT5.valor)

def procedeLevantamientoOAccesoCSNU_DR1
    (yaNoDesignadoCSNU terceroBuenaFe gastosBasicosOExtraordinarios : Bool) : Bool :=
  yaNoDesignadoCSNU || terceroBuenaFe || gastosBasicosOExtraordinarios

def contratacionBCERegimenEspecialDR2 (coadyuvaReservaOroOPrevencionLAFT : Bool) : Bool :=
  coadyuvaReservaOroOPrevencionLAFT

def modalidadAuditoriaCGE_DR4 (m : ModalidadAuditoriaCGE) : Bool :=
  match m with
  | .forensePreventivaVinculante => true
  | .forenseDetectivaIndiciosPenales => true
  | .informaticaRecursosPublicos => true
  | .examenEspecialParaisosFiscales => true

def declaracionPatrimonialPEPCompletaDR5
    (posiciones ingresosAdicionales remuneracion beneficiarioFinal derechosRep : Bool) : Bool :=
  posiciones && ingresosAdicionales && remuneracion && beneficiarioFinal && derechosRep

def umbralIdentificacionNotarialDR6 : DolaresUSD := ⟨10000⟩
def topeEfectivoNotarialSBU_DR6 : SBU := ⟨100⟩

def notarioIdentificaPagoDR6 (cuantia : DolaresUSD) : Bool :=
  decide (cuantia.valor ≥ umbralIdentificacionNotarialDR6.valor)

def notarioProhibeEfectivoSBU_DR6 (montoDolares : DolaresUSD) (valorSBU : DolaresUSD) : Bool :=
  decide (montoDolares.valor > topeEfectivoNotarialSBU_DR6.cantidad * valorSBU.valor)

def leyAnteriorDerogadaDDU (esLey2016RO802 : Bool) : Bool :=
  esLey2016RO802

def vacatioLegisAniosDFU : Anios := ⟨1⟩

def leyVigenteDFU (aniosDesdePublicacionRO : Anios) : Bool :=
  decide (aniosDesdePublicacionRO.valor ≥ vacatioLegisAniosDFU.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 118/118
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir, detectar y combatir LA, delitos precedentes, FT y FPADM."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: instaurar organización institucional y procedimientos ALA/CFT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Orden público y observancia obligatoria en todo el territorio nacional."
    , funcionesAsociadas := ["esAplicableEnTerritorioNacionalArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Glosario legal (a–ii): activo virtual, banco pantalla, beneficiario final, familiares PEP hasta 4.º consanguinidad / 2.º afinidad, INP, ROS, STDV."
    , funcionesAsociadas := ["esFamiliarPEPArt4", "esBancoPantallaArt4", "tituloAlPortadorValidoArt4", "esConceptoDefinidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Rectoría de la Junta de Política y Regulación Financiera en prevención LA/FT en sectores bajo su competencia."
    , funcionesAsociadas := ["rectorPrevencionFinancieraArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la JPRF: políticas, medidas preventivas, absolución de consultas UAFE y requerimiento de informes."
    , funcionesAsociadas := ["ejerceAtribucionJPRFArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Creación y naturaleza del CONCLAFT como cuerpo colegiado del sector público."
    , funcionesAsociadas := ["naturalezaCONCLAFTArt7"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo del CONCLAFT respecto al diseño de políticas y Plan Nacional de Acción Estratégico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Conformación del CONCLAFT: 9 miembros titulares con derecho a voto e invitados con voz sin voto."
    , funcionesAsociadas := ["numeroMiembrosCONCLAFTArt9", "esMiembroTitularCONCLAFTArt9", "tieneDerechoVotoCONCLAFTArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y responsabilidades del CONCLAFT (a–r)."
    , funcionesAsociadas := ["atribucionCONCLAFTArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y responsabilidades del Presidente del CONCLAFT."
    , funcionesAsociadas := ["atribucionPresidenteCONCLAFTArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y responsabilidades del Secretario del CONCLAFT (DG UAFE)."
    , funcionesAsociadas := ["atribucionSecretarioCONCLAFTArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Sesiones CONCLAFT: ordinaria mensual, extraordinaria por Presidente o 1/3 (3 miembros), quórum mitad más uno (5)."
    , funcionesAsociadas := ["solicitudExtraordinariaValidaArt13", "quorumInstalacionCONCLAFTArt13", "sesionOrdinariaMensualCumplidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Decisiones CONCLAFT por mayoría simple y voto dirimente del Presidente en caso de empate."
    , funcionesAsociadas := ["decisionAprobadaCONCLAFTArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Comités especializados del CONCLAFT para ejecución del Plan Nacional."
    , funcionesAsociadas := ["comiteEspecializadoValidoArt15"] }
  , { unidadId := "art-16"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica de la UAFE: entidad técnica autónoma con jurisdicción coactiva adscrita al Sistema Nacional de Inteligencia."
    , funcionesAsociadas := ["naturalezaUAFEArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Funciones y atribuciones de inteligencia financiera, supervisión residual y sanción de la UAFE (a–cc)."
    , funcionesAsociadas := ["atribucionUAFEArt17"] }
  , { unidadId := "art-17-2"
    , categoria := .regla_derrotable
    , resumen := "Análisis financiero/económico UAFE a altas autoridades y familiares (2.º consanguinidad/afinidad), derrotado por análisis previo del mismo periodo."
    , funcionesAsociadas := ["cargoElegibleAnalisisArt17_2", "familiarElegibleAnalisisArt17_2", "procedeAnalisisUAFEArt17_2"] }
  , { unidadId := "art-17-3"
    , categoria := .regla_mixta
    , resumen := "Inmovilización cautelar UAFE: tope monto sospechoso, ejecución <= 72h, vigencia <= 8d ante juez, traslado BCE <= 5d; frontera abierta en indicios graves."
    , funcionesAsociadas := ["montoInmovilizacionAcotadoArt17_3", "ejecucionEntidadEnPlazoArt17_3", "vigenciaInmovilizacionEnPlazoArt17_3", "trasladoBCEEnPlazoArt17_3", "fronteraArt17_3Indicios"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "La UAFE establece mediante resolución la forma y contenido de los reportes."
    , funcionesAsociadas := ["uafeDefineFormatoReportesArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Entrega de información adicional requerida por UAFE en término de 10 días, prorrogable hasta 5 días."
    , funcionesAsociadas := ["plazoEfectivoInfoAdicionalArt19", "entregaInfoAdicionalEnTerminoArt19"] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto oficial vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Director General de la UAFE e informe anual a la Asamblea Nacional."
    , funcionesAsociadas := ["atribucionDirectorUAFEArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Carácter reservado o secreto de los ROS y bases de datos de la UAFE."
    , funcionesAsociadas := ["esInformacionReservadaUAFEArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Deber de secreto de funcionarios UAFE hasta 10 años después de cesar en funciones."
    , funcionesAsociadas := ["vigenteDeberSecretoArt23"] }
  , { unidadId := "art-23-1"
    , categoria := .regla_determinista
    , resumen := "Reserva de identidad del analista UAFE y comparecencia por videoconferencia con distorsión de imagen y voz."
    , funcionesAsociadas := ["comparecenciaAnalistaProtegidaArt23_1"] }
  , { unidadId := "art-23-2"
    , categoria := .regla_determinista
    , resumen := "Certificación de correspondencia del analista ROII por la máxima autoridad de la UAFE."
    , funcionesAsociadas := ["certificacionCorrespondenciaROIIValidaArt23_2"] }
  , { unidadId := "art-23-3"
    , categoria := .regla_determinista
    , resumen := "Prohibición de requerir o revelar identidad de analista UAFE, oficial de cumplimiento o personal ROS."
    , funcionesAsociadas := ["identidadProtegidaArt23_3"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Intercambio nacional e internacional de información entre autoridades competentes."
    , funcionesAsociadas := ["intercambioInformacionPermitidoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Cooperación internacional vía convenio o, en su defecto, bajo principio de reciprocidad."
    , funcionesAsociadas := ["cooperacionInternacionalProcedeArt25"] }
  , { unidadId := "art-26"
    , categoria := .definicion
    , resumen := "Sujetos obligados como primer control con EBR y su clasificación tripartita."
    , funcionesAsociadas := ["categoriaSujetoObligadoArt26"] }
  , { unidadId := "art-27"
    , categoria := .definicion
    , resumen := "Catálogo de sujetos obligados financieros (numerales 1 al 11)."
    , funcionesAsociadas := ["esSujetoObligadoFinancieroArt27"] }
  , { unidadId := "art-28"
    , categoria := .definicion
    , resumen := "Catálogo de sujetos obligados no financieros (numerales 1 al 13, incluidos clubes de fútbol Serie A y B)."
    , funcionesAsociadas := ["esSujetoObligadoNoFinancieroArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Obligación notarial de reporte e identificación de forma de pago en operaciones >= USD 10.000."
    , funcionesAsociadas := ["notarioDebeIdentificarFormaPagoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_derrotable
    , resumen := "Deber de reporte de abogados y contadores independientes como mandantes, derrotado por secreto profesional."
    , funcionesAsociadas := ["abogadoContadorDebeReportarArt30"] }
  , { unidadId := "art-31"
    , categoria := .definicion
    , resumen := "Definición operativa de proveedores de servicios de activos virtuales como sujetos obligados."
    , funcionesAsociadas := ["esProveedorActivosVirtualesArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Incorporación o exclusión de sujetos obligados por resolución motivada de UAFE e informe de riesgos."
    , funcionesAsociadas := ["resolucionIncorporacionExclusionValidaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Prohibición de pagos en efectivo o piedras/metales preciosos en transacciones >= USD 10.000."
    , funcionesAsociadas := ["pagoEfectivoProhibidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_mixta
    , resumen := "Programa de cumplimiento ALA/CFT validado por supervisor, oficial gerencial y control independiente."
    , funcionesAsociadas := ["programaCumplimientoValidoArt34", "fronteraArt34AdecuacionPrograma"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Extensión del programa de prevención a sucursales y filiales mayoritarias del grupo financiero o económico."
    , funcionesAsociadas := ["aplicaProgramaGrupoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Cinco etapas obligatorias de la metodología de administración de riesgos."
    , funcionesAsociadas := ["metodologiaEtapasCompletasArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Categorías de riesgo (alto, medio, bajo), cinco factores mínimos y riesgo de sanciones CSNU."
    , funcionesAsociadas := ["metodologiaFactoresCompletaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Evaluación previa obligatoria antes del lanzamiento de nuevos productos, prácticas o tecnologías."
    , funcionesAsociadas := ["lanzamientoProductoPermitidoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Actualización documental anual mínima de los riesgos identificados."
    , funcionesAsociadas := ["riesgosActualizadosEnPlazoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_derrotable
    , resumen := "Medidas simplificadas permitidas para riesgo bajo, derrotadas ante cualquier sospecha de LA/FT/FPADM."
    , funcionesAsociadas := ["medidasSimplificadasPermitidasArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Correspondencia entre nivel de riesgo y grado de debida diligencia (simplificada, normal o reforzada)."
    , funcionesAsociadas := ["nivelDebidaDiligenciaRequeridoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_mixta
    , resumen := "Deber de identificación y mitigación proporcional en instituciones públicas y privadas."
    , funcionesAsociadas := ["gestionRiesgoInstitucionalArt42", "fronteraArt42Proporcionalidad"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Cinco elementos mínimos de debida diligencia al cliente y proveedor."
    , funcionesAsociadas := ["debidaDiligenciaMinimaCompletaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Requisitos mínimos de identificación de personas jurídicas, estructuras jurídicas o fideicomisos."
    , funcionesAsociadas := ["debidaDiligenciaPJCompletaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Verificación previa o excepcionalmente posterior hasta 5 días (+3 prórroga UAFE) si riesgos están bajo control."
    , funcionesAsociadas := ["verificacionPosteriorPermitidaArt45", "plazoEfectivoVerificacionArt45", "verificacionEnPlazoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Contenido de la debida diligencia reforzada continua."
    , funcionesAsociadas := ["debidaDiligenciaReforzadaValidaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Prohibición de iniciar relación sin DDC; deber de terminar relación ya iniciada y reportar ROS."
    , funcionesAsociadas := ["accionAnteFalloDebidaDiligenciaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Conservación documental y transaccional obligatoria durante 10 años."
    , funcionesAsociadas := ["conservacionRegistrosCumplidaArt48"] }
  , { unidadId := "art-48-1"
    , categoria := .regla_derrotable
    , resumen := "Transferencia temporal de fondos congelados o inmovilizados a cuenta única BCE en término de 5 días."
    , funcionesAsociadas := ["transferenciaCustodiaBCEEnPlazoArt48_1", "procedeTransferenciaJudicialArt48_1"] }
  , { unidadId := "art-49"
    , categoria := .regla_mixta
    , resumen := "Debida diligencia reforzada para PEP (aprobación alta gerencia, origen fondos, monitoreo) sin negación automática de servicio."
    , funcionesAsociadas := ["debidaDiligenciaPEPValidaArt49", "negacionServicioSoloPorPEPPermitidaArt49", "fronteraArt49MedidasRazonablesPEP"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Diez actividades obligatorias de debida diligencia intensificada (jueces, fiscales, mando, aduanas, contratistas, clubes fútbol, etc.)."
    , funcionesAsociadas := ["requiereDiligenciaIntensificadaArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_mixta
    , resumen := "Debida diligencia intensificada para países de alto riesgo GAFI y proporcional para países bajo monitoreo."
    , funcionesAsociadas := ["diligenciaPaisGAFIArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Regla de viaje en transferencias electrónicas y de activos virtuales; conservación de información por 10 años."
    , funcionesAsociadas := ["transferenciaCumpleTravelRuleArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_derrotable
    , resumen := "Dependencia en terceros para DDC bajo 4 requisitos; prohibida en países de alto riesgo GAFI; no exime responsabilidad."
    , funcionesAsociadas := ["dependenciaTerceroPermitidaArt53", "responsabilidadEximidaPorTerceroArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_derrotable
    , resumen := "Tercerización limitada a identificación/verificación con autorización escrita del cliente; no exime responsabilidad."
    , funcionesAsociadas := ["tercerizacionProveedorValidaArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Monitoreo obligatorio de listas del Consejo de Seguridad de la ONU."
    , funcionesAsociadas := ["monitoreoListasONUArt55"] }
  , { unidadId := "art-55-innum-1"
    , categoria := .regla_determinista
    , resumen := "Coordinación de estándar único de reporte y herramienta tecnológica en plazo máximo de 180 días."
    , funcionesAsociadas := ["herramientaReporteEnPlazoArt55_1"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Código de registro UAFE y actualización de modificaciones dentro de 15 días."
    , funcionesAsociadas := ["actualizacionCodigoUAFEEnTerminoArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Envío de ROS en término de 5 días desde conocimiento (sin umbral mínimo), prorrogable hasta 3 días."
    , funcionesAsociadas := ["plazoEfectivoROSArt57", "rosEnTerminoArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_mixta
    , resumen := "Reporte mensual RESU dentro de primeros 15 días (+3 prórroga) para operaciones >= USD 10.000 o umbral sectorial UAFE."
    , funcionesAsociadas := ["requiereReporteRESUArt58", "plazoEfectivoRESUArt58", "resuEnTerminoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Registro de reporte negativo (no existencia) dentro de 10 días posteriores al fin de cada mes."
    , funcionesAsociadas := ["reporteNegativoEnTerminoArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Obligación de cuentas y operaciones nominativas; prohibición de cuentas cifradas o anónimas."
    , funcionesAsociadas := ["cuentaPermitidaArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Prohibición de relaciones comerciales o de corresponsalía con bancos pantalla."
    , funcionesAsociadas := ["corresponsaliaPermitidaArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Prohibición de revelar a terceros el envío de ROS o examen de operaciones sospechosas."
    , funcionesAsociadas := ["comunicacionPermitidaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_derrotable
    , resumen := "Exención de responsabilidad civil, administrativa y penal por reportes entregados en cumplimiento legal."
    , funcionesAsociadas := ["exentoResponsabilidadPorReporteArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Licenciamiento, registro y supervisión con enfoque basado en riesgos."
    , funcionesAsociadas := ["sujetoHabilitadoSupervisionArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_derrotable
    , resumen := "Atribución de competencias de supervisión (SB, SEPS, SCVS, CJ, CNE, DINARP) y competencia residual UAFE."
    , funcionesAsociadas := ["supervisorCompetenteArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_derrotable
    , resumen := "Facultades de supervisores, competencia sancionadora de UAFE en reportes y del TCE en organizaciones políticas."
    , funcionesAsociadas := ["autoridadSancionadoraArt66"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Registro e identificación del beneficiario final del sujeto obligado ante su supervisor."
    , funcionesAsociadas := ["registroBeneficiarioSujetoArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Metodología de supervisión EBR considerando riesgos nacionales, sectoriales y perfil del sujeto."
    , funcionesAsociadas := ["supervisionEBRCompletaArt68"] }
  , { unidadId := "art-69"
    , categoria := .regla_mixta
    , resumen := "Determinación de frecuencia y planes de inspección in situ y extra situ según EBR."
    , funcionesAsociadas := ["planSupervisionValidoArt69", "fronteraArt69FrecuenciaEBR"] }
  , { unidadId := "art-70"
    , categoria := .regla_determinista
    , resumen := "Supervisión consolidada o conjunta entre supervisores para grupos financieros o económicos."
    , funcionesAsociadas := ["tipoSupervisionGrupoArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Coordinación UAFE de supervisiones focalizadas, de seguimiento o especiales."
    , funcionesAsociadas := ["supervisionFocalizadaUAFEArt71"] }
  , { unidadId := "art-72"
    , categoria := .regla_mixta
    , resumen := "Deber de los supervisores de contar con estructura y recursos suficientes."
    , funcionesAsociadas := ["estructuraSupervisorSuficienteArt72", "fronteraArt72RecursosSuficientes"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Remisión UAFE de informes técnicos sobre cumplimiento de ROS a supervisores."
    , funcionesAsociadas := ["informeTecnicoCumplimientoROSArt73"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Cooperación de supervisores y notificación inmediata a UAFE ante operaciones irregulares."
    , funcionesAsociadas := ["notificacionInmediataSupervisorUAFEArt74"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Convenios internacionales de supervisores bajo reciprocidad y confidencialidad."
    , funcionesAsociadas := ["convenioSupervisorReciprocidadArt75"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Obligación de Unidades Complementarias Antilavado en 11 entidades y otras requeridas por UAFE."
    , funcionesAsociadas := ["requiereUnidadComplementariaArt76"] }
  , { unidadId := "art-77"
    , categoria := .regla_determinista
    , resumen := "Sujetos pasivos de sanciones administrativas."
    , funcionesAsociadas := ["sujetoPasivoSancionArt77"] }
  , { unidadId := "art-78"
    , categoria := .definicion
    , resumen := "Clasificación tripartita de infracciones administrativas en leves, graves y muy graves."
    , funcionesAsociadas := ["clasificacionInfraccionArt78"] }
  , { unidadId := "art-79"
    , categoria := .regla_determinista
    , resumen := "Tipificación de infracciones leves (a–c) y multa de 1 a 10 SBU."
    , funcionesAsociadas := ["rangoMultaLeveArt79", "multaEnRangoLeveArt79"] }
  , { unidadId := "art-80"
    , categoria := .regla_determinista
    , resumen := "Tipificación de infracciones graves (a–o, incl. reincidencia leve en 1 año) y multa de 11 a 20 SBU."
    , funcionesAsociadas := ["agravaReincidenciaLeveArt80", "multaEnRangoGraveArt80"] }
  , { unidadId := "art-81"
    , categoria := .regla_determinista
    , resumen := "Tipificación de infracciones muy graves (a–p, incl. corrección validación en 3 días) y multa de 21 a 40 SBU."
    , funcionesAsociadas := ["correccionValidacionEnTerminoArt81", "multaEnRangoMuyGraveArt81", "multaEnRangoPorGravedad"] }
  , { unidadId := "art-82"
    , categoria := .regla_derrotable
    , resumen := "Competencia sancionadora UAFE, remisión al COMF para SB/SCVS/SEPS y supletoriedad de esta Ley."
    , funcionesAsociadas := ["regimenYSancionadorArt82"] }
  , { unidadId := "art-83"
    , categoria := .regla_mixta
    , resumen := "Graduación proporcional de sanciones según gravedad, perjuicio y reincidencia."
    , funcionesAsociadas := ["graduacionSancionArt83", "fronteraArt83Graduacion"] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Declaración aduanera obligatoria al ingresar o salir del país con valores >= USD 10.000."
    , funcionesAsociadas := ["requiereDeclaracionAduaneraArt84"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Control permanente fronterizo, portuario y aeroportuario por SENAE, Policía y Migración."
    , funcionesAsociadas := ["autoridadControlFronterizoArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Requerimiento de información sobre origen y destino ante falta de declaración o declaración falsa."
    , funcionesAsociadas := ["procedeRequerimientoOrigenFronteraArt86"] }
  , { unidadId := "art-87"
    , categoria := .regla_determinista
    , resumen := "Multa administrativa aduanera del 30% sobre valores no declarados o declarados falsamente."
    , funcionesAsociadas := ["multaAduaneraPrimeraVezArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_determinista
    , resumen := "Multa administrativa aduanera por reincidencia del 50% sobre valores no declarados o declarados falsamente."
    , funcionesAsociadas := ["multaAduaneraReincidenciaArt88", "multaAduaneraArt87_88"] }
  , { unidadId := "art-89"
    , categoria := .regla_determinista
    , resumen := "Notificación obligatoria de SENAE a FGE ante sospecha de ilicitud en transporte transfronterizo."
    , funcionesAsociadas := ["notificacionSENAEA_FGEArt89"] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Reporte en línea de formularios aduaneros e incidentes de SENAE a UAFE."
    , funcionesAsociadas := ["reporteSENAEA_UAFEArt90"] }
  , { unidadId := "art-91"
    , categoria := .regla_determinista
    , resumen := "Obligación de toda persona jurídica de registrar sus beneficiarios finales ante el SRI."
    , funcionesAsociadas := ["debeRegistrarBeneficiarioFinalSRIArt91"] }
  , { unidadId := "art-92"
    , categoria := .regla_derrotable
    , resumen := "Criterios en cascada para identificar al beneficiario final (>= 10% capital, control por otros medios, gerente o fideicomiso)."
    , funcionesAsociadas := ["esBeneficiarioFinalPorCapitalArt92", "criterioBeneficiarioFinalArt92"] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Rectificación de datos de beneficiario final ante SCVS o SRI en término de 10 días, ampliable hasta 5 días."
    , funcionesAsociadas := ["plazoEfectivoRectificacionArt93", "rectificacionBeneficiarioEnTerminoArt93"] }
  , { unidadId := "art-94"
    , categoria := .regla_determinista
    , resumen := "Intercambio de datos de beneficiarios finales del SRI con UAFE y autoridades competentes."
    , funcionesAsociadas := ["sriComparteBeneficiarioFinalArt94"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Cláusula de remisión supletoria al COIP, COMF, COFJ, COA, LOTAIP, LOEOP, LOEPS, LOPDP y Ley de Compañías."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Creación de oficinas técnicas UAFE condicionada a informe de pertinencia e informe favorable de finanzas públicas."
    , funcionesAsociadas := ["creacionOficinaTecnicaValidaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Entrega obligatoria de información a JPRF y JPRM vigente inmediatamente desde publicación en RO."
    , funcionesAsociadas := ["obligacionEntregaInfoJuntasDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .no_operativa
    , resumen := "Disposición general derogada en el texto oficial vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 6 meses desde vigencia para expedición del Reglamento General."
    , funcionesAsociadas := ["reglamentoGeneralEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad transitoria de reportes para sujetos obligados hasta nuevas resoluciones UAFE."
    , funcionesAsociadas := ["continuaReportandoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Término de 90 días desde publicación en RO para que SENAE habilite el Formulario de Registro Aduanero en línea."
    , funcionesAsociadas := ["formularioAduaneroEnTerminoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días desde publicación en RO para que el Consejo de la Judicatura desarrolle el sistema notarial."
    , funcionesAsociadas := ["sistemaNotarialCJEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año desde publicación en RO para crear Unidades Complementarias Antilavado."
    , funcionesAsociadas := ["creacionUCAAntilavadoEnPlazoDT5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Reforma al COIP: deroga Arts. 318 y 368 y sustituye Art. 553 sobre levantamiento o acceso a activos congelados CSNU."
    , funcionesAsociadas := ["procedeLevantamientoOAccesoCSNU_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 37 COMF sobre contratación bajo régimen especial del Banco Central del Ecuador."
    , funcionesAsociadas := ["contratacionBCERegimenEspecialDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .no_operativa
    , resumen := "Disposición reformatoria derogada en el texto oficial vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma a la LOCGE: auditoría forense preventiva vinculante, detectiva, informática y examen especial en paraísos fiscales."
    , funcionesAsociadas := ["modalidadAuditoriaCGE_DR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma a la Ley de Declaraciones Patrimoniales: información adicional obligatoria de PEP."
    , funcionesAsociadas := ["declaracionPatrimonialPEPCompletaDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma a la Ley Notarial: identificar pago >= USD 10.000 y prohibir pago en efectivo > 100 SBU."
    , funcionesAsociadas := ["notarioIdentificaPagoDR6", "notarioProhibeEfectivoSBU_DR6"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley Orgánica de 2016 (R.O.S. 802 de 21-07-2016)."
    , funcionesAsociadas := ["leyAnteriorDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_derrotable
    , resumen := "Vacatio legis general de 1 año posterior a publicación en RO (derrotada en DG3 que rige desde publicación)."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cobertura_parentesco_art17_2_implica_art4 :
    ∀ (c a : Nat),
      familiarElegibleAnalisisArt17_2 c a = true →
      esFamiliarPEPArt4 c a = true := by
  intro c a h
  unfold familiarElegibleAnalisisArt17_2 maxGradoConsanguinidadAnalisisArt17_2 maxGradoAfinidadAnalisisArt17_2 at h
  unfold esFamiliarPEPArt4 maxGradoConsanguinidadPEPArt4 maxGradoAfinidadPEPArt4
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

theorem thm_analisis_art17_2_ne_bis_in_idem :
    ∀ (peticion cargoElegible : Bool),
      procedeAnalisisUAFEArt17_2 peticion cargoElegible true = false := by
  intro peticion cargoElegible
  cases peticion <;> cases cargoElegible <;> rfl

theorem thm_inmovilizacion_art17_3_acotada_al_monto :
    ∀ (monto saldo : CentavosUSD),
      (montoInmovilizacionAcotadoArt17_3 monto saldo).valor ≤ monto.valor ∧
      (montoInmovilizacionAcotadoArt17_3 monto saldo).valor ≤ saldo.valor := by
  intro monto saldo
  unfold montoInmovilizacionAcotadoArt17_3
  dsimp
  omega

theorem thm_dependencia_terceros_no_permite_alto_riesgo_art53 :
    ∀ (a b c d dep : Bool),
      dependenciaTerceroPermitidaArt53 a b c d true = false ∧
      responsabilidadEximidaPorTerceroArt53 dep = false := by
  intro a b c d dep
  constructor
  · cases a <;> cases b <;> cases c <;> cases d <;> rfl
  · rfl

theorem thm_sospecha_vence_medidas_simplificadas_art40 :
    ∀ (r : NivelRiesgoArt37),
      medidasSimplificadasPermitidasArt40 r true = false ∧
      nivelDebidaDiligenciaRequeridoArt41 r true = .reforzada := by
  intro r
  constructor <;> rfl

theorem thm_multas_administrativas_disjuntas_art79_80_81 :
    ∀ (m : SBU),
      (multaEnRangoLeveArt79 m = true →
        multaEnRangoGraveArt80 m = false ∧ multaEnRangoMuyGraveArt81 m = false) ∧
      (multaEnRangoGraveArt80 m = true →
        multaEnRangoMuyGraveArt81 m = false) := by
  intro m
  unfold multaEnRangoLeveArt79 multaEnRangoGraveArt80 multaEnRangoMuyGraveArt81
  unfold multaLeveMinSBUArt79 multaLeveMaxSBUArt79
  unfold multaGraveMinSBUArt80 multaGraveMaxSBUArt80
  unfold multaMuyGraveMinSBUArt81 multaMuyGraveMaxSBUArt81
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.eq_false_iff, ne_eq, not_and]
  omega

theorem thm_multa_aduanera_reincidencia_domina_art87_88 :
    ∀ (v1 v2 : CentavosUSD),
      v1.valor ≤ v2.valor →
      (multaAduaneraPrimeraVezArt87 v1).valor ≤ (multaAduaneraPrimeraVezArt87 v2).valor ∧
      (multaAduaneraPrimeraVezArt87 v1).valor ≤ (multaAduaneraReincidenciaArt88 v1).valor := by
  intro v1 v2 h
  constructor
  · unfold multaAduaneraPrimeraVezArt87
    exact aplicarPuntosBase_monotono v1.valor v2.valor tasaMultaAduaneraPrimeraArt87 h
  · unfold multaAduaneraPrimeraVezArt87 multaAduaneraReincidenciaArt88
    unfold aplicarPuntosBase tasaMultaAduaneraPrimeraArt87 tasaMultaAduaneraReincidenciaArt88
    dsimp
    exact Nat.div_le_div_right (Nat.mul_le_mul_left v1.valor (by decide))

theorem thm_escala_plazos_prorroga_acotados :
    ∀ (d : Dias) (b : Bool),
      (plazoEfectivoInfoAdicionalArt19 b d).valor ≤ 15 ∧
      (plazoEfectivoVerificacionArt45 b d).valor ≤ 8 ∧
      (plazoEfectivoROSArt57 b d).valor ≤ 8 ∧
      (plazoEfectivoRESUArt58 b b d).valor ≤ 18 ∧
      (plazoEfectivoRectificacionArt93 b d).valor ≤ 15 := by
  intro d b
  unfold plazoEfectivoInfoAdicionalArt19 terminoBaseInfoAdicionalArt19 prorrogaMaximaInfoAdicionalArt19
  unfold plazoEfectivoVerificacionArt45 terminoVerificacionPosteriorBaseArt45 prorrogaVerificacionPosteriorArt45
  unfold plazoEfectivoROSArt57 terminoBaseROSArt57 prorrogaMaximaROSArt57
  unfold plazoEfectivoRESUArt58 plazoBaseMensualRESUArt58 prorrogaMaximaRESUArt58
  unfold plazoEfectivoRectificacionArt93 terminoRectificacionBeneficiarioArt93 prorrogaMaximaRectificacionArt93
  cases b <;> dsimp <;> omega

theorem thm_abogado_secreto_profesional_exonera_art30 :
    ∀ (mandante sospecha : Bool),
      abogadoContadorDebeReportarArt30 mandante sospecha true = false := by
  intro mandante sospecha
  cases mandante <;> cases sospecha <;> rfl

/-- Anomalía normativa real (Art. 33 vs Disposición Reformatoria Sexta num. 2):
    el Art. 33 prohíbe todo pago en efectivo >= USD 10.000, mientras la reforma al Art. 20 num. 8
    de la Ley Notarial prohíbe a los notarios permitir pagos en efectivo > 100 SBU;
    para cualquier SBU >= 101 USD existe una brecha donde el pago está prohibido por Art. 33
    pero no por el umbral notarial de 100 SBU. -/
theorem thm_contradiccion_efectivo_art33_vs_dr6 :
    ∀ (monto sbu : DolaresUSD),
      sbu.valor ≥ 101 →
      monto.valor ≥ 10000 →
      monto.valor ≤ 100 * sbu.valor →
      pagoEfectivoProhibidoArt33 monto true = true ∧
      notarioProhibeEfectivoSBU_DR6 monto sbu = false := by
  intro monto sbu _ h10k hle
  unfold pagoEfectivoProhibidoArt33 umbralProhibicionEfectivoArt33
  unfold notarioProhibeEfectivoSBU_DR6 topeEfectivoNotarialSBU_DR6
  simp only [Bool.true_and, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- Anomalía/tensión normativa (Art. 45 vs Art. 47): cuando los riesgos están bajo control
    y es esencial no interrumpir la operación, el Art. 45 permite verificar hasta 5 (+3) días después
    de iniciada la relación, en tensión con la prohibición absoluta de iniciar sin DDC del Art. 47. -/
theorem thm_tension_diligencia_art45_vs_art47 :
    verificacionPosteriorPermitidaArt45 true true = true ∧
    accionAnteFalloDebidaDiligenciaArt47 false false = .noIniciarRelacionNiTransaccion := by
  decide

/-- Anomalía de vigencia (Disposición General Tercera vs Disposición Final Única):
    al día de publicación (0 años transcurridos) la Ley aún no entra en vigor según la DFU (1 año),
    pero la DG3 ya es obligatoria desde su publicación en el Registro Oficial. -/
theorem thm_vigencia_asimetrica_dg3_vs_dfu :
    obligacionEntregaInfoJuntasDG3 true = true ∧
    leyVigenteDFU ⟨0⟩ = false ∧
    leyVigenteDFU ⟨1⟩ = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 a Art. 15 (grados PEP 4/2; CONCLAFT 9 miembros, 3 solicitan, 5 quórum)
    esAplicableEnTerritorioNacionalArt3 true = true ∧
    esConceptoDefinidoArt4 .activoVirtual = true ∧
    esBancoPantallaArt4 false true = true ∧
    tituloAlPortadorValidoArt4 false = false ∧
    esFamiliarPEPArt4 4 0 = true ∧
    esFamiliarPEPArt4 5 0 = false ∧
    esFamiliarPEPArt4 0 2 = true ∧
    esFamiliarPEPArt4 0 3 = false ∧
    rectorPrevencionFinancieraArt5 true = true ∧
    ejerceAtribucionJPRFArt6 true false false = true ∧
    naturalezaCONCLAFTArt7 true = true ∧
    numeroMiembrosCONCLAFTArt9 = 9 ∧
    tieneDerechoVotoCONCLAFTArt9 .delegadoPresidenteRepublica = true ∧
    tieneDerechoVotoCONCLAFTArt9 .invitadoConVozSinVoto = false ∧
    atribucionCONCLAFTArt10 true false false = true ∧
    atribucionPresidenteCONCLAFTArt11 true = true ∧
    atribucionSecretarioCONCLAFTArt12 true = true ∧
    solicitudExtraordinariaValidaArt13 false 2 = false ∧
    solicitudExtraordinariaValidaArt13 false 3 = true ∧
    solicitudExtraordinariaValidaArt13 false 4 = true ∧
    quorumInstalacionCONCLAFTArt13 4 = false ∧
    quorumInstalacionCONCLAFTArt13 5 = true ∧
    quorumInstalacionCONCLAFTArt13 6 = true ∧
    sesionOrdinariaMensualCumplidaArt13 0 = false ∧
    sesionOrdinariaMensualCumplidaArt13 1 = true ∧
    sesionOrdinariaMensualCumplidaArt13 2 = true ∧
    decisionAprobadaCONCLAFTArt14 4 4 true = true ∧
    decisionAprobadaCONCLAFTArt14 4 4 false = false ∧
    comiteEspecializadoValidoArt15 true true = true := by
  decide

example :
    -- Art. 16 a Art. 25 (grados 17.2 = 2/2; 72h, 8d, 5d; 10d+5d; 10 años secreto)
    naturalezaUAFEArt16 true true = true ∧
    atribucionUAFEArt17 true false false false = true ∧
    uafeDefineFormatoReportesArt18 true = true ∧
    atribucionDirectorUAFEArt21 true false = true ∧
    cargoElegibleAnalisisArt17_2 .viceministro = true ∧
    cargoElegibleAnalisisArt17_2 .otroServidor = false ∧
    familiarElegibleAnalisisArt17_2 2 0 = true ∧
    familiarElegibleAnalisisArt17_2 3 0 = false ∧
    familiarElegibleAnalisisArt17_2 0 2 = true ∧
    familiarElegibleAnalisisArt17_2 0 3 = false ∧
    procedeAnalisisUAFEArt17_2 true true false = true ∧
    procedeAnalisisUAFEArt17_2 true true true = false ∧
    montoInmovilizacionAcotadoArt17_3 ⟨5000⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    ejecucionEntidadEnPlazoArt17_3 ⟨71⟩ = true ∧
    ejecucionEntidadEnPlazoArt17_3 ⟨72⟩ = true ∧
    ejecucionEntidadEnPlazoArt17_3 ⟨73⟩ = false ∧
    vigenciaInmovilizacionEnPlazoArt17_3 ⟨7⟩ false = true ∧
    vigenciaInmovilizacionEnPlazoArt17_3 ⟨8⟩ false = true ∧
    vigenciaInmovilizacionEnPlazoArt17_3 ⟨9⟩ false = false ∧
    trasladoBCEEnPlazoArt17_3 true true ⟨4⟩ = true ∧
    trasladoBCEEnPlazoArt17_3 true true ⟨5⟩ = true ∧
    trasladoBCEEnPlazoArt17_3 true true ⟨6⟩ = false ∧
    entregaInfoAdicionalEnTerminoArt19 ⟨10⟩ false ⟨0⟩ = true ∧
    entregaInfoAdicionalEnTerminoArt19 ⟨11⟩ false ⟨0⟩ = false ∧
    entregaInfoAdicionalEnTerminoArt19 ⟨15⟩ true ⟨5⟩ = true ∧
    entregaInfoAdicionalEnTerminoArt19 ⟨16⟩ true ⟨6⟩ = false ∧
    esInformacionReservadaUAFEArt22 true = true ∧
    vigenteDeberSecretoArt23 ⟨9⟩ = true ∧
    vigenteDeberSecretoArt23 ⟨10⟩ = true ∧
    vigenteDeberSecretoArt23 ⟨11⟩ = false ∧
    comparecenciaAnalistaProtegidaArt23_1 true true = true ∧
    certificacionCorrespondenciaROIIValidaArt23_2 true = true ∧
    identidadProtegidaArt23_3 true false = true ∧
    intercambioInformacionPermitidoArt24 true true = true ∧
    cooperacionInternacionalProcedeArt25 false true = true := by
  decide

example :
    -- Art. 26 a Art. 55.1 (10000 USD, 1 año, 5+3 días, 10 años, 5 días BCE, 180 días)
    categoriaSujetoObligadoArt26 false true = .proveedorActivosVirtuales ∧
    esSujetoObligadoFinancieroArt27 .bancoPrivadoMultipleOEspecializado = true ∧
    esSujetoObligadoNoFinancieroArt28 .clubFutbolProfesionalSerieAoB false = true ∧
    esProveedorActivosVirtualesArt31 true = true ∧
    resolucionIncorporacionExclusionValidaArt32 true true = true ∧
    notarioDebeIdentificarFormaPagoArt29 .compraventaOPromesaOHipotecaInmueble ⟨9999⟩ = false ∧
    notarioDebeIdentificarFormaPagoArt29 .compraventaOPromesaOHipotecaInmueble ⟨10000⟩ = true ∧
    notarioDebeIdentificarFormaPagoArt29 .compraventaOPromesaOHipotecaInmueble ⟨10001⟩ = true ∧
    abogadoContadorDebeReportarArt30 true true false = true ∧
    pagoEfectivoProhibidoArt33 ⟨9999⟩ true = false ∧
    pagoEfectivoProhibidoArt33 ⟨10000⟩ true = true ∧
    pagoEfectivoProhibidoArt33 ⟨10001⟩ true = true ∧
    programaCumplimientoValidoArt34 true true true = true ∧
    aplicaProgramaGrupoArt35 true = true ∧
    metodologiaEtapasCompletasArt36 true true true true true = true ∧
    metodologiaFactoresCompletaArt37 true true true true true true = true ∧
    lanzamientoProductoPermitidoArt38 true = true ∧
    riesgosActualizadosEnPlazoArt39 ⟨1⟩ = true ∧
    riesgosActualizadosEnPlazoArt39 ⟨2⟩ = false ∧
    medidasSimplificadasPermitidasArt40 .bajo false = true ∧
    nivelDebidaDiligenciaRequeridoArt41 .medio false = .normal ∧
    gestionRiesgoInstitucionalArt42 true true = true ∧
    debidaDiligenciaMinimaCompletaArt43 true true true true true = true ∧
    debidaDiligenciaPJCompletaArt44 true true true = true ∧
    verificacionEnPlazoArt45 ⟨5⟩ false ⟨0⟩ = true ∧
    verificacionEnPlazoArt45 ⟨6⟩ false ⟨0⟩ = false ∧
    verificacionEnPlazoArt45 ⟨8⟩ true ⟨3⟩ = true ∧
    verificacionEnPlazoArt45 ⟨9⟩ true ⟨4⟩ = false ∧
    debidaDiligenciaReforzadaValidaArt46 true true true = true ∧
    conservacionRegistrosCumplidaArt48 ⟨9⟩ = false ∧
    conservacionRegistrosCumplidaArt48 ⟨10⟩ = true ∧
    conservacionRegistrosCumplidaArt48 ⟨11⟩ = true ∧
    transferenciaCustodiaBCEEnPlazoArt48_1 ⟨4⟩ = true ∧
    transferenciaCustodiaBCEEnPlazoArt48_1 ⟨5⟩ = true ∧
    transferenciaCustodiaBCEEnPlazoArt48_1 ⟨6⟩ = false ∧
    procedeTransferenciaJudicialArt48_1 true true false = true ∧
    debidaDiligenciaPEPValidaArt49 true true true true = true ∧
    negacionServicioSoloPorPEPPermitidaArt49 true = false ∧
    requiereDiligenciaIntensificadaArt50 .clubFutbolProfesionalLigaProOFEF = true ∧
    diligenciaPaisGAFIArt51 .altoRiesgoGAFI = .reforzada ∧
    transferenciaCumpleTravelRuleArt52 true true true ⟨9⟩ = false ∧
    transferenciaCumpleTravelRuleArt52 true true true ⟨10⟩ = true ∧
    transferenciaCumpleTravelRuleArt52 true true true ⟨11⟩ = true ∧
    dependenciaTerceroPermitidaArt53 true true true true false = true ∧
    tercerizacionProveedorValidaArt54 true true true = true ∧
    monitoreoListasONUArt55 true = true ∧
    herramientaReporteEnPlazoArt55_1 ⟨179⟩ = true ∧
    herramientaReporteEnPlazoArt55_1 ⟨180⟩ = true ∧
    herramientaReporteEnPlazoArt55_1 ⟨181⟩ = false := by
  decide

example :
    -- Art. 56 a Art. 83 (15d, 5+3d, 10000 USD, 15+3d, 10d, SBU 1-10/11-20/21-40, 1 año, 3d)
    actualizacionCodigoUAFEEnTerminoArt56 ⟨14⟩ = true ∧
    actualizacionCodigoUAFEEnTerminoArt56 ⟨15⟩ = true ∧
    actualizacionCodigoUAFEEnTerminoArt56 ⟨16⟩ = false ∧
    rosEnTerminoArt57 ⟨5⟩ false ⟨0⟩ = true ∧
    rosEnTerminoArt57 ⟨6⟩ false ⟨0⟩ = false ∧
    rosEnTerminoArt57 ⟨8⟩ true ⟨3⟩ = true ∧
    rosEnTerminoArt57 ⟨9⟩ true ⟨4⟩ = false ∧
    requiereReporteRESUArt58 ⟨9999⟩ ⟨9999⟩ none = false ∧
    requiereReporteRESUArt58 ⟨10000⟩ ⟨0⟩ none = true ∧
    requiereReporteRESUArt58 ⟨10001⟩ ⟨0⟩ none = true ∧
    resuEnTerminoArt58 ⟨0⟩ false false ⟨0⟩ = false ∧
    resuEnTerminoArt58 ⟨1⟩ false false ⟨0⟩ = true ∧
    resuEnTerminoArt58 ⟨2⟩ false false ⟨0⟩ = true ∧
    resuEnTerminoArt58 ⟨15⟩ false false ⟨0⟩ = true ∧
    resuEnTerminoArt58 ⟨16⟩ false false ⟨0⟩ = false ∧
    resuEnTerminoArt58 ⟨18⟩ true true ⟨3⟩ = true ∧
    resuEnTerminoArt58 ⟨19⟩ true true ⟨4⟩ = false ∧
    reporteNegativoEnTerminoArt59 ⟨0⟩ = false ∧
    reporteNegativoEnTerminoArt59 ⟨1⟩ = true ∧
    reporteNegativoEnTerminoArt59 ⟨2⟩ = true ∧
    reporteNegativoEnTerminoArt59 ⟨9⟩ = true ∧
    reporteNegativoEnTerminoArt59 ⟨10⟩ = true ∧
    reporteNegativoEnTerminoArt59 ⟨11⟩ = false ∧
    cuentaPermitidaArt60 true = true ∧
    corresponsaliaPermitidaArt61 true = false ∧
    comunicacionPermitidaArt62 true = false ∧
    exentoResponsabilidadPorReporteArt63 true = true ∧
    sujetoHabilitadoSupervisionArt64 true true = true ∧
    supervisorCompetenteArt65 .organizacionPolitica = .consejoNacionalElectoral ∧
    autoridadSancionadoraArt66 .consejoNacionalElectoral false = .tribunalContenciosoElectoral ∧
    registroBeneficiarioSujetoArt67 true = true ∧
    supervisionEBRCompletaArt68 true true true = true := by
  decide

example :
    planSupervisionValidoArt69 true = true ∧
    tipoSupervisionGrupoArt70 true = "conjunta_y_consolidada" ∧
    supervisionFocalizadaUAFEArt71 true = true ∧
    estructuraSupervisorSuficienteArt72 true = true ∧
    informeTecnicoCumplimientoROSArt73 true = true ∧
    notificacionInmediataSupervisorUAFEArt74 true = true ∧
    convenioSupervisorReciprocidadArt75 true = true ∧
    requiereUnidadComplementariaArt76 .sercop false = true ∧
    sujetoPasivoSancionArt77 true = true ∧
    clasificacionInfraccionArt78 .leve = 1 ∧
    clasificacionInfraccionArt78 .grave = 2 ∧
    clasificacionInfraccionArt78 .muyGrave = 3 ∧
    rangoMultaLeveArt79 = (⟨1⟩, ⟨10⟩) ∧
    multaEnRangoPorGravedad .leve ⟨0⟩ = false ∧
    multaEnRangoPorGravedad .leve ⟨1⟩ = true ∧
    multaEnRangoPorGravedad .leve ⟨10⟩ = true ∧
    multaEnRangoPorGravedad .leve ⟨11⟩ = false ∧
    agravaReincidenciaLeveArt80 true ⟨1⟩ = .grave ∧
    agravaReincidenciaLeveArt80 true ⟨2⟩ = .leve ∧
    multaEnRangoPorGravedad .grave ⟨10⟩ = false ∧
    multaEnRangoPorGravedad .grave ⟨11⟩ = true ∧
    multaEnRangoPorGravedad .grave ⟨20⟩ = true ∧
    multaEnRangoPorGravedad .grave ⟨21⟩ = false ∧
    correccionValidacionEnTerminoArt81 ⟨2⟩ = true ∧
    correccionValidacionEnTerminoArt81 ⟨3⟩ = true ∧
    correccionValidacionEnTerminoArt81 ⟨4⟩ = false ∧
    multaEnRangoPorGravedad .muyGrave ⟨20⟩ = false ∧
    multaEnRangoPorGravedad .muyGrave ⟨21⟩ = true ∧
    multaEnRangoPorGravedad .muyGrave ⟨40⟩ = true ∧
    multaEnRangoPorGravedad .muyGrave ⟨41⟩ = false ∧
    regimenYSancionadorArt82 .superintendenciaBancos false true = .comfOrganismoControl ∧
    graduacionSancionArt83 1 2 3 = 6 := by
  decide

example :
    -- Art. 84 a Art. 94 y Disposiciones (10000 USD, 30%/50%, 10% BF, 10+5d, 6m, 90d, 120d, 1a, 100 SBU)
    requiereDeclaracionAduaneraArt84 ⟨9999⟩ = false ∧
    requiereDeclaracionAduaneraArt84 ⟨10000⟩ = true ∧
    requiereDeclaracionAduaneraArt84 ⟨10001⟩ = true ∧
    autoridadControlFronterizoArt85 true = true ∧
    procedeRequerimientoOrigenFronteraArt86 true = true ∧
    multaAduaneraArt87_88 ⟨10000⟩ false = ⟨3000⟩ ∧
    multaAduaneraArt87_88 ⟨10000⟩ true = ⟨5000⟩ ∧
    notificacionSENAEA_FGEArt89 true = true ∧
    reporteSENAEA_UAFEArt90 true = true ∧
    debeRegistrarBeneficiarioFinalSRIArt91 true = true ∧
    esBeneficiarioFinalPorCapitalArt92 ⟨999⟩ = false ∧
    esBeneficiarioFinalPorCapitalArt92 ⟨1000⟩ = true ∧
    esBeneficiarioFinalPorCapitalArt92 ⟨1001⟩ = true ∧
    criterioBeneficiarioFinalArt92 false ⟨1000⟩ false = .participacionCapitalDirectaOIndirecta ∧
    rectificacionBeneficiarioEnTerminoArt93 ⟨10⟩ false ⟨0⟩ = true ∧
    rectificacionBeneficiarioEnTerminoArt93 ⟨11⟩ false ⟨0⟩ = false ∧
    rectificacionBeneficiarioEnTerminoArt93 ⟨15⟩ true ⟨5⟩ = true ∧
    rectificacionBeneficiarioEnTerminoArt93 ⟨16⟩ true ⟨6⟩ = false ∧
    sriComparteBeneficiarioFinalArt94 true = true ∧
    creacionOficinaTecnicaValidaDG2 true true = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨5⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨6⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨7⟩ = false ∧
    continuaReportandoDT2 true false = true ∧
    formularioAduaneroEnTerminoDT3 ⟨89⟩ = true ∧
    formularioAduaneroEnTerminoDT3 ⟨90⟩ = true ∧
    formularioAduaneroEnTerminoDT3 ⟨91⟩ = false ∧
    sistemaNotarialCJEnPlazoDT4 ⟨119⟩ = true ∧
    sistemaNotarialCJEnPlazoDT4 ⟨120⟩ = true ∧
    sistemaNotarialCJEnPlazoDT4 ⟨121⟩ = false ∧
    creacionUCAAntilavadoEnPlazoDT5 ⟨1⟩ = true ∧
    creacionUCAAntilavadoEnPlazoDT5 ⟨2⟩ = false ∧
    procedeLevantamientoOAccesoCSNU_DR1 false true false = true ∧
    contratacionBCERegimenEspecialDR2 true = true ∧
    modalidadAuditoriaCGE_DR4 .forensePreventivaVinculante = true ∧
    declaracionPatrimonialPEPCompletaDR5 true true true true true = true ∧
    notarioIdentificaPagoDR6 ⟨9999⟩ = false ∧
    notarioIdentificaPagoDR6 ⟨10000⟩ = true ∧
    notarioIdentificaPagoDR6 ⟨10001⟩ = true ∧
    notarioProhibeEfectivoSBU_DR6 ⟨46000⟩ ⟨460⟩ = false ∧
    notarioProhibeEfectivoSBU_DR6 ⟨46001⟩ ⟨460⟩ = true ∧
    leyAnteriorDerogadaDDU true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PrevencionDeteccionYCombateDelDelito
